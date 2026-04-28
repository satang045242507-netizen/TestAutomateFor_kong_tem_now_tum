
*** Variables ***   #ประกาศตัวแปร
#Keyword
${Browser}    Chromium 
${URL}        http://10.117.5.10:4500/login
${Login.erp_btn}    css=.btn >> nth=0
${PR2_lbl}            css=summary:has-text("Purchase Request")
${PR.Form_lbl}    css=li:has-text("Purchase Request Form") >> nth=1
${Seller_btn}    css=[type="button"] >> nth=4
${Seller.Epson_btn}     css=[col-id="nameTh"]:has-text("EPSON")
${Department_ddl}    css=#department
${Method_ddl}        css=#procurementMethod
${Action.code_btn}    css=#actionCode
${Item.list.search_btn}    css=[type="button"] >> nth=6
${Item.list.search.modal.Th_btn}    css=[data-ref="eInput"] >> nth=1
${Stock.Action_ddl}                  css=[aria-autocomplete="list"]
${Unit.prize_txt}        css=#unitPrice
${Add.to.cart_btn}    css=[type="button"] >> nth=7
${Save.draft_btn}    css=#btndraft
${Save.approve_btn}    css=#btnpending
${New.PR_btn}    css=[type="button"] >> nth=1
${Switch.to.PRWORKLIST.btn}    css=li:has-text("Purchase Request Worklist") >> nth=1
${Seller.Sulfur_btn}     css=[col-id="nameTh"]:has-text("ซิลเวอร์")
${Seller.Dicofinact_btn}     css=div[role="gridcell"][col-id="nameTh"]:has-text("ไดโคลฟีแนค")
${Seller.Iodine_btn}     css=div[role="gridcell"][col-id="nameTh"]:has-text("โพวิโดน-ไอโอดีน")
${Seller.Clohexidine_btn}     css=div[role="gridcell"][col-id="nameTh"]:has-text("คลอเฮกซิดีน")





#หน้าPR approve
${Main.Apporve.page_icon}    css=[class="fas fa-clipboard-list text-xl"]
${Table.page_tb}    css=div[aria-rowindex="2"]
${Page.size_ddl}    css=[aria-controls="ag-select-list-33"]
${Page.size.num_ddl}    css=#ag-select-list-33 > div:has-text("100")
${Approve.click.filter_btn}  css=[aria-colindex="3"] span[data-ref="eFilterButton"]
${Approve.click.filter.PR_txt}    css=[class="ag-filter-body"] [tabindex="0"] >>nth=0
${Approve.click.filter.Equal_txt}    css=[data-ref="eWrapper"] >> nth=1
${Approve.click.filter.chose_Eqaul.txt}    css=div[aria-posinset="3"]



#Test data
${Sulfur_acid}    ซิลเวอร์ซัลฟาไดอะซีน 
${Dicofinact_med}    ไดโคลฟีแนค
${Iodine_povidence}    โพวิโดน-ไอโอดีน
${Clohexidine}        คลอเฮกซิดีน