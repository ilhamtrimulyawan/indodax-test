import json
import requests

def call_api(method, url, params_or_body):
    if isinstance(params_or_body, str):
        try:
            params_or_body = json.loads(params_or_body)
        except:
            params_or_body = {}
    if method.upper() == 'GET':
        r = requests.get(url, params=params_or_body, timeout=10)
    else:
        r = requests.request(method.upper(), url, json=params_or_body, timeout=10)
    return r.status_code, r.text
