*** Settings ***
Documentation     A test suite for valid login.
...
...               Keywords are imported from the resource file
Default Tags      positive
#Library    SeleniumLibrary
Library    Browser    strict=${False}     #ทำStrict modwเพื่อเลือก Element อันแรกเสมอ
Library    DebugLibrary
#Library    RPA.Cloud.Google
Library    String
Library    Collections

*** Variables *** 
${Browser}    Chromium 
${URL}        https://qabrains.com/practice-site
${URL2}    https://practice.qabrains.com/
${start_btn}    css=#welcome-note [href="https://practice.qabrains.com"]
${email_txt}   css=[id="email"]
${Password_txt}    css=[id="password"]
${Login_btn}    css=[type="submit"]
${Logout_btn}    css=button:has-text("Logout")
${REG_lbl}    css=[id="demo-module"] Span:has-text("Registration")
${ID.REG_btn}    id=name
${Country_ddl}    id=country
${Account.type_ddl}    id=account
${EmailReg_txt}    id=email
${PassReg_txt}    id=password
${PassconRge_txt}    id=confirm_password
${Signup_btn}    css=[data-slot="button"]



#-Test data    
${Name}    John_hum_doe
${email}    qa_testers@qabrains.com
${pass}    Password123

*** Keywords *** 
Open web 
    Browser.New Browser    ${Browser}    ${False}    args=["--start-maximized"]
    # สำคัญ: ต้องกำหนด viewport เป็น null เพื่อให้มันขยายขนาดตามหน้าต่างที่ถูก maximize
    Browser.New Context    viewport=${None}
    Browser.New Page       ${URL} 

Click start
    Browser.Click    ${start_btn}
    Switch Page     NEW
    Browser.Fill Text    ${email_txt}   ${email}
    Browser.Fill Text    ${Password_txt}    ${pass}
    Browser.Click    ${Login_btn}


Click Logout
    Browser.Wait For Elements State    ${Logout_btn}     visible    timeout=10s
    Browser.Click    ${Logout_btn} 


SEC2 FOR REG
    Browser.Click    ${start_btn}
    Switch Page     NEW
    Browser.Click     ${REG_lbl} 

Fill Name
    Browser.Wait For Elements State    ${ID.REG_btn}  visible   timeout=10s
    Browser.Fill Text    ${ID.REG_btn}    ${Name}


Select Country
    Browser.Select Options By    ${Country_ddl}    index   7

Input Account Type
    Browser.Select Options By    ${Account.type_ddl}    index   1

Input Email
    Browser.Fill Text    ${EmailReg_txt}     ${email}
Input pass
    Browser.Fill Text    ${PassReg_txt}    ${pass}

Confirm Pass
    Browser.Fill Text    ${PassconRge_txt}    ${pass} 

Click SIGNUP
    Browser.Click    ${Signup_btn} 



*** Test Cases ***
#robot -t "Test001  " TestPR.robot
#npx playwright codegen --viewport-size="1600,1000"  https://qabrains.com/practice-site
Test001   
    Open web 
    Click start
    Click Logout
    
   
Test002
    Open web 
    SEC2 FOR REG
    Fill Name
    Select Country
    Input Account Type
    Input Email
    Input pass
    Confirm Pass
    Click SIGNUP