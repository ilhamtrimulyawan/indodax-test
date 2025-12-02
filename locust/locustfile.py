from locust import HttpUser, task, between
import json
import openpyxl

DATA_FILE = "data/test_data.xlsx"
SHEET = "api_tests"

def load_endpoints():
    wb = openpyxl.load_workbook(DATA_FILE, data_only=True)
    sheet = wb[SHEET]
    endpoints = []
    headers = [cell.value for cell in next(sheet.iter_rows(min_row=1, max_row=1))]
    for row in sheet.iter_rows(min_row=2, values_only=True):
        rowd = {headers[i]: row[i] for i in range(len(headers))}
        endpoints.append(rowd)
    return endpoints

ENDPOINTS = load_endpoints()

class IndodaxUser(HttpUser):
    wait_time = between(1, 2)

    @task
    def call_endpoints(self):
        for e in ENDPOINTS:
            url = e.get("endpoint")
            method = (e.get("method") or "GET").upper()
            params = e.get("params_or_body") or "{}"
            try:
                params = json.loads(params)
            except:
                params = {}
            if method == "GET":
                self.client.get(url, name=url)
            else:
                self.client.request(method, url, json=params, name=url)
