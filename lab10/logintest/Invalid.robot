*** Settings ***
Documentation    ทดสอบการกรอกฟอร์ม Event Registration
Resource         resource.robot

*** Test Cases ***
Open Event Registration Page
    Open Event Registration Page
    Close Browser

Empty First Name
    Open Event Registration Page
    Input Last Name     Sodsai
    Input Email         somsri@kkumail.com
    Input Phone         081-001-1234
    Click Register Button
    Element Text Should Be    id:errors    *Please enter your first name!!
    Close Browser

Empty Last Name
    Open Event Registration Page
    Input First Name    Somsri
    Input Email         somsri@kkumail.com
    Input Phone         081-001-1234
    Click Register Button
    Element Text Should Be    id:errors    *Please enter your last name!!
    Close Browser

Empty First Name and Last Name
    Open Event Registration Page
    Input Organization  CS KKU
    Input Email         somsri@kkumail.com
    Input Phone         081-001-1234
    Click Register Button
    Element Text Should Be    id:errors    *Please enter your name!!
    Close Browser
Empty Email
    Open Event Registration Page
    Input First Name    Somsri
    Input Last Name     Sodsai
    Input Organization  CS KKU
    Input Phone         081-001-1234
    Click Register Button
    Element Text Should Be    id:errors    *Please enter your email!!
    Close Browser
Empty Phone Number
    Open Event Registration Page
    Input First Name    Somsri
    Input Last Name     Sodsai
    Input Organization  CS KKU
    Input Email         somsri@kkumail.com
    Click Register Button
    Element Text Should Be    id:errors    *Please enter your phone number!!
    Close Browser
Invalid Phone Number
    Open Event Registration Page
    Input First Name    Somsri
    Input Last Name     Sodsai
    Input Organization  CS KKU
    Input Email         somsri@kkumail.com
    Input Phone         1234
    Click Register Button
    Element Text Should Be    id:errors    *Please enter a valid phone number , e.g., 081-234-5678, 081 234 5678, or 081.234.5678
    Close Browser