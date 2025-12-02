from openpyxl import load_workbook

def read_sheet_as_dicts(path, sheet_name):
    wb = load_workbook(filename=path, data_only=True)
    sheet = wb[sheet_name]
    headers = [cell.value for cell in next(sheet.iter_rows(min_row=1, max_row=1))]
    rows = []
    for row in sheet.iter_rows(min_row=2, values_only=True):
        row_dict = {headers[i]: row[i] for i in range(len(headers))}
        rows.append(row_dict)
    return rows

def ReadTestData(path, sheet_name='api_tests'):
    return read_sheet_as_dicts(path, sheet_name)
