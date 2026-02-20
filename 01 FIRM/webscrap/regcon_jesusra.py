import os
import time
import pandas as pd

from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.service import Service
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.common.keys import Keys
from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC
from webdriver_manager.chrome import ChromeDriverManager

# Workbench
directory = r"C:\Users\ruben.perezs\Dropbox\WORK\data\REGCON\Codes\FIRM\webscrap"
excel_path = os.path.join(directory, "codca.xlsx")
df = pd.read_excel(excel_path)

nifscifs = []

# code = 23100012012011

# Configuring the driver
chrome_options = Options()
chrome_options.add_argument("--start-maximized")

# Launching the driver
driver = webdriver.Chrome(options = chrome_options)

# Task

for idx, code in enumerate(df["code"], start=1):
    print(f"Procesando {idx}/{len(df)}, código del acuerdo/localizador: {code}")
    
    driver.get('https://expinterweb.mites.gob.es/regcon/pub/consultaPublicaEstatal')
    wait = WebDriverWait(driver, 10)
    
    # Primera página
    # search_box = wait.until(EC.visibility_of_element_located((By.ID, "codigoConvenio")))
    search_box = wait.until(EC.presence_of_element_located((By.ID, "codigoConvenio")))
    search_box.clear()
    search_box.send_keys(str(code))
    search_box.send_keys(Keys.ENTER)
    
    # Segunda página
    wait.until(
        EC.presence_of_element_located((By.XPATH, "//table[@summary='Tramites']"))
    )
    ver_button = wait.until(
        EC.element_to_be_clickable((
            By.XPATH,
            "//tr[td[contains(normalize-space(), 'CONVENIO COLECTIVO')]]//input[@value='Ver']"
        ))
    )
    ver_button.click()
    
    # Tercera página (la importante)
    datos_basicos_1 = wait.until(
        EC.element_to_be_clickable((By.NAME, "_target0"))
    )
    datos_basicos_1.click()
    
    nif_element = wait.until(
        EC.presence_of_element_located((
            By.XPATH,
            "//label[normalize-space()='NIF/CIF']/following-sibling::span"
        ))
    )
    
    # Extraer el NIF/CIF
    nif_cif = nif_element.text.strip()
    nifscifs.append(nif_cif)
    print(f"El NIF/CIF del convenio colectivo {code} es {nif_cif}")
    time.sleep(2)

# Add the collected links to dataframe
df["NIFs/CIFs"] = nifscifs

# Save to new Excel file
output_path = os.path.join(directory, "llistat_regcon_done.xlsx")
df.to_excel(output_path, index=False)

print("✅ Done! File saved at:", output_path)

# Close driver
driver.quit()
