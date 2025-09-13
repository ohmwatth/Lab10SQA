*** Settings ***
Documentation    ทดสอบการกรอกฟอร์ม Event Registration
Resource         resource.robot

*** Test Cases ***
Open Event Registration Page
    Open Event Registration Page
    Close Browser

Register Success
    Open Event Registration Page
    Input First Name    Somsri
    Input Last Name     Sodsai
    Input Organization  CS KKU
    Input Email         somsri@kkumail.com
    Input Phone         081-001-1234
    Click Register Button
    Verify Success Page
    Close Browser

Register Success No Organization Info
    Open Event Registration Page
    Input First Name    Somsri
    Input Last Name     Sodsai
    Input Email         somsri@kkumail.com
    Input Phone         081-001-1234
    Click Register Button
    Verify Success Page
    Close Browser