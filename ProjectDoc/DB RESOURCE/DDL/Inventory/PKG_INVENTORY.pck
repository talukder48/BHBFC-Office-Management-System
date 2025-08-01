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
    BRANCH_CODE    in_product.BRANCH_CODE%type,
    PRODUCT_LIMIT  in_product.PRODUCT_LIMIT%type);
    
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
                                  p_product_limit in number,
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
    
-----Product Statement record type
  type ProductStatement is record(
    Incident_type varchar2(8),
    Incident_date in_purchase_details.purchase_date%type,
    Quantity      in_purchase_details.number_of_item%type,
    Price         varchar2(8),
    Total_price   varchar2(8),
    Total_quantity number);
  type v_product_statement is table of ProductStatement;
  
------Product Statement function

    function fn_get_product_statement(p_loc_code in varchar2,
                                    p_product_code in varchar2,
                                  p_from_date        in date,
                                  p_to_date          in date)
    return v_product_statement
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
                                  
------Damaged Product record type
    type DamagedProductInfo is record(
    LOC_CODE  in_damaged_product.loc_code%type,
    PRODUCT_CODE in_damaged_product.product_code%type,
    ENTRY_DATE  in_damaged_product.entry_date%type,
    NO_OF_ITEMS    in_damaged_product.no_of_items%type,
    ENTRY_BY  in_damaged_product.entry_by%type,
    ENTRY_ON  in_damaged_product.entry_on%type,
    MOD_BY    in_damaged_product.mod_by%type,
    MOD_ON    in_damaged_product.mod_on%type,
    APPROVED_BY    in_damaged_product.APPROVED_BY%type,
    APPROVED_ON    in_damaged_product.APPROVED_ON%type,
    REJECT_BY    in_damaged_product.REJECT_BY%type,
    REJECT_ON    in_damaged_product.REJECT_ON%type);

  type v_DamagedProduct_info is table of DamagedProductInfo;

-------Damaged Product fetch function declaration
    function fn_get_DamagedProduct_Info(p_loc_code  in varchar2,
                                   p_product_code in varchar2,
                                   p_entry_date  in varchar2)
    return v_DamagedProduct_info
    pipelined;
-------procedure declaration                                 
       procedure sp_insert_update_damaged_prod(p_loc_code  in varchar2,
                                      p_product_code in varchar2,
                                      p_entry_date  in date,
                                      p_no_of_items    in number,
                                      p_user      in varchar2,
                                      p_error     out varchar2,
                                      p_msg       out varchar2);
                                      
-------procedure damage
       procedure sp_damage_accept(p_branch_code in varchar2,
                                  p_user_id in varchar2,
                                  p_date in date,
                                  p_product_code in varchar2,
                                  p_amount in number,
                                  p_msg   out varchar2,
                                  p_error out varchar2);
       procedure sp_damage_reject( p_branch_code in varchar2,
                                  p_user_id in varchar2,
                                  p_date in date,
                                  p_product_code in number,
                                  p_msg   out varchar2,
                                  p_error out varchar2);                                                                    
                                  
end PKG_INVENTORY;
/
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
           w_product_info.BRANCH_CODE,
           w_product_info.PRODUCT_LIMIT           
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
                                  p_product_limit in number,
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
         BRANCH_CODE,
         PRODUCT_LIMIT)
      values
        (p_product_code,
         p_product_desc,
         p_category,
         p_product_serial,
         p_user_id,
         sysdate,
         p_branch_code,
         p_product_limit);
         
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
             i.BRANCH_CODE = p_branch_code,
             i.PRODUCT_LIMIT = p_product_limit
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
  amount number := 0;
  begin
 
    SELECT quantity
      into p_quantity
      FROM in_product_quantity i
     where i.product_code = p_product_code
     and i.branch_code = p_branch_code;
     
     select nvl(sum(no_of_items),0) 
     into amount
     FROM in_damaged_product d
     where d.product_code=p_product_code
     and d.loc_code=p_branch_code;
     
     p_quantity:=p_quantity-amount;
  exception
    when others then
      p_error := 'Error in sp_quantity_check' || sqlerrm;
    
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
           w_product_info.BRANCH_CODE,
           w_product_info.PRODUCT_LIMIT           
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


------Damaged product fetch function
    function fn_get_DamagedProduct_Info(p_loc_code  in varchar2,
                                   p_product_code in varchar2,
                                   p_entry_date  in varchar2)
    return v_DamagedProduct_info
    pipelined is
    v_data_exist       number := 0;
    w_DamagedProduct_info DamagedProductInfo;
  
  begin
    SELECT count(b.loc_code)
      into v_data_exist
      FROM in_damaged_product b
     where b.loc_code = p_loc_code
       and b.product_code = p_product_code
       and b.entry_date = p_entry_date;
  
    if v_data_exist != 0 then
    
      select *
        into w_DamagedProduct_info.LOC_CODE,
             w_DamagedProduct_info.PRODUCT_CODE,
             w_DamagedProduct_info.ENTRY_DATE,
             w_DamagedProduct_info.NO_OF_ITEMS,
             w_DamagedProduct_info.ENTRY_BY,
             w_DamagedProduct_info.ENTRY_ON,
             w_DamagedProduct_info.MOD_BY,
             w_DamagedProduct_info.MOD_ON,
             w_DamagedProduct_info.APPROVED_BY,
             w_DamagedProduct_info.APPROVED_ON,
             w_DamagedProduct_info.REJECT_BY,
             w_DamagedProduct_info.REJECT_ON
        FROM in_damaged_product b
      where b.loc_code = p_loc_code
        and b.product_code = p_product_code
        and b.entry_date = p_entry_date;
    
      pipe row(w_DamagedProduct_info);
    end if;
  
  end fn_get_DamagedProduct_Info;
  
  
  
-------Damaged product insert update procedure
    procedure sp_insert_update_damaged_prod(p_loc_code  in varchar2,
                                      p_product_code in varchar2,
                                      p_entry_date  in date,
                                      p_no_of_items    in number,
                                      p_user      in varchar2,
                                      p_error     out varchar2,
                                      p_msg       out varchar2) is
  
    v_data_exist number := 0;
    amount number :=0;
    p_quantity number :=0;
  begin
    
      SELECT quantity
      into p_quantity
      FROM in_product_quantity i
     where i.product_code = p_product_code
     and i.branch_code = p_loc_code;
     
     select nvl(sum(no_of_items),0) 
     into amount
     FROM in_damaged_product d
     where d.product_code=p_product_code
     and d.loc_code=p_loc_code;
     
     p_quantity:=p_quantity-amount;
     
     if p_quantity<p_no_of_items then
       p_error := 'You have not this amount of product available. You have:' || p_quantity||' pieces.';
     else
        SELECT count(b.LOC_CODE)
          into v_data_exist
          FROM in_damaged_product b
         where b.loc_code = p_loc_code
           and b.product_code = p_product_code
           and b.entry_date = p_entry_date;
      
        if v_data_exist = 0 then
          insert into in_damaged_product
            (LOC_CODE,
             PRODUCT_CODE,
             ENTRY_DATE,
             NO_OF_ITEMS,
             ENTRY_BY,
             ENTRY_ON)
          values
            (p_loc_code,
             p_product_code,
             p_entry_date,
             p_no_of_items,
             p_user,
             sysdate);
          p_msg := 'Damaged product info inserted successfully';
        else
          update in_damaged_product b
             set b.NO_OF_ITEMS  = p_no_of_items,
                 b.MOD_BY  = p_user,
                 b.MOD_ON  = sysdate
         where b.loc_code = p_loc_code
           and b.product_code = p_product_code
           and b.entry_date = p_entry_date;
        
          p_msg := 'Damaged Product data updated successfully';
        end if;
    end if;
  exception
    when others then
      p_error := 'Error in sp_insert_update_damaged_product' || sqlerrm;
    
  end sp_insert_update_damaged_prod;



------------------Report------
  function fn_get_product_statement(p_loc_code in varchar2,
                                  p_product_code in varchar2,
                                  p_from_date        in date,
                                  p_to_date          in date)
    return v_product_statement
    pipelined is
  
    w_product_statement ProductStatement;
    total number:=0;
  begin
    select quantity into total from in_product_quantity where FINYEAR='2022-2023' and BRANCH_CODE=p_loc_code and PRODUCT_CODE=p_product_code; 
    for id1 in (      select 
                      'purchase' incident_type,
                      purchase_date incident_date,
                      number_of_item quantity,
                      price||'' price,
                      price*number_of_item||'' total_price
      
                      from in_purchase_details p
                      where (p.item_product = p_product_code and
                       p.purchase_date between p_from_date and p_to_date)
                       
                      union all
     
                      select 
                      'disburse' incident_type,
                      disburse_date incident_date,
                      number_of_item quantity,
                      '' price,
                      '' total_price
                      from in_disburse_details d
                      where (d.item_product = p_product_code and
                       d.disburse_date between p_from_date and p_to_date)
                      ) loop
    
                      w_product_statement.Incident_type := id1.incident_type;
                      w_product_statement.Incident_date := id1.incident_date;
                      w_product_statement.Quantity      := id1.quantity;
                      w_product_statement.Price         := id1.price;
                      w_product_statement.Total_price   := id1.total_price;
                      
                      IF id1.incident_type='purchase' THEN 
                         total:=total+id1.quantity;
                         DBMS_OUTPUT.PUT_LINE( total );
                      ELSE
                         total:=total-id1.quantity;
                      END IF; 
                      w_product_statement.Total_quantity   := total;
                      
                      
                      
                      pipe row(w_product_statement);
                      end loop;
  
  end fn_get_product_statement;
  
  
  ---Damage accept
       procedure sp_damage_accept(p_branch_code in varchar2,
                                  p_user_id in varchar2,
                                  p_date in date,
                                  p_product_code in varchar2,
                                  p_amount in number,
                                  p_msg   out varchar2,
                                  p_error out varchar2) is
    v_data_exist number := 0;
    v_quantity number :=0;

     begin
     if p_date NOT BETWEEN '01-JUL-2022' AND '30-JUN-2023' then
        p_error := 'New authorization can not be executed before closing.Please, contact with admin.';
     else
      SELECT count(i.entry_date)
      into v_data_exist
      FROM in_damaged_product i
     where i.loc_code = p_branch_code
     and i.entry_date = p_date
     and i.product_code = p_product_code
     and i.reject_by is null
     and i.approved_by is null;
  
    if v_data_exist = 0 then
      p_error := 'No list exist for this data';
    else
      update in_damaged_product i
         set i.approved_by   = p_user_id,
             i.approved_on    = sysdate
       where i.loc_code = p_branch_code
     and i.entry_date = p_date
     and i.product_code = p_product_code;
     
     select i.quantity into v_quantity
     from in_product_quantity i
     where i.branch_code=p_branch_code
     and i.product_code=p_product_code;
     
     v_quantity := v_quantity - p_amount;
     update in_product_quantity i
            set i.quantity=v_quantity,
             i.modify_user   = p_user_id,
             i.modify_date    = sysdate
       where i.branch_code = p_branch_code
         and i.product_code=p_product_code;
     
     p_msg := 'Damage record accepted successfully';
   end if;
   end if;
  exception
    when others then
      p_error := 'Error in sp_damage_accept' || sqlerrm;
    
  end sp_damage_accept;
  
  
  -----Damage Reject
      procedure sp_damage_reject( p_branch_code in varchar2,
                                  p_user_id in varchar2,
                                  p_date in date,
                                  p_product_code in number,
                                  p_msg   out varchar2,
                                  p_error out varchar2) is
    v_data_exist number := 0;

  begin
 
    SELECT count(i.entry_date)
      into v_data_exist
      FROM in_damaged_product i
     where i.loc_code = p_branch_code
     and i.entry_date = p_date
     and i.product_code = p_product_code
     and i.reject_by is null
     and i.approved_by is null;
  
    if v_data_exist = 0 then
      p_error := 'No list exist for this data';
    else
      update in_damaged_product i
         set i.reject_by   = p_user_id,
             i.reject_on    = sysdate
       where i.loc_code = p_branch_code
     and i.entry_date = p_date
     and i.product_code = p_product_code;
      p_msg := 'Damage product rejected successfully';
    end if;
  exception
    when others then
      p_error := 'Error in sp_damage_reject' || sqlerrm;
    
  end sp_damage_reject;

end PKG_INVENTORY;
/
