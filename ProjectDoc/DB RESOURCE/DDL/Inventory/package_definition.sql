create or replace package body PKG_INVENTORY is


       --product entry page functions

  function fn_get_product_info(p_product_code in number, p_branch_code in varchar2)
    return v_product_info
    pipelined is
    v_data_exist number := 0;
    w_product_info ProductInfo;
    
  begin
    SELECT count(i.product_desc)
      into v_data_exist
      FROM in_product i
     where i.product_code = p_product_code and 
           i.branch_code = p_branch_code;
    
  if v_data_exist != 0 then

    select *
      into w_product_info.PRODUCT_CODE,
           w_product_info.PRODUCT_DESC,
           w_product_info.CATEGORY,
           w_product_info.PRODUCT_SERIAL,
           w_product_info.QUANTITY,
           w_product_info.ENTRY_USER,
           w_product_info.MODIFY_USER,
           w_product_info.ENTRY_DATE,
           w_product_info.MODIFY_DATE,
           w_product_info.BRANCH_CODE           
      from in_product i
     where i.PRODUCT_CODE = p_product_code
     and   i.branch_code = p_branch_code;
  
    pipe row(w_product_info);
    end if; 
  end fn_get_product_info;
  
    procedure sp_product_entry(   p_product_code in number,
                                  p_product_desc in varchar2,
                                  p_category in varchar2,
                                  p_product_serial in varchar2,
                                  p_user_id in varchar2,
                                  p_branch_code in varchar2,
                                  p_msg   out varchar2,
                                  p_error out varchar2) is
    v_data_exist number := 0;

  begin
 
    SELECT count(i.product_desc)
      into v_data_exist
      FROM in_product i
     where i.product_code = p_product_code
     and i.branch_code = p_branch_code;
  
    if v_data_exist = 0 then
      insert into in_product
        (PRODUCT_CODE,
         PRODUCT_DESC,
         CATEGORY,
         PRODUCT_SERIAL,
         ENTRY_USER,
         ENTRY_DATE,
         BRANCH_CODE)
      values
        (p_product_code,
         p_product_desc,
         p_category,
         p_product_serial,
         p_user_id,
         sysdate,
         p_branch_code);
         
       insert into in_product_quantity
            (FINYEAR,
            BRANCH_CODE,
            PRODUCT_CODE,
            QUANTITY,
            ENTRY_USER,
            ENTRY_DATE)
       values
            ('2022-2023',
             p_branch_code,
             p_product_code,
             0,
             p_user_id,
             sysdate);
         
      p_msg := 'Product inserted successfully';
    else
      update in_product i
         set i.PRODUCT_DESC   = p_product_desc,
             i.CATEGORY    = p_category,
             i.PRODUCT_SERIAL   = p_product_serial,
             i.MODIFY_USER = p_user_id,
             i.MODIFY_DATE = sysdate,
             i.BRANCH_CODE = p_branch_code
       where i.PRODUCT_CODE = p_product_code
       and   i.BRANCH_CODE = p_branch_code;
       
       update in_product_quantity i
         set i.FINYEAR   = '2022-2023',
             i.BRANCH_CODE    = p_branch_code,
             i.QUANTITY   = 0,
             i.MODIFY_USER = p_user_id,
             i.MODIFY_DATE = sysdate
       where i.PRODUCT_CODE = p_product_code
       and   i.BRANCH_CODE = p_branch_code;
      p_msg := 'Product info updated successfully';
    end if;
  exception
    when others then
      p_error := 'Error in sp_product_entry procedure' || sqlerrm;
    
  end sp_product_entry;
  
  
  
  ----Quantity check function
      procedure sp_quantity_check(    p_branch_code in varchar2,
                                      p_product_code in number,
                                      p_quantity   out number,
                                      p_error out varchar2) is

  begin
 
    SELECT quantity
      into p_quantity
      FROM in_product_quantity i
     where i.product_code = p_product_code
     and i.branch_code = p_branch_code;
  exception
    when others then
      p_error := 'Error in sp_loan_disburse_data' || sqlerrm;
    
  end sp_quantity_check;
  
  
  ----view page functions
  
  function fn_fetch_products
    return v_product_info
    pipelined is
  
    w_product_info ProductInfo;
  begin
    select *
      into w_product_info.PRODUCT_CODE,
           w_product_info.PRODUCT_DESC,
           w_product_info.CATEGORY,
           w_product_info.PRODUCT_SERIAL,
           w_product_info.QUANTITY, 
           w_product_info.ENTRY_USER,
           w_product_info.ENTRY_DATE,
           w_product_info.MODIFY_USER,
           w_product_info.MODIFY_DATE,
           w_product_info.BRANCH_CODE           
      from in_product;
  
    pipe row(w_product_info);
  end fn_fetch_products;
  
function get_employee
  return sys_refcursor
as  
  l_rc sys_refcursor;
begin
  open l_rc
   for select * from in_product;

  return l_rc; 
end get_employee;


----Authorization view
  function fn_get_authorization_info
    return v_authorization_info
    pipelined is
  
    w_authorization_info AuthorizationInfo;
  begin
    select *
      into w_authorization_info.DISBURSE_DATE,
           w_authorization_info.DISBURSE_SL, 
           w_authorization_info.REMARKS,
           w_authorization_info.ENTRY_BY,
           w_authorization_info.ENTRY_ON,
           w_authorization_info.REJECT_BY,
           w_authorization_info.REJECT_ON,
           w_authorization_info.AUTH_BY,
           w_authorization_info.AUTH_ON,
           w_authorization_info.BRANCH_CODE,
           w_authorization_info.letter_ref,
           w_authorization_info.requisition_no,
           w_authorization_info.disbursed_branch,
           w_authorization_info.disbursed_dept
                            
      from in_disburse_list i
     where i.AUTH_BY IS NULL;
     
    pipe row(w_authorization_info);
  
  end fn_get_authorization_info;
  
  function test
    RETURN ref_c
    AS
    l_cursor ref_c;
    BEGIN
      OPEN l_cursor FOR
      SELECT *FROM in_disburse_list;
      RETURN l_cursor;
     END;
     
     
     
   procedure sp_purchase_accept(  p_branch_code in varchar2,
                                  p_user_id in varchar2,
                                  p_date in date,
                                  p_serial in number,
                                  p_msg   out varchar2,
                                  p_error out varchar2) is
    v_data_exist number := 0;
    v_quantity number :=0;

     begin
     if p_date NOT BETWEEN '01-JUL-2022' AND '30-JUN-2023' then
        p_error := 'New authorization can not be executed before closing.Please, contact with admin.';
     else
      SELECT count(i.purchase_date)
      into v_data_exist
      FROM in_purchase_list i
     where i.branch_code = p_branch_code
     and i.purchase_date = p_date
     and i.purchase_sl = p_serial
     and i.reject_by is null
     and i.auth_by is null;
  
    if v_data_exist = 0 then
      p_error := 'No list exist for this date and serial';
    else
      update in_purchase_list i
         set i.auth_by   = p_user_id,
             i.auth_on    = sysdate
       where i.branch_code = p_branch_code
     and i.purchase_date = p_date
     and i.purchase_sl = p_serial;
     
     FOR r_product IN
       (select *from in_purchase_details i 
       where i.branch_code = p_branch_code
         and i.purchase_date = p_date
         and i.purchase_sl = p_serial )
     
     LOOP
       v_quantity := 0;
       select quantity into v_quantity from in_product_quantity i
       where i.branch_code = p_branch_code
         and i.product_code = r_product.item_product;
         
       v_quantity := v_quantity + r_product.number_of_item;
       
       update in_product_quantity i
         set i.quantity = v_quantity,
             i.modify_user   = p_user_id,
             i.modify_date    = sysdate
       where i.branch_code = p_branch_code
         and i.product_code = r_product.item_product;
         
--       dbms_output.put_line(r_product.item_product ||':'|| r_product.number_of_item ||':'|| v_quantity);
     END LOOP;
     p_msg := 'Purchase accepted successfully';
   end if;
   end if;
  exception
    when others then
      p_error := 'Error in sp_purchase_accept' || sqlerrm;
    
  end sp_purchase_accept;
  
  ------Purchase Reject function
  procedure sp_purchase_reject(   p_branch_code in varchar2,
                                  p_user_id in varchar2,
                                  p_date in date,
                                  p_serial in number,
                                  p_msg   out varchar2,
                                  p_error out varchar2) is
    v_data_exist number := 0;

  begin
 
    SELECT count(i.purchase_date)
      into v_data_exist
      FROM in_purchase_list i
     where i.branch_code = p_branch_code
     and i.purchase_date = p_date
     and i.purchase_sl = p_serial
     and i.auth_by is null
     and i.reject_by is null;
  
    if v_data_exist = 0 then
      p_error := 'No list exist for this date and serial';
    else
      update in_purchase_list i
         set i.reject_by   = p_user_id,
             i.reject_on    = sysdate
       where i.branch_code = p_branch_code
     and i.purchase_date = p_date
     and i.purchase_sl = p_serial;
      p_msg := 'Purchase rejected successfully';
    end if;
  exception
    when others then
      p_error := 'Error in sp_purchase_reject' || sqlerrm;
    
  end sp_purchase_reject;
  
  
     procedure sp_disburse_accept(p_branch_code in varchar2,
                                  p_user_id in varchar2,
                                  p_date in date,
                                  p_serial in number,
                                  p_msg   out varchar2,
                                  p_error out varchar2) is
    v_data_exist number := 0;
    v_quantity number :=0;

     begin
     if p_date NOT BETWEEN '01-JUL-2022' AND '30-JUN-2023' then
        p_error := 'New authorization can not be executed before closing.Please, contact with admin.';
     else
      SELECT count(i.disburse_date)
      into v_data_exist
      FROM in_disburse_list i
     where i.branch_code = p_branch_code
     and i.disburse_date = p_date
     and i.disburse_sl = p_serial
     and i.reject_by is null
     and i.auth_by is null;
  
    if v_data_exist = 0 then
      p_error := 'No list exist for this date and serial';
    else
      update in_disburse_list i
         set i.auth_by   = p_user_id,
             i.auth_on    = sysdate
       where i.branch_code = p_branch_code
     and i.disburse_date = p_date
     and i.disburse_sl = p_serial;
     
     FOR r_product IN
       (select *from in_disburse_details i 
       where i.branch_code = p_branch_code
         and i.disburse_date = p_date
         and i.disburse_sl = p_serial )
     
     LOOP
       v_quantity := 0;
       select quantity into v_quantity from in_product_quantity i
       where i.branch_code = p_branch_code
         and i.product_code = r_product.item_product;
         
       v_quantity := v_quantity - r_product.number_of_item;
       
       update in_product_quantity i
         set i.quantity = v_quantity,
             i.modify_user   = p_user_id,
             i.modify_date    = sysdate
       where i.branch_code = p_branch_code
         and i.product_code = r_product.item_product;
         
--       dbms_output.put_line(r_product.item_product ||':'|| r_product.number_of_item ||':'|| v_quantity);
     END LOOP;
     p_msg := 'Disburse accepted successfully';
   end if;
   end if;
  exception
    when others then
      p_error := 'Error in sp_disburse_accept' || sqlerrm;
    
  end sp_disburse_accept;
  
  -------Disburse Reject procedure
    procedure sp_disburse_reject( p_branch_code in varchar2,
                                  p_user_id in varchar2,
                                  p_date in date,
                                  p_serial in number,
                                  p_msg   out varchar2,
                                  p_error out varchar2) is
    v_data_exist number := 0;

  begin
 
    SELECT count(i.disburse_date)
      into v_data_exist
      FROM in_disburse_list i
     where i.branch_code = p_branch_code
     and i.disburse_date = p_date
     and i.disburse_sl = p_serial
     and i.auth_by is null
     and i.reject_by is null;
  
    if v_data_exist = 0 then
      p_error := 'No list exist for this date and serial';
    else
      update in_disburse_list i
         set i.reject_by   = p_user_id,
             i.reject_on    = sysdate
       where i.branch_code = p_branch_code
     and i.disburse_date = p_date
     and i.disburse_sl = p_serial;
      p_msg := 'Purchase rejected successfully';
    end if;
  exception
    when others then
      p_error := 'Error in sp_disburse_reject' || sqlerrm;
    
  end sp_disburse_reject;
  -------test
  
   procedure sp_test(  p_branch_code in varchar2,
                                  p_date in date,
                                  p_serial in number) is
    v_data_exist number := 0;

     begin
     FOR r_product IN
       (select *from in_purchase_details i where i.branch_code = p_branch_code
     and i.purchase_date = p_date
     and i.purchase_sl = p_serial )
     
     LOOP
       dbms_output.put_line(r_product.item_product ||':'|| r_product.number_of_item);
     END LOOP;
       
  end sp_test;


end PKG_INVENTORY;
