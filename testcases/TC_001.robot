*** Settings ***
Resource    ${CURDIR}/../resources/importerp.robot


*** Test Cases ***
Test EPSON ON PR 
    common_erp.Open web ERP
    PR _feature.E2E test PR
    
   