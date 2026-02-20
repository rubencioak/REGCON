import os
import time
import pandas as pd

from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.support.ui import WebDriverWait
from selenium.webdriver.support import expected_conditions as EC
from selenium.common.exceptions import TimeoutException, NoSuchElementException
from webdriver_manager.chrome import ChromeDriverManager

# Loading
directory = r"C:\Users\lenovo\Dropbox\WORK\data\REGCON\Files\FIRM\Built" # Must be "\" and NOT "/"
excel_path = os.path.join(directory, "codca.xlsx")
df = pd.read_excel(excel_path)

driver = webdriver.Chrome()
driver.get('https://expinterweb.mites.gob.es/regcon/pub/consultaPublicaEstatal')

# Configuring the driver
chrome_options = Options()
chrome_options.add_argument("--start-maximized")

# Launching the driver
driver = webdriver.Chrome(options = chrome_options)

