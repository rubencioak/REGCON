import os
import time
import pandas as pd

from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC
from selenium.common.exceptions import TimeoutException, NoSuchElementException
from webdriver_manager.chrome import ChromeDriverManager


# --------------------------------------------------
# CONFIGURATION
# --------------------------------------------------

# Loading
directory = r"C:\Users\ruben.perezs\Dropbox\WORK\data\REGCON\Files\FIRM\Built" # Must be "\" and NOT "/"
EXCEL_INPUT = os.path.join(directory, "codcatest.xlsx")

BASE_URL = "https://expinterweb.mites.gob.es/regcon/pub/consultaPublicaEstatal"

#EXCEL_INPUT = "codigos.xlsx"        # <- your input file
EXCEL_COLUMN = "codca"             # <- column in Excel that contains the codes
EXCEL_OUTPUT = r"C:\Users\ruben.perezs\Dropbox\WORK\data\REGCON\Files\FIRM\Built\codigos_con_nif.xlsx"

WAIT_SECONDS = 20                   # max time to wait for each step


# --------------------------------------------------
# SELENIUM SETUP (Chrome; Selenium 4+)
# --------------------------------------------------

# If you have recent Selenium (>=4.6), this is enough:
driver = webdriver.Chrome()
wait = WebDriverWait(driver, WAIT_SECONDS)


# --------------------------------------------------
# HELPER FUNCTIONS
# --------------------------------------------------

def go_to_search_page():
    """Open the main search page."""
    driver.get(BASE_URL)


def fill_code_and_search(code):
    """
    Write 'code' in 'Código del Acuerdo/Localizador' and click Buscar.
    """
    # Find the input field by the label text, then the first following <input>.
    code_input = wait.until(
        EC.presence_of_element_located(
            (By.XPATH, "//label[contains(., 'Código del Acuerdo')]/following::input[1]")
        )
    )
    code_input.clear()
    code_input.send_keys(code)

    # Click the 'Buscar' button
    buscar_btn = driver.find_element(By.XPATH, "//button[contains(., 'Buscar')]")
    buscar_btn.click()


def find_tipo_column_index():
    """
    In the 'Consulta de Trámites' table, find the column index for 'Tipo de Trámite'.
    Returns a zero-based index.
    """
    header_cells = wait.until(
        EC.presence_of_all_elements_located(
            (By.CSS_SELECTOR, "table tbody tr th, table thead tr th")
        )
    )

    for idx, th in enumerate(header_cells):
        if "Tipo de Trámite" in th.text:
            return idx

    raise RuntimeError("No se encontró la columna 'Tipo de Trámite' en la tabla.")


def click_ver_for_convenio(tipo_index):
    """
    In the current 'Consulta de Trámites' results page, look for a row where
    'Tipo de Trámite' is:
        - 'CONVENIO COLECTIVO'
        - 'CONVENIO COLECTIVO (TEXTO NUEVO)'
    Click its 'Ver' link.

    If nothing is found in any page, returns False.
    If it clicks successfully, returns True.
    """
    while True:
        # Wait for rows (or at least for tbody)
        wait.until(EC.presence_of_element_located((By.CSS_SELECTOR, "table")))

        rows = driver.find_elements(By.CSS_SELECTOR, "table tbody tr")

        # If there are no rows, probably no trámites for this code
        if not rows:
            return False

        found_row = None

        for row in rows:
            cells = row.find_elements(By.TAG_NAME, "td")
            if len(cells) <= tipo_index:
                continue

            tipo_text = cells[tipo_index].text.strip().upper()

            if tipo_text in (
                "CONVENIO COLECTIVO",
                "CONVENIO COLECTIVO (TEXTO NUEVO)",
            ):
                found_row = row
                break

        if found_row is not None:
            # Click 'Ver' inside this row (last column)
            try:
                ver_link = found_row.find_element(By.LINK_TEXT, "Ver")
            except NoSuchElementException:
                # Sometimes the link might be an icon; adjust here if needed
                ver_link = found_row.find_element(By.XPATH, ".//a")

            ver_link.click()
            return True

        # If not found, try to go to the next page (>)
        try:
            next_btn = driver.find_element(
                By.XPATH,
                "//a[normalize-space(text())='>' or contains(@aria-label, 'Siguiente')]",
            )
        except NoSuchElementException:
            # No next button: nowhere else to search
            return False

        # Check if the button is disabled
        if "disabled" in next_btn.get_attribute("class").lower():
            return False

        # Go to the next page and wait for it to load
        first_row_old = rows[0]
        next_btn.click()
        wait.until(EC.staleness_of(first_row_old))


def get_nif_from_detail():
    """
    We are already on the detail page of the agreement.
    Click on 'Datos Básicos 1' (if needed) and read the 'NIF/CIF' field.
    Returns a string (NIF/CIF) or None.
    """

    # Click tab 'Datos Básicos 1' (some times it might already be open)
    try:
        datos_tab = wait.until(
            EC.element_to_be_clickable(
                (By.XPATH, "//a[contains(., 'Datos Básicos 1')]")
            )
        )
        datos_tab.click()
    except TimeoutException:
        # Maybe it's already active; we ignore the error
        pass

    # Look for the element associated to 'NIF/CIF'
    nif_elem = wait.until(
        EC.presence_of_element_located(
            (
                By.XPATH,
                "//label[contains(., 'NIF/CIF')]/following::input[1] | "
                "//label[contains(., 'NIF/CIF')]/following::*[1]",
            )
        )
    )

    # If it is an <input>, use its 'value'; otherwise, its text
    nif_value = nif_elem.get_attribute("value")
    if nif_value:
        return nif_value.strip()

    return nif_elem.text.strip() if nif_elem.text else None


def get_nif_for_code(code):
    """
    Full routine for a single code:
      - open search page
      - search the code
      - find the convenio row
      - open detail
      - extract NIF/CIF
    Returns (nif, status, message)
    """
    try:
        go_to_search_page()
        fill_code_and_search(code)

        # Try to find the 'Tipo de Trámite' column
        try:
            tipo_index = find_tipo_column_index()
        except TimeoutException:
            return None, "no_results", "No aparece tabla de trámites."
        except RuntimeError as e:
            return None, "error", str(e)

        # Search rows/page for convenio row and click 'Ver'
        found = click_ver_for_convenio(tipo_index)
        if not found:
            return None, "no_convenio", "No se encontró convenio colectivo para este código."

        # We are now on the detail page
        nif = get_nif_from_detail()
        if not nif:
            return None, "no_nif", "No se pudo leer el NIF/CIF."

        return nif, "ok", ""

    except Exception as e:
        return None, "error", repr(e)


# --------------------------------------------------
# MAIN SCRIPT
# --------------------------------------------------

def main():
    # Read Excel with the codes
    df = pd.read_excel(EXCEL_INPUT)
    codes = df[EXCEL_COLUMN].astype(str).str.strip()

    results = []

    for code in codes:
        print(f"Procesando código {code} ...")
        nif, status, msg = get_nif_for_code(code)
        print(f"   -> NIF: {nif} | estado: {status}")

        results.append(
            {
                "codigo": code,
                "nif_cif": nif,
                "status": status,
                "mensaje": msg,
            }
        )

        # Be polite with the server
        time.sleep(1)

    # Save results
    out_df = pd.DataFrame(results)
    out_df.to_excel(EXCEL_OUTPUT, index=False)
    print(f"\nHe guardado los resultados en {EXCEL_OUTPUT}")


if __name__ == "__main__":
    try:
        main()
    finally:
        driver.quit()
