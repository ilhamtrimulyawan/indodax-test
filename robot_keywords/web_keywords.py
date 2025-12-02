from selenium.webdriver.chrome.service import Service
from selenium import webdriver
from SeleniumLibrary import SeleniumLibrary

class WebKeywords(SeleniumLibrary):

    def __init__(self):
        # gunakan service tanpa service_log_path
        service = Service()  
        driver = webdriver.Chrome(service=service)

        # init SeleniumLibrary dengan WebDriver custom
        super().__init__(driver=driver)

    def open_indodax(self, url):
        """Open website and maximize."""
        self.open_browser(url, "chrome")
        self.maximize_browser_window()