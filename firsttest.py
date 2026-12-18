from selenium import webdriver
from selenium.webdriver.common.by import By
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.chrome.service import Service

options = Options()
options.add_argument('--no-sandbox')
options.add_argument('--headless')
options.add_argument('--disable-dev-shm-usage')

driver = webdriver.Chrome(service=Service('/usr/bin/chromedriver'), options=options)
driver.get("https://www.selenium.dev/selenium/web/web-form.html")
assert driver.title == "Web form"
driver.implicitly_wait(5)
driver.find_element(By.NAME, "my-text").send_keys("Selenium")
driver.find_element(By.CSS_SELECTOR, "button").click()
print(driver.find_element(By.ID, "message").text)
driver.quit()
