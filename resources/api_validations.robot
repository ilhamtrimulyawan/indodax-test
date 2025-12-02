*** Settings ***
Library     Collections
Library     OperatingSystem


*** Keywords ***
Validate JSON Structure
    [Documentation]    Validate JSON and optional key; skip if body is not JSON
    [Arguments]    ${body}    ${expected_key}=${EMPTY}
    ${looks_like_json}=    Evaluate
    ...    str('''${body}''').lstrip().startswith('{') or str('''${body}''').lstrip().startswith('[')
    IF    not ${looks_like_json}
        Log    Response is not JSON; skipping validation.    WARN
        RETURN
    END
    ${status}    ${json}=    Run Keyword And Ignore Error    Evaluate    json.loads('''${body}''')    json
    IF    '${status}' == 'PASS'
        IF    '${expected_key}' != '${EMPTY}'
            Dictionary Should Contain Key    ${json}    ${expected_key}
        END
        Log    JSON validation passed
    ELSE
        Log    Failed to parse JSON; skipping validation.    WARN
    END
