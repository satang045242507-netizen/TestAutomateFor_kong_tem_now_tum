*** Settings ***
Documentation     A test suite for valid login.
#...               Keywords are imported from the resource file
#Default Tags      positive
#Library    SeleniumLibrary
Library    Browser    strict=${False}     #ทำStrict modwเพื่อเลือก Element อันแรกเสมอ
Library    DebugLibrary
#Library    RPA.Cloud.Google
Library    String


Resource    ${CURDIR}/../keywords/common/common_erp.robot
Resource    ${CURDIR}/../keywords/featuresERP/PR _feature.robot
Resource    ${CURDIR}/../keywords/pageerp/PR_page.robot
Resource    ${CURDIR}/../resources/locatorerp/PR_page.robot
Resource    ${CURDIR}/../testcases/TC_ERP.robot