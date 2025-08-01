create or replace package PKG_INVENTORY is
TYPE ref_c IS REF CURSOR;
--product entry page functions
  type ProductInfo is record(
    PRODUCT_CODE   in_product.PRODUCT_CODE%type,
    PRODUCT_DESC   in_product.PRODUCT_DESC%type,
    CATEGORY       in_product.CATEGORY%type,
    PRODUCT_SERIAL in_product.PRODUCT_SERIAL%type,
    QUANTITY       in_product.QUANTITY%type,
    ENTRY_USER     in_product.ENTRY_USER%type,
    ENTRY_DATE     in_product.ENTRY_DATE%type,
    MODIFY_USER    in_product.MODIFY_USER%type,
    MODIFY_DATE    in_product.MODIFY_DATE%type,
    BRANCH_CODE    in_product.BRANCH_CODE%type);
    
  type v_product_info is table of ProductInfo;

  function fn_get_product_info(p_product_code in number, p_branch_code in varchar2)
    return v_product_info
    pipelined;
    
    
procedure sp_product_entry(   p_product_code in number,
                                  p_product_desc in varchar2,
                                  p_category in varchar2,
                                  p_product_serial in varchar2,
                                  p_user_id in varchar2,
                                  p_branch_code in varchar2,
                                  p_msg   out varchar2,
                                  p_error out varchar2);
                                  
--Disburse quantity check
procedure sp_quantity_check(      p_branch_code in varchar2,
                                  p_product_code in number,
                                  p_quantity   out number,
                                  p_error out varchar2);                       
                                  
                                  
--view page functions




    
    function fn_fetch_products
    return v_product_info
    pipelined;
     
-----Authorization record type
  type AuthorizationInfo is record(
    DISBURSE_DATE   in_disburse_list.DISBURSE_DATE%type,
    DISBURSE_SL     in_disburse_list.DISBURSE_SL%type,
    REMARKS         in_disburse_list.REMARKS%type,
    ENTRY_BY        in_disburse_list.ENTRY_BY%type,
    ENTRY_ON        in_disburse_list.ENTRY_ON%type,
    REJECT_BY       in_disburse_list.REJECT_BY%type,
    REJECT_ON       in_disburse_list.REJECT_ON%type,
    AUTH_BY         in_disburse_list.AUTH_BY%type,
    AUTH_ON         in_disburse_list.AUTH_ON%type,
    BRANCH_CODE     in_disburse_list.BRANCH_CODE%type,
    letter_ref         in_disburse_list.letter_ref%type,
    requisition_no     in_disburse_list.requisition_no%type,
    disbursed_branch   in_disburse_list.disbursed_branch%type,
    disbursed_dept     in_disburse_list.disbursed_dept%type);
  type v_authorization_info is table of AuthorizationInfo;
  
------Authorization function

  function fn_get_authorization_info
    return v_authorization_info
    pipelined;
function test
  return ref_c;
  
-------Purchase Accept procedure
procedure sp_purchase_accept(   p_branch_code in varchar2,
                                  p_user_id in varchar2,
                                  p_date in date,
                                  p_serial in number,
                                  p_msg   out varchar2,
                                  p_error out varchar2);
                                  
                                  
-------Purchase Reject procedure

procedure sp_purchase_reject(   p_branch_code in varchar2,
                                  p_user_id in varchar2,
                                  p_date in date,
                                  p_serial in number,
                                  p_msg   out varchar2,
                                  p_error out varchar2);

--------Disburse Accept procedure

procedure sp_disburse_accept(p_branch_code in varchar2,
                                  p_user_id in varchar2,
                                  p_date in date,
                                  p_serial in number,
                                  p_msg   out varchar2,
                                  p_error out varchar2);
--------Disburse Reject procedure
 procedure sp_disburse_reject( p_branch_code in varchar2,
                                  p_user_id in varchar2,
                                  p_date in date,
                                  p_serial in number,
                                  p_msg   out varchar2,
                                  p_error out varchar2);
------test
procedure sp_test(  p_branch_code in varchar2,
                                  p_date in date,
                                  p_serial in number);
end PKG_INVENTORY;
