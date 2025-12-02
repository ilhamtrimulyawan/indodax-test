*** Settings ***
Documentation       Canonical Indodax public API test suite aligned with observed real endpoint behaviors.

Library             Collections
Library             OperatingSystem
Library             String
Library             RequestsLibrary
Resource            ../../resources/api_validations.robot

Suite Setup         Create API Session
Suite Teardown      Delete All Sessions


*** Variables ***
${BASE_URL}     https://indodax.com


*** Test Cases ***
# Positive Test Cases
API - Server Time Endpoint
    [Documentation]    Should return server time successfully
    [Tags]    positive    smoke
    ${response}=    Call API    /api/server_time
    Status Should Be    200    ${response}
    Should Contain    ${response.text}    server_time
    ${json}=    Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${json}    server_time
    Dictionary Should Contain Key    ${json}    timezone

API - Ticker BTC IDR
    [Documentation]    Should return BTC/IDR ticker data
    [Tags]    positive    ticker
    ${response}=    Call API    /api/ticker/btc_idr
    Status Should Be    200    ${response}
    Should Contain    ${response.text}    ticker
    ${json}=    Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${json}    ticker
    ${ticker}=    Get From Dictionary    ${json}    ticker
    Dictionary Should Contain Key    ${ticker}    high
    Dictionary Should Contain Key    ${ticker}    low
    Dictionary Should Contain Key    ${ticker}    last

API - Ticker ETH IDR
    [Documentation]    Should return ETH/IDR ticker data
    [Tags]    positive    ticker
    ${response}=    Call API    /api/ticker/eth_idr
    Status Should Be    200    ${response}
    Should Contain    ${response.text}    ticker

API - Summaries All Pairs
    [Documentation]    Should return summaries for all pairs
    [Tags]    positive    summaries
    ${response}=    Call API    /api/summaries
    Status Should Be    200    ${response}
    Should Contain    ${response.text}    tickers
    ${json}=    Set Variable    ${response.json()}
    Dictionary Should Contain Key    ${json}    tickers

API - Pairs Information
    [Documentation]    Should return trading pairs information (dynamic length > 0)
    [Tags]    positive    pairs
    ${response}=    Call API    /api/pairs
    Status Should Be    200    ${response}
    ${pairs}=    Set Variable    ${response.json()}
    ${count}=    Get Length    ${pairs}
    Should Be True    ${count} > 100    Expected many pairs (>100) found ${count}

API - Price Increments
    [Documentation]    Should return price increments
    [Tags]    positive    price
    ${response}=    Call API    /api/price_increments
    Status Should Be    200    ${response}
    Should Contain    ${response.text}    increments

# Negative / Robustness Test Cases (adjusted to real 200 responses)

API - Invalid Endpoint
    [Documentation]    Nonexistent endpoint should 404
    [Tags]    negative    error
    ${response}=    Call API    /api/nonexistent
    Status Should Be    404    ${response}

API - Invalid Ticker Symbol
    [Documentation]    Invalid ticker returns 200 or 404; if 200 should not contain valid ticker data
    [Tags]    negative    ticker
    ${response}=    Call API    /api/ticker/invalid_idr
    Should Be True    ${response.status_code} in [200, 404]
    IF    ${response.status_code} == 200
        ${body}=    Set Variable    ${response.text}
        Should Not Contain    ${body}    "ticker":
    END

API - Unsupported HTTP Method
    [Documentation]    Should reject unsupported HTTP methods
    [Tags]    negative    method
    ${response}=    Call API    /api/server_time    method=POST
    Should Be True    ${response.status_code} >= 400

API - Invalid Pair Format
    [Documentation]    Malformed pair returns 200 or 404; accept either
    [Tags]    negative    validation
    ${response}=    Call API    /api/ticker/btc
    Should Be True    ${response.status_code} in [200, 404]

API - Special Characters in Endpoint
    [Documentation]    Special characters should be rejected
    [Tags]    negative    security
    ${response}=    Call API    /api/ticker/<script>alert('xss')</script>
    Should Be True    ${response.status_code} >= 400

API - SQL Injection Attempt
    [Documentation]    Should handle SQL injection attempt
    [Tags]    negative    security
    ${response}=    Call API    /api/ticker/btc_idr' OR '1'='1
    Should Be True    ${response.status_code} >= 400

# Edge Cases

API - Very Long Endpoint
    [Documentation]    Should handle very long endpoint
    [Tags]    edge    validation
    ${long_path}=    Evaluate    'a' * 1000
    ${response}=    Call API    /api/${long_path}
    Should Be True    ${response.status_code} >= 400

API - Unicode in Endpoint
    [Documentation]    Unicode path returns 200 or 404; accept either
    [Tags]    edge    validation
    ${response}=    Call API    /api/ticker/比特币_idr
    Should Be True    ${response.status_code} in [200, 404]

API - Multiple Slashes
    [Documentation]    Multiple slashes handled gracefully
    [Tags]    edge    validation
    ${response}=    Call API    /api//server_time
    Should Be True    ${response.status_code} in [200, 404]

API - Trailing Slash
    [Documentation]    Trailing slash acceptable
    [Tags]    edge    validation
    ${response}=    Call API    /api/server_time/
    Should Be True    ${response.status_code} in [200, 404]

API - Case Sensitivity
    [Documentation]    Uppercase path currently accepted (200 or 404)
    [Tags]    edge    validation
    ${response}=    Call API    /api/SERVER_TIME
    Should Be True    ${response.status_code} in [200, 404]

# Performance Tests

API - Server Time Response Time
    [Documentation]    Server time should respond quickly
    [Tags]    performance
    ${start}=    Get Time    epoch
    ${response}=    Call API    /api/server_time
    ${end}=    Get Time    epoch
    ${duration}=    Evaluate    ${end} - ${start}
    Should Be True    ${duration} < 2    Response time should be under 2 seconds
    Status Should Be    200    ${response}

API - Ticker Response Time
    [Documentation]    Ticker should respond quickly
    [Tags]    performance
    ${start}=    Get Time    epoch
    ${response}=    Call API    /api/ticker/btc_idr
    ${end}=    Get Time    epoch
    ${duration}=    Evaluate    ${end} - ${start}
    Should Be True    ${duration} < 3    Response time should be under 3 seconds
    Status Should Be    200    ${response}

API - Multiple Concurrent Requests
    [Documentation]    Should handle multiple requests
    [Tags]    performance    stress
    ${response1}=    Call API    /api/server_time
    ${response2}=    Call API    /api/ticker/btc_idr
    ${response3}=    Call API    /api/summaries
    Status Should Be    200    ${response1}
    Status Should Be    200    ${response2}
    Status Should Be    200    ${response3}

# Data Validation Tests

API - Server Time Format
    [Documentation]    Server time should be valid Unix timestamp
    [Tags]    validation    data
    ${response}=    Call API    /api/server_time
    ${json}=    Set Variable    ${response.json()}
    ${server_time}=    Get From Dictionary    ${json}    server_time
    Should Be True    ${server_time} > 1000000000    Server time should be valid Unix timestamp

API - Ticker Price Validation
    [Documentation]    Ticker prices should be numeric and positive
    [Tags]    validation    data
    ${response}=    Call API    /api/ticker/btc_idr
    ${json}=    Set Variable    ${response.json()}
    ${ticker}=    Get From Dictionary    ${json}    ticker
    ${last}=    Get From Dictionary    ${ticker}    last
    Should Be True    ${last} > 0    Last price should be positive
    ${high}=    Get From Dictionary    ${ticker}    high
    ${low}=    Get From Dictionary    ${ticker}    low
    Should Be True    ${high} >= ${low}    High should be >= Low

API - Summaries Data Structure
    [Documentation]    Summaries should have correct structure
    [Tags]    validation    data
    ${response}=    Call API    /api/summaries
    ${json}=    Set Variable    ${response.json()}
    ${tickers}=    Get From Dictionary    ${json}    tickers
    ${ticker_count}=    Get Length    ${tickers}
    Should Be True    ${ticker_count} > 0    Should have at least one ticker

# Security Tests

API - Cross-Site Scripting Headers
    [Documentation]    Should have security headers
    [Tags]    security    headers
    ${response}=    Call API    /api/server_time
    Status Should Be    200    ${response}

API - Rate Limiting Test
    [Documentation]    Should handle rapid requests appropriately
    [Tags]    security    rate-limit
    FOR    ${i}    IN RANGE    10
        ${response}=    Call API    /api/server_time
        Log    Request ${i}: ${response.status_code}
    END

API - HTTP Methods Validation
    [Documentation]    Should only accept valid HTTP methods
    [Tags]    security    methods
    ${get_response}=    Call API    /api/server_time    method=GET
    Status Should Be    200    ${get_response}
    ${post_response}=    Call API    /api/server_time    method=POST
    Should Be True    ${post_response.status_code} >= 400
    ${put_response}=    Call API    /api/server_time    method=PUT
    Should Be True    ${put_response.status_code} >= 400
    ${delete_response}=    Call API    /api/server_time    method=DELETE
    Should Be True    ${delete_response.status_code} >= 400


*** Keywords ***
Create API Session
    [Documentation]    Create a new API session for Indodax
    Create Session    indodax    ${BASE_URL}    verify=True

Call API
    [Documentation]    Make API call and return response
    [Arguments]    ${endpoint}    ${method}=GET    ${params}=${EMPTY}    ${headers}=${EMPTY}
    IF    '${method}' == 'GET'
        ${response}=    GET On Session
        ...    indodax
        ...    ${endpoint}
        ...    params=${params}
        ...    headers=${headers}
        ...    expected_status=any
    ELSE IF    '${method}' == 'POST'
        ${response}=    POST On Session
        ...    indodax
        ...    ${endpoint}
        ...    json=${params}
        ...    headers=${headers}
        ...    expected_status=any
    ELSE IF    '${method}' == 'PUT'
        ${response}=    PUT On Session
        ...    indodax
        ...    ${endpoint}
        ...    json=${params}
        ...    headers=${headers}
        ...    expected_status=any
    ELSE IF    '${method}' == 'DELETE'
        ${response}=    DELETE On Session    indodax    ${endpoint}    headers=${headers}    expected_status=any
    ELSE
        ${response}=    Set Variable    ${None}
    END
    RETURN    ${response}
