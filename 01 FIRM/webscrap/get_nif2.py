import os
import time
import pandas as pd

from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC
from selenium.common.exceptions import TimeoutException, NoSuchElementException


# --------------------------------------------------
# CONFIGURATION
# --------------------------------------------------

# Folder where your Excel lives
BASE_DIR = r"C:\Users\ruben.perezs\Dropbox\WORK\data\REGCON\Files\FIRM\Built"

# Input Excel (with the codes) and output Excel (with codes + NIF)
EXCEL_INPUT_PATH = os.path.join(BASE_DIR, "codcatest.xlsx")
EXCEL_OUTPUT_PATH = os.path.join(BASE_DIR, "codigos_con_nif.xlsx")

# Name of the column that contains the codes, from your screenshot it looked like "codca"
EXCEL_COLUMN = "codca"

BASE_URL = "https://expinterweb.mites.gob.es/regcon/pub/consultaPublicaEstatal"
WAIT_SECONDS = 20


# --------------------------------------------------
# SELENIUM SETUP (Chrome; Selenium 4+)
# --------------------------------------------------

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


def get_results_table():
    """
    Return the <table> element that contains the 'Tipo de Trámite' column.
    """
    table = wait.until(
        EC.presence_of_element_located(
            (By.XPATH, "//table[.//th[contains(., 'Tipo de Trámite')]]")
        )
    )
    return table


def find_tipo_column_index(table):
    """
    In the 'Consulta de Trámites' table, find the column index for 'Tipo de Trámite'.
    Returns a zero-based index.
    """
    header_cells = table.find_elements(By.CSS_SELECTOR, "thead tr th")

    for idx, th in enumerate(header_cells):
        if "Tipo de Trámite" in th.text:
            return idx

    raise RuntimeError("No se encontró la columna 'Tipo de Trámite' en la tabla.")


def click_ver_for_convenio(tipo_index):
    """
    In the current 'Consulta de Trámites' results page, look for a row where
    'Tipo de Trámite' contains 'CONVENIO COLECTIVO' (this covers also
    'CONVENIO COLECTIVO (TEXTO NUEVO)' with line breaks).
    Click its 'Ver' link.

    If nothing is found in any page, returns False.
    If it clicks successfully, returns True.
    """
    first_page = True

    while True:
        # Get the table and its rows
        table = get_results_table()
        rows = table.find_elements(By.CSS_SELECTOR, "tbody tr")

        if not rows:
            return False

        found_row = None

        for row in rows:
            cells = row.find_elements(By.TAG_NAME, "td")
            if len(cells) <= tipo_index:
                continue

            # Collapse all whitespace into single spaces and uppercase
            tipo_text = " ".join(cells[tipo_index].text.upper().split())

            # DEBUG (optional): see what Selenium thinks the text is
            # print("   Tipo de trámite en tabla:", repr(tipo_text))

            if "CONVENIO COLECTIVO" in tipo_text:
                found_row = row
                break

        if found_row is not None:
            # Click 'Ver' inside this row (last column)
            try:
                ver_link = found_row.find_element(By.LINK_TEXT, "Ver")
            except NoSuchElementException:
                # Fallback: any <a> inside the last cell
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
        if "disabled" in (next_btn.get_attribute("class") or "").lower():
            return False

        next_btn.click()
        # Wait until table refreshes (best-effort)
        try:
            wait.until(EC.staleness_of(rows[0]))
        except TimeoutException:
            pass

        first_page = False


def get_nif_from_detail():
    """
    We are already on the detail page of the agreement.
    Click on 'Datos Básicos 1' (if needed) and read the 'NIF/CIF' field.
    Returns a string (NIF/CIF) or None.
    """

    # Click tab 'Datos Básicos 1' (sometimes it might already be open)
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

    text = nif_elem.text
    return text.strip() if text else None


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
    # Break the process into steps to know exactly where it fails
    try:
        go_to_search_page()
    except Exception as e:
        return None, "error", f"go_to_search_page: {repr(e)}"

    try:
        fill_code_and_search(code)
    except Exception as e:
        return None, "error", f"fill_code_and_search: {repr(e)}"

    try:
        table = get_results_table()
        tipo_index = find_tipo_column_index(table)
    except Exception as e:
        return None, "error", f"result_table/tipo_col: {repr(e)}"

    try:
        found = click_ver_for_convenio(tipo_index)
    except Exception as e:
        return None, "error", f"click_ver_for_convenio: {repr(e)}"

    if not found:
        return None, "no_convenio", "No se encontró convenio colectivo para este código."

    try:
        nif = get_nif_from_detail()
    except Exception as e:
        return None, "error", f"get_nif_from_detail: {repr(e)}"

    if not nif:
        return None, "no_nif", "No se pudo leer el NIF/CIF."

    return nif, "ok", ""


# --------------------------------------------------
# MAIN SCRIPT
# --------------------------------------------------

def main():
    # Read Excel with the codes
    df = pd.read_excel(EXCEL_INPUT_PATH)
    codes = df[EXCEL_COLUMN].astype(str).str.strip()

    results = []

    for code in codes:
        print(f"Procesando código {code} ...")
        nif, status, msg = get_nif_for_code(code)
        print(f"   -> NIF: {nif} | estado: {status} | msg: {msg}")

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
    out_df.to_excel(EXCEL_OUTPUT_PATH, index=False)
    print(f"\nHe guardado los resultados en {EXCEL_OUTPUT_PATH}")


if __name__ == "__main__":
    try:
        main()
    finally:
        driver.quit()
