create or replace package pkg_autopost is

  procedure sp_autopost_api(p_branch_code     in varchar2,
                            p_customer_mobile in varchar2,
                            p_loan_code       in varchar2,
                            p_memo_no         in varchar2,
                            p_purpose_code    in varchar2,
                            p_transaction_id  in varchar2,
                            p_txn_amount      in varchar2,
                            p_txn_date        in varchar2,
                            p_txn_receiver    in varchar2,
                            p_vat_amount      in varchar2,
                            p_pay_mode        in varchar2,
                            p_reference       out varchar2,
                            p_balance         out number,
                            p_sms             out varchar2,
                            p_error_message   out varchar2);
  procedure sp_autopost_reverse_api(p_branch_code     in varchar2,
                                    p_customer_mobile in varchar2,
                                    p_loan_code       in varchar2,
                                    p_memo_no         in varchar2,
                                    p_purpose_code    in varchar2,
                                    p_transaction_id  in varchar2,
                                    p_txn_amount      in varchar2,
                                    p_txn_date        in varchar2,
                                    p_txn_receiver    in varchar2,
                                    p_vat_amount      in varchar2,
                                    p_pay_mode        in varchar2,
                                    p_reference       out varchar2,
                                    p_balance         out number,
                                    p_sms             out varchar2,
                                    p_error_message   out varchar2);

  function fn_get_current_month_deposit(p_loc_code  in varchar2,
                                        p_loan_code in varchar2,
                                        p_pay_date  in date,
                                        p_purpose   in varchar2)
    return number;
  procedure sp_autopost_expenditure(p_branch    in varchar2,
                                    p_glcode    in varchar2,
                                    p_tran_date in date,
                                    p_Ho_branch in varchar2,
                                    p_user_id   in varchar2,
                                    p_batch     out varchar2,
                                    p_error     out varchar2);
  procedure sp_autopost_income(p_branch    in varchar2,
                               p_glcode    in varchar2,
                               p_tran_date in date,
                               p_Ho_branch in varchar2,
                               p_user_id   in varchar2,
                               p_batch     out varchar2,
                               p_error     out varchar2);
  function fn_get_batch_SL(p_branch_code in varchar2, p_txn_date in date)
    return number;
  function get_product_nature(p_office_code in varchar2,
                              p_loan_code   in varchar2) return varchar2;
end pkg_autopost;
/
create or replace package body pkg_autopost is
 procedure sp_autopost_to_LMS(p_branch_code     in varchar2,
                                  p_loan_code       in varchar2,
                                  p_memo_no         in varchar2,
                                  p_txn_amount      in varchar2,
                                  p_txn_date        in varchar2,
                                  p_txn_receiver    in varchar2,
                                  p_bank_code       in varchar2,
                                  p_product_nature  in varchar2,
                                  p_error_message   out varchar2
                                  ) is
   begin
     
    if p_product_nature = 'EMI' then
          insert into tmp_receipt@emidb
            (period, bank,loan_type, loan_acc, loan_cat, loc_code, memo_no, pay_date,pay_amt, purpose, entry_user, entry_date, ln_type_bk, error_code, ent_sl_no, idcp, loan_product, actual_loc_code, actual_error, branch_code)
          values
            (rtrim(to_char(to_date(p_txn_date, 'dd/mm/rrrr'), 'MON')) ||'-22-23',p_bank_code, substr(p_loan_code, 1, 1), substr(p_loan_code, 2, 8),'00', p_branch_code,p_memo_no,p_txn_date,p_txn_amount,'M',p_txn_receiver,trunc(sysdate), substr(p_loan_code, 1, 1), '', p_memo_no, 'N', substr(p_loan_code, 13, 1), p_branch_code,   '', p_branch_code);
        elsif p_product_nature = 'ISF' then
           insert into tmp_receipt@isfdb
            (period, bank,loan_type, loan_acc, loan_cat, loc_code, memo_no, pay_date,pay_amt, purpose, entry_user, entry_date, ln_type_bk, error_code, ent_sl_no, idcp, loan_product, actual_loc_code, actual_error, branch_code)
          values
            (rtrim(to_char(to_date(p_txn_date, 'dd/mm/rrrr'), 'MON')) ||'-22-23',p_bank_code, substr(p_loan_code, 1, 1), substr(p_loan_code, 2, 8),'00', p_branch_code,p_memo_no,p_txn_date,p_txn_amount,'M',p_txn_receiver,  trunc(sysdate), substr(p_loan_code, 1, 1), '', p_memo_no, 'N', substr(p_loan_code, 13, 1), p_branch_code,   '', p_branch_code);
        elsif p_product_nature = 'OCR' then
           insert into tmp_receipt@ocrdb
            (period, bank,loan_type, loan_acc, loan_cat, loc_code, memo_no, pay_date,pay_amt, purpose, entry_user, entry_date, ln_type_bk, error_code, ent_sl_no, idcp, loan_product, actual_loc_code, actual_error, branch_code)
          values
            (rtrim(to_char(to_date(p_txn_date, 'dd/mm/rrrr'), 'MON')) ||'-22-23',p_bank_code, substr(p_loan_code, 1, 1), substr(p_loan_code, 2, 8),'00', p_branch_code,p_memo_no,p_txn_date,p_txn_amount,'M',p_txn_receiver,  trunc(sysdate), substr(p_loan_code, 1, 1), '', p_memo_no, 'N', substr(p_loan_code, 13, 1), p_branch_code,   '', p_branch_code);
       elsif p_product_nature = 'GOV' then
            insert into tmp_receipt@govdb
            (period, bank,loan_type, loan_acc, loan_cat, loc_code, memo_no, pay_date,pay_amt, purpose, entry_user, entry_date, ln_type_bk, error_code, ent_sl_no, idcp, actual_loc_code, actual_error, branch_code)
          values
            (rtrim(to_char(to_date(p_txn_date, 'dd/mm/rrrr'), 'MON')) ||'-22-23',p_bank_code, substr(p_loan_code, 1, 1), substr(p_loan_code, 2, 8),substr(p_loan_code, 10, 2), p_branch_code,p_memo_no,p_txn_date,p_txn_amount,'M',p_txn_receiver,  trunc(sysdate), substr(p_loan_code, 1, 1), '', p_memo_no, 'N', p_branch_code,   '', p_branch_code);
       elsif p_product_nature = 'OLD' then
            insert into tmp_receipt@olddb
            (period, bank,loan_type, loan_acc, loan_cat, loc_code, memo_no, pay_date,pay_amt, purpose, entry_user, entry_date, ln_type_bk, error_code, ent_sl_no, idcp, actual_loc_code, actual_error, branch_code)
          values
            (rtrim(to_char(to_date(p_txn_date, 'dd/mm/rrrr'), 'MON')) ||'-22-23',p_bank_code, substr(p_loan_code, 1, 1), substr(p_loan_code, 2, 8),substr(p_loan_code, 10, 2), p_branch_code,p_memo_no,p_txn_date,p_txn_amount,'M',p_txn_receiver,  trunc(sysdate), substr(p_loan_code, 1, 1), '', p_memo_no, 'N', p_branch_code,   '', p_branch_code);
       end if;

   exception when others then 
      p_error_message:='sp_autopost_to_LMS'||sqlerrm;
           
   end sp_autopost_to_LMS;
   function fn_get_loan_Balance_LMS(p_branchCode     in varchar2,
                                               p_loanCode       in varchar2,
                                               p_product_nature in varchar2)
  return number is
  v_balance number := 0;
begin

  if p_product_nature = 'ISF' then
    select b.cum_prin_bal + b.cum_int_bal
      into v_balance
      from tmp_rpt_bal@isfdb b
     where b.loc_code = p_branchCode
       and b.loan_code = p_loanCode;
  elsif p_product_nature = 'EMI' then
    select b.cum_prin_bal + b.cum_int_bal
      into v_balance
      from tmp_rpt_bal@emidb b
     where b.loc_code = p_branchCode
       and b.loan_code = p_loanCode;
  
  elsif p_product_nature = 'OLD' then
    select b.cum_prin_bal + b.cum_int_bal
      into v_balance
      from tmp_rpt_bal@olddb b
     where b.loc_code = p_branchCode
       and b.loan_code = p_loanCode;
   elsif p_product_nature = 'GOV' then
    select b.cum_prin_bal + b.cum_int_bal
      into v_balance
      from tmp_rpt_bal@govdb b
     where b.loc_code = p_branchCode
       and b.loan_code = p_loanCode;     
  elsif p_product_nature = 'OCR' then
    select b.cum_prin_bal + b.cum_int_bal
      into v_balance
      from tmp_rpt_bal@ocrdb b
     where b.loc_code = p_branchCode
       and b.loan_code = p_loanCode; 
  
  end if; 
  return v_balance;
exception
  when others then
    return 0;
end fn_get_loan_Balance_LMS;


  function get_product_nature(p_office_code in varchar2,
                              p_loan_code   in varchar2) return varchar2 is
  
  begin
    for idx in (select loan_code
                  from loan_mas@olddb b
                 where b.loc_code = p_office_code
                   and b.loan_code = p_loan_code) loop
    
      return 'OLD';
    end loop;
  
    for idx in (select loan_code
                  from loan_mas@emidb b
                 where b.loc_code = p_office_code
                   and b.loan_code = p_loan_code) loop
    
      return 'EMI';
    end loop;
  
    for idx in (select loan_code
                  from loan_mas@isfdb b
                 where b.loc_code = p_office_code
                   and b.loan_code = p_loan_code) loop
    
      return 'ISF';
    end loop;
  
    for idx in (select loan_code
                  from loan_mas@ocrdb b
                 where b.loc_code = p_office_code
                   and b.loan_code = p_loan_code) loop
    
      return 'OCR';
    end loop;
  
    for idx in (select loan_code
                  from loan_mas@govdb b
                 where b.loc_code = p_office_code
                   and b.loan_code = p_loan_code) loop
    
      return 'GOV';
    end loop;
    return 'NF';
  end get_product_nature;
  function fn_get_db_tye(p_branch_code in varchar2,
                         p_loan_code   in varchar2) return varchar2
  
   is
    v_db_type varchar2(5) := '';
  begin
    v_db_type := get_product_nature(p_branch_code, p_loan_code);
  
    if v_db_type = 'NF' then
      select a.product_nature
        into v_db_type
        from loan_account a
       where a.loc_code = p_branch_code
         and a.loan_code = p_loan_code;
    
      return v_db_type;
    else
      return v_db_type;
    end if;
  end fn_get_db_tye;

  function fn_get_batch_SL(p_branch_code in varchar2, p_txn_date in date)
    return number is
    v_batch_number number := 0;
  begin
    for idx in (select *
                  from as_batch_sl b
                 where b.branch_code = p_branch_code
                   and b.tran_date = p_txn_date) loop
      v_batch_number := idx.batch_sl + 1;
    end loop;
    return v_batch_number;
  end fn_get_batch_SL;
  function fn_get_current_month_deposit(p_loc_code  in varchar2,
                                        p_loan_code in varchar2,
                                        p_pay_date  in date,
                                        p_purpose   in varchar2)
    return number is
  
    v_current_month_deposit number := 0;
    v_from_date             date;
    v_to_date               date;
  begin
  
    select '01-' || substr(upper(to_char(p_pay_date, 'Month')), 1, 3) || '-' ||
           to_number(to_char(p_pay_date, 'YYYY')) month_start_date,
           trunc(p_pay_date)
      into v_from_date, v_to_date
      from dual;
  
    select nvl(sum(case substr(d.transaction_id, 1, 1)
                     when 'R' then
                      d.txn_amount * -1
                     else
                      d.txn_amount
                   end),
               0) current_month_deposit
      into v_current_month_deposit
      from api_transaction_data d
     where d.branch_code = p_loc_code
       and d.loan_code = p_loan_code
       and d.purpose_code = p_purpose
       and to_date(d.txn_date) between v_from_date and v_to_date;
    return v_current_month_deposit;
  
  exception
    when others then
      return 0;
  end fn_get_current_month_deposit;

  procedure sp_autopost_api(p_branch_code     in varchar2,
                            p_customer_mobile in varchar2,
                            p_loan_code       in varchar2,
                            p_memo_no         in varchar2,
                            p_purpose_code    in varchar2,
                            p_transaction_id  in varchar2,
                            p_txn_amount      in varchar2,
                            p_txn_date        in varchar2,
                            p_txn_receiver    in varchar2,
                            p_vat_amount      in varchar2,
                            p_pay_mode        in varchar2,
                            p_reference       out varchar2,
                            p_balance         out number,
                            p_sms             out varchar2,
                            p_error_message   out varchar2) is
  
    v_batch_sl       number := 0;
    v_ho_batch_sl    number := 0;
    v_dbType         varchar2(5) := '';
    v_Remarks        as_transaction_list.remarks%type := '';
    v_narration      as_transaction.naration%type := '';
    v_reference      as_transaction.chq_reference%type := '';
    v_borrower_name  loan_account.borrower_name%type := '';
    v_branch_gl_code varchar2(13) := '';
    v_error          varchar2(100) := '';
    v_collection_Account     varchar2(13) := '';
    v_vat_account         varchar2(13) := '';
    v_bank_code      varchar2(10) := '';
  begin
  
   
    select l.collection_account, l.vat_account, l.bank_code
      into v_collection_Account, v_vat_account, v_bank_code
      from api_banklist l
     where l.bank_id = p_txn_receiver;
  
    v_batch_sl    := fn_get_batch_SL(p_branch_code, p_txn_date);
    v_ho_batch_sl := fn_get_batch_SL('9999', p_txn_date);
    v_dbType      := fn_get_db_tye(p_branch_code, p_loan_code);
    v_reference   := 'Txnid:' || p_transaction_id;
    begin
      select a.borrower_name
        into v_borrower_name
        from loan_account a
       where a.loc_code = p_branch_code
         and a.loan_code = p_loan_code;
    
    exception
      when others then
        v_borrower_name := '';
      
    end;
    v_Remarks   := 'Autopost By ' || p_txn_receiver ||
                   ' Bank API. Borrower Name: ' || trim(v_borrower_name) ||
                   '  Depositor Mobile : ' || p_customer_mobile ||
                   '  payment mode: ' || p_pay_mode;
    v_narration := 'Autopost By ' || p_txn_receiver ||
                   ' ->Deposited By Loancode:' || p_loan_code ||
                   ' Memo No: ' || p_memo_no;
    select m.glcode
      into v_branch_gl_code
      from AS_BR_COLLECTIONGL_MAP m
     where m.branch_code = p_branch_code;
  
    if v_batch_sl <> 0 and v_ho_batch_sl <> 0 then
    
      for idx in (select *
                    from as_purpose_param p
                   where p.purpose_code = p_purpose_code) loop
      
        if idx.purpose_code = '11' then
          if p_error_message is null then
            sp_autopost_to_LMS(p_branch_code,
                               p_loan_code,
                               p_memo_no,
                               p_txn_amount,
                               p_txn_date,
                               p_txn_receiver,
                               v_bank_code,
                               v_dbType,
                               v_error);
            p_balance := fn_get_loan_Balance_LMS(p_branch_code,
                                                 p_loan_code,
                                                 v_dbType) -
                         (p_txn_amount +
                          fn_get_current_month_deposit(p_branch_code,
                                                       p_loan_code,
                                                       p_txn_date,
                                                       p_purpose_code));
          
            if p_balance < 0 then
              p_sms := 'BDT ' || p_txn_amount || ' has credited to A/C(' ||
                       substr(p_loan_code, 1, 2) || '***' ||
                       substr(p_loan_code, 10, 4) || ')' || 'dated on ' ||
                       p_txn_date || '.Txn id:' || p_transaction_id || '.';
            
            else
            
            /*  p_sms := 'BDT ' || p_txn_amount || ' has credited to A/C(' ||
                         substr(p_loan_code, 1, 2) || '***' ||
                         substr(p_loan_code, 10, 4) || ')' || 'dated on ' ||
                         p_txn_date || '.Txn id:' || p_transaction_id || '.';
              */
              
              p_sms := 'BDT ' || p_txn_amount ||
                       ' has been credited to A/C(' ||
                       substr(p_loan_code, 1, 2) || '***' ||
                       substr(p_loan_code, 10, 4) || ')' || 'dated on ' ||
                       p_txn_date || '. Txn id:' || p_transaction_id ||
                       '. Current Balance is BDT ' || p_balance || '.';
            
            end if;
          
          end if;
        else
          p_sms := 'BDT ' || p_txn_amount || ' has credited to A/C(' ||
                   substr(p_loan_code, 1, 2) || '***' ||
                   substr(p_loan_code, 10, 4) || ')' || 'dated on ' ||
                   p_txn_date || '.Txn id:' || p_transaction_id || '.';
        
        end if;
        -- HO Voucher Part ; 
        BEGIN
        
          insert into as_transaction
            (entity_num,branch,tran_date,glcode, tran_sl,dr_amount,cr_amount,batch_no, naration, chq_reference)
          values
            (1,'9999', p_txn_date,v_collection_Account,1,p_txn_amount, 0,v_ho_batch_sl,v_narration,v_reference);
             
          insert into as_transaction
            (entity_num,branch,tran_date,glcode, tran_sl,dr_amount,cr_amount,batch_no, naration, chq_reference)
          values
           (1,'9999', p_txn_date, v_branch_gl_code,2,0, p_txn_amount, v_ho_batch_sl,v_narration,v_reference);
         
         if p_vat_amount <> 0 then
            insert into as_transaction
              (entity_num,branch, tran_date,glcode,tran_sl,dr_amount,cr_amount, batch_no, naration,chq_reference)
            values
              (1, '9999',p_txn_date,v_vat_account,3, p_vat_amount,0,v_ho_batch_sl,v_narration, v_reference);
            insert into as_transaction
              (entity_num,branch, tran_date,glcode,tran_sl,dr_amount,cr_amount, batch_no, naration,chq_reference)
            values
              (1, '9999', p_txn_date,'520000000',4,0,p_vat_amount,v_ho_batch_sl,v_narration,v_reference);        
          end if;
        
          
        
          insert into as_transaction_list
            (entity_num,orginated_branch,tran_date, batch_no,transaction_type,remarks,dr_amount,cr_amount,enty_by, enty_on,check_by,check_on)
          values
            (1,'9999',p_txn_date, v_ho_batch_sl,'V',v_Remarks || ' for ' || idx.purpose_desc, p_txn_amount + p_vat_amount,p_txn_amount + p_vat_amount,'API',trunc(sysdate), 'API',trunc(sysdate));
        
          --Branch Voucher Part;  
        
          insert into as_transaction
            (entity_num,branch, tran_date,glcode,tran_sl,dr_amount,cr_amount, batch_no, naration,chq_reference)
          values
            (1,p_branch_code, p_txn_date,'500000001',1, p_txn_amount,0,v_batch_sl,v_narration, v_reference);
        
          insert into as_transaction
            (entity_num,branch, tran_date,glcode,tran_sl,dr_amount,cr_amount, batch_no, naration,chq_reference)
          values
            (1,p_branch_code,p_txn_date,idx.gl_code,2, 0,p_txn_amount,v_batch_sl,v_narration,v_reference);
        
          insert into as_transaction_list
            (entity_num,orginated_branch,tran_date, batch_no,transaction_type, remarks,dr_amount,cr_amount, enty_by, enty_on,check_by, check_on)
          values
            (1, p_branch_code, p_txn_date, v_batch_sl, 'V', v_Remarks, p_txn_amount, p_txn_amount,'API',trunc(sysdate),'API',trunc(sysdate));
        
          update as_batch_sl s
             set s.batch_sl = v_batch_sl
           where s.branch_code = p_branch_code
             and s.tran_date = p_txn_date;
        
          update as_batch_sl s
             set s.batch_sl = v_ho_batch_sl
           where s.branch_code = '9999'
             and s.tran_date = p_txn_date;
        
          p_reference := p_txn_date || '=[' || '9999' || ',' ||
                         p_branch_code || ']-[' || v_ho_batch_sl || ',' ||
                         v_batch_sl || ']';
        
        Exception
          when others then
            p_error_message := 'GAS: Error' || sqlerrm;
          
        END;
      
      end loop;
    else
      p_error_message := 'Must Run Day begin process !!';
    end if;
  
    if p_error_message is null then
    null;
      pkg_gas.sp_BatchAUthorize(p_branch_code,
                                p_txn_date,
                                v_batch_sl,
                                'API',
                                p_error_message);
      pkg_gas.sp_BatchAUthorize('9999',
                                p_txn_date,
                                v_ho_batch_sl,
                                'API',
                                p_error_message);
    
    end if;
  
  exception
    when others then
      p_error_message := 'Error in sp_autopost_api' || sqlerrm;
  end sp_autopost_api;
  procedure sp_autopost_reverse_api(p_branch_code     in varchar2,
                                    p_customer_mobile in varchar2,
                                    p_loan_code       in varchar2,
                                    p_memo_no         in varchar2,
                                    p_purpose_code    in varchar2,
                                    p_transaction_id  in varchar2,
                                    p_txn_amount      in varchar2,
                                    p_txn_date        in varchar2,
                                    p_txn_receiver    in varchar2,
                                    p_vat_amount      in varchar2,
                                    p_pay_mode        in varchar2,
                                    p_reference       out varchar2,
                                    p_balance         out number,
                                    p_sms             out varchar2,
                                    p_error_message   out varchar2) is
  
    v_batch_sl       number := 0;
    v_ho_batch_sl    number := 0;
    v_dbType         varchar2(5) := '';
    v_Remarks        as_transaction_list.remarks%type := '';
    v_narration      as_transaction.naration%type := '';
    v_reference      as_transaction.chq_reference%type := '';
    v_borrower_name  loan_account.borrower_name%type := '';
    v_branch_gl_code varchar2(13) := '';
  
    v_collection_Account varchar2(13) := '';
    v_vat_account     varchar2(13) := '';
    v_bank_code  varchar2(10) := '';
  
  begin
  
     select l.collection_account, l.vat_account, l.bank_code
      into v_collection_Account, v_vat_account, v_bank_code
      from api_banklist l
     where l.bank_id = p_txn_receiver;
  
    v_batch_sl    := fn_get_batch_SL(p_branch_code, trunc(sysdate));
    v_ho_batch_sl := fn_get_batch_SL('9999', trunc(sysdate));
    v_dbType      := fn_get_db_tye(p_branch_code, p_loan_code);
    v_reference   := 'Txnid:' || p_transaction_id;
    begin
      select a.borrower_name
        into v_borrower_name
        from loan_account a
       where a.loc_code = p_branch_code
         and a.loan_code = p_loan_code;
    
    exception
      when others then
        v_borrower_name := '';
      
    end;
    v_Remarks   := 'Transaction reverse :Autopost By ' || p_txn_receiver ||
                   ' Bank API. Borrower Name: ' || trim(v_borrower_name) ||
                   ' & Depositor Mobile : ' || p_customer_mobile ||
                   '  payment mode: ' || p_pay_mode || ' Transaction ID:' ||
                   p_transaction_id;
    v_narration := 'Autopost reversed By ' || p_txn_receiver ||
                   ' for Loancode:' || p_loan_code || ' Memo No: ' ||
                   p_memo_no;
    select m.glcode
      into v_branch_gl_code
      from AS_BR_COLLECTIONGL_MAP m
     where m.branch_code = p_branch_code;
  
    if v_batch_sl <> 0 and v_ho_batch_sl <> 0 then
      for idx in (select *
                    from as_purpose_param p
                   where p.purpose_code = p_purpose_code) loop
      
        -- HO Voucher Part ; 
        if idx.purpose_code = '11' then
        
          if p_error_message is null then
            if v_dbType = 'EMI' then
              delete from tmp_receipt@emidb p
               where p.entry_user = p_txn_receiver
                 and p.loan_acc = substr(p_loan_code, 2, 8)
                 and p.loan_cat = substr(p_loan_code, 10, 2)
                 and p.loc_code = p_branch_code
                 and p.pay_date = p_txn_date
                 and p.memo_no = p_memo_no
                 and p.bank = v_bank_code
                 and p.loan_type = substr(p_loan_code, 1, 1);
            elsif v_dbType = 'ISF' then
              delete from tmp_receipt@isfdb p
               where p.entry_user = p_txn_receiver
                 and p.loan_acc = substr(p_loan_code, 2, 8)
                 and p.loan_cat = substr(p_loan_code, 10, 2)
                 and p.loc_code = p_branch_code
                 and p.pay_date = p_txn_date
                 and p.memo_no = p_memo_no
                 and p.bank = v_bank_code
                 and p.loan_type = substr(p_loan_code, 1, 1);
            elsif v_dbType = 'OCR' then
              delete from tmp_receipt@ocrdb p
               where p.entry_user = p_txn_receiver
                 and p.loan_acc = substr(p_loan_code, 2, 8)
                 and p.loan_cat = substr(p_loan_code, 10, 2)
                 and p.loc_code = p_branch_code
                 and p.pay_date = p_txn_date
                 and p.memo_no = p_memo_no
                 and p.bank = v_bank_code
                 and p.loan_type = substr(p_loan_code, 1, 1);
            elsif v_dbType = 'OLD' then
              delete from tmp_receipt@olddb p
               where p.entry_user = p_txn_receiver
                 and p.loan_acc = substr(p_loan_code, 2, 8)
                 and p.loan_cat = substr(p_loan_code, 10, 2)
                 and p.loc_code = p_branch_code
                 and p.pay_date = p_txn_date
                 and p.memo_no = p_memo_no
                 and p.bank = v_bank_code
                 and p.loan_type = substr(p_loan_code, 1, 1);
            elsif v_dbType = 'GOV' then
              delete from tmp_receipt@govdb p
               where p.entry_user = p_txn_receiver
                 and p.loan_acc = substr(p_loan_code, 2, 8)
                 and p.loan_cat = substr(p_loan_code, 10, 2)
                 and p.loc_code = p_branch_code
                 and p.pay_date = p_txn_date
                 and p.memo_no = p_memo_no
                 and p.bank = v_bank_code
                 and p.loan_type = substr(p_loan_code, 1, 1);
            end if;
          
            p_sms := 'BDT ' || p_txn_amount ||
                     ' has been reversed for A/C(' ||
                     substr(p_loan_code, 1, 2) || '***' ||
                     substr(p_loan_code, 10, 4) || ')' || 'Txn. dated on ' ||
                     p_txn_date || '. Txn id:' || p_transaction_id;
          end if;
        else
          p_sms := 'BDT ' || p_txn_amount || ' has been reversed for A/C(' ||
                   substr(p_loan_code, 1, 2) || '***' ||
                   substr(p_loan_code, 10, 4) || ')' || 'Txn. dated on ' ||
                   p_txn_date || '. Txn id:' || p_transaction_id || '.';
        
        end if;
      
        BEGIN
        
          insert into as_transaction
            (entity_num,
             branch,
             tran_date,
             glcode,
             tran_sl,
             dr_amount,
             cr_amount,
             batch_no,
             naration,
             chq_reference)
          values
            (1,
             '9999',
             trunc(sysdate),
             v_collection_Account,
             1,
             0,
             p_txn_amount,
             v_ho_batch_sl,
             v_narration,
             v_reference);
        
          if p_vat_amount <> 0 then
            insert into as_transaction
              (entity_num,
               branch,
               tran_date,
               glcode,
               tran_sl,
               dr_amount,
               cr_amount,
               batch_no,
               naration,
               chq_reference)
            values
              (1,
               '9999',
               trunc(sysdate),
               v_vat_account,
               3,
               0,
               p_vat_amount,
               v_ho_batch_sl,
               v_narration,
               v_reference);
            insert into as_transaction
              (entity_num,
               branch,
               tran_date,
               glcode,
               tran_sl,
               dr_amount,
               cr_amount,
               batch_no,
               naration,
               chq_reference)
            values
              (1,
               '9999',
               trunc(sysdate),
               '520000000',
               4,
               p_vat_amount,
               0,
               v_ho_batch_sl,
               v_narration,
               v_reference);
          
          end if;
        
          insert into as_transaction
            (entity_num,
             branch,
             tran_date,
             glcode,
             tran_sl,
             dr_amount,
             cr_amount,
             batch_no,
             naration,
             chq_reference)
          values
            (1,
             '9999',
             trunc(sysdate),
             v_branch_gl_code,
             2,
             p_txn_amount,
             0,
             v_ho_batch_sl,
             v_narration,
             v_reference);
        
          insert into as_transaction_list
            (entity_num,
             orginated_branch,
             tran_date,
             batch_no,
             transaction_type,
             remarks,
             dr_amount,
             cr_amount,
             enty_by,
             enty_on,
             check_by,
             check_on)
          values
            (1,
             '9999',
             trunc(sysdate),
             v_ho_batch_sl,
             'V',
             v_Remarks || ' for ' || idx.purpose_desc,
             p_txn_amount + p_vat_amount,
             p_txn_amount + p_vat_amount,
             'API',
             trunc(sysdate),
             'API',
             trunc(sysdate));
        
          --Branch Voucher Part;  
        
          insert into as_transaction
            (entity_num,
             branch,
             tran_date,
             glcode,
             tran_sl,
             dr_amount,
             cr_amount,
             batch_no,
             naration,
             chq_reference)
          values
            (1,
             p_branch_code,
             trunc(sysdate),
             '500000001',
             1,
             0,
             p_txn_amount,
             v_batch_sl,
             v_narration,
             v_reference);
        
          insert into as_transaction
            (entity_num,
             branch,
             tran_date,
             glcode,
             tran_sl,
             dr_amount,
             cr_amount,
             batch_no,
             naration,
             chq_reference)
          values
            (1,
             p_branch_code,
             trunc(sysdate),
             idx.gl_code,
             2,
             p_txn_amount,
             0,
             v_batch_sl,
             v_narration,
             v_reference);
        
          insert into as_transaction_list
            (entity_num,
             orginated_branch,
             tran_date,
             batch_no,
             transaction_type,
             remarks,
             dr_amount,
             cr_amount,
             enty_by,
             enty_on,
             check_by,
             check_on)
          values
            (1,
             p_branch_code,
             trunc(sysdate),
             v_batch_sl,
             'V',
             v_Remarks,
             p_txn_amount,
             p_txn_amount,
             'API',
             trunc(sysdate),
             'API',
             trunc(sysdate));
        
          update as_batch_sl s
             set s.batch_sl = v_batch_sl
           where s.branch_code = p_branch_code
             and s.tran_date = trunc(sysdate);
        
          update as_batch_sl s
             set s.batch_sl = v_ho_batch_sl
           where s.branch_code = '9999'
             and s.tran_date = trunc(sysdate);
        
          p_reference := trunc(sysdate) || '=[' || '9999' || ',' ||
                         p_branch_code || ']-[' || v_ho_batch_sl || ',' ||
                         v_batch_sl || ']';
        
        Exception
          when others then
            p_error_message := 'GAS: Error' || sqlerrm;
          
        END;
      
      end loop;
    else
      p_error_message := 'Must Run Day begin process !!';
    end if;
  
    if p_error_message is null then
    
      pkg_gas.sp_BatchAUthorize(p_branch_code,
                                trunc(sysdate),
                                v_batch_sl,
                                'API',
                                p_error_message);
      pkg_gas.sp_BatchAUthorize('9999',
                                trunc(sysdate),
                                v_ho_batch_sl,
                                'API',
                                p_error_message);
    
    end if;
  
  exception
    when others then
      p_error_message := 'Error in sp_autopost_api' || sqlerrm;
  end sp_autopost_reverse_api;

  procedure sp_autopost_expenditure(p_branch    in varchar2,
                                    p_glcode    in varchar2,
                                    p_tran_date in date,
                                    p_Ho_branch in varchar2,
                                    p_user_id   in varchar2,
                                    p_batch     out varchar2,
                                    p_error     out varchar2) is
    v_ho_glcode varchar2(15);
    v_br_glcode varchar2(15);
    v_ho_batch  number := 0;
    v_br_batch  number := 0;
    v_batch_sum number := 0;
    v_batch_sl  number := 0;
    V_balance   number(18, 2);
    v_narration varchar2(200) := '';
    V_EXCEPTION EXCEPTION;
  begin
  
    SELECT b.cur_bal
      into V_balance
      FROM as_glbalance b
     where b.branch = p_branch
       and b.glcode = p_glcode;
    if V_balance <> 0 then
    
      v_br_batch := pkg_autopost.fn_get_batch_SL(p_branch, p_tran_date);
      v_ho_batch := pkg_autopost.fn_get_batch_SL(p_Ho_branch, p_tran_date);
    
      SELECT m.glcode
        into v_ho_glcode
        FROM as_br_gl_mapping m
       where m.branch_code = p_Ho_branch;
    
      SELECT m.glcode
        into v_br_glcode
        FROM as_br_gl_mapping m
       where m.branch_code = p_branch;
    
      IF p_glcode = '171000000' THEN
        v_narration := 'AutoPost: Branch Office Expenditure To HO ';
      elsif p_glcode = '172000000' THEN
        v_narration := 'AutoPost: Zonal Office Expenditure To HO ';
      elsif p_glcode = '173000000' THEN
        v_narration := 'AutoPost: Regional Office Expenditure To HO ';
      end if;
      for idx in (SELECT l.glcode,
                         l.glname,
                         (-1) * b.cur_bal cur_bal,
                         b.fin_year
                    FROM as_glcodelist l
                    join as_glbalance b
                      on (b.glcode = l.glcode)
                   where b.branch = p_branch
                     and l.lvlcode1 = p_glcode
                     and l.tran_yn = 'Y'
                     and b.cur_bal <> 0) loop
      
        v_batch_sl := v_batch_sl + 1;
      
        v_batch_sum := v_batch_sum + idx.cur_bal;
      
        insert into as_transaction
          (entity_num,
           branch,
           tran_date,
           glcode,
           tran_sl,
           dr_amount,
           cr_amount,
           batch_no,
           naration,
           pf_number,
           chq_number,
           chq_date,
           chq_reference)
        values
          (1,
           p_branch,
           p_tran_date,
           idx.glcode,
           v_batch_sl,
           0,
           idx.cur_bal,
           v_br_batch,
           v_narration || ' for FY ' || idx.fin_year,
           '',
           '',
           '',
           '');
      
        insert into as_transaction
          (entity_num,
           branch,
           tran_date,
           glcode,
           tran_sl,
           dr_amount,
           cr_amount,
           batch_no,
           naration,
           pf_number,
           chq_number,
           chq_date,
           chq_reference)
        values
          (1,
           p_Ho_branch,
           p_tran_date,
           idx.glcode,
           v_batch_sl,
           idx.cur_bal,
           0,
           v_ho_batch,
           v_narration || ' for FY ' || idx.fin_year,
           '',
           '',
           '',
           p_branch || ':' ||
           (SELECT m.brn_name FROM prms_mbranch m where brn_code = p_branch));
       v_batch_sl := v_batch_sl + 1;
        insert into as_transaction
          (entity_num,
           branch,
           tran_date,
           glcode,
           tran_sl,
           dr_amount,
           cr_amount,
           batch_no,
           naration,
           pf_number,
           chq_number,
           chq_date,
           chq_reference)
        values
          (1,
           p_branch,
           p_tran_date,
           v_ho_glcode,
           v_batch_sl,
           idx.cur_bal,
           0,
           v_br_batch,
           v_narration || ' for FY ' || idx.fin_year,
           '',
           '',
           '',
           '');
      
        insert into as_transaction
          (entity_num,
           branch,
           tran_date,
           glcode,
           tran_sl,
           dr_amount,
           cr_amount,
           batch_no,
           naration,
           pf_number,
           chq_number,
           chq_date,
           chq_reference)
        values
          (1,
           p_Ho_branch,
           p_tran_date,
           v_br_glcode,
           v_batch_sl,
           0,
           idx.cur_bal,
           v_ho_batch,
           v_narration || ' for FY ' || idx.fin_year,
           '',
           '',
           '',
           '');
       
      end loop;
    
      if v_batch_sum <> 0 then
      
        insert into as_transaction_list
          (entity_num,
           orginated_branch,
           tran_date,
           batch_no,
           transaction_type,
           remarks,
           dr_amount,
           cr_amount,
           enty_by,
           enty_on)
        values
          (1,
           p_branch,
           p_tran_date,
           v_br_batch,
           'V',
           v_narration,
           v_batch_sum,
           v_batch_sum,
           p_user_id,
           trunc(sysdate));
      
        insert into as_transaction_list
          (entity_num,
           orginated_branch,
           tran_date,
           batch_no,
           transaction_type,
           remarks,
           dr_amount,
           cr_amount,
           enty_by,
           enty_on)
        values
          (1,
           p_Ho_branch,
           p_tran_date,
           v_ho_batch,
           'V',
           v_narration,
           v_batch_sum,
           v_batch_sum,
           '0001',
           trunc(sysdate));
      
        update as_batch_sl s
           set s.batch_sl = v_br_batch
         where s.branch_code = p_branch
           and s.tran_date = p_tran_date;
      
        update as_batch_sl s
           set s.batch_sl = v_ho_batch
         where s.branch_code = '9999'
           and s.tran_date = p_tran_date;
      
        p_batch := 'Branch Batch-' || v_br_batch || ' HO Batch -' ||
                   v_ho_batch;
      end if;
    
      dbms_output.put_line(v_br_batch || '-' || v_ho_batch);
      pkg_gas.sp_BatchAUthorize(p_branch,
                                p_tran_date,
                                v_br_batch,
                                '0001',
                                p_error);
      dbms_output.put_line(p_error);
      pkg_gas.sp_BatchAUthorize('9999',
                                p_tran_date,
                                v_ho_batch,
                                '0001',
                                p_error);
      dbms_output.put_line(p_error);
    
    else
      p_error := 'No balance Found';
    end if;
  
  EXCEPTION
    WHEN OTHERS THEN
      p_error := '';
  end sp_autopost_expenditure;

  procedure sp_autopost_income(p_branch    in varchar2,
                               p_glcode    in varchar2,
                               p_tran_date in date,
                               p_Ho_branch in varchar2,
                               p_user_id   in varchar2,
                               p_batch     out varchar2,
                               p_error     out varchar2) is
    v_ho_glcode varchar2(15);
    v_br_glcode varchar2(15);
    v_ho_batch  number := 0;
    v_br_batch  number := 0;
    v_batch_sum number := 0;
    v_batch_sl  number := 0;
    V_balance   number(18, 2);
    v_narration varchar2(200) := 'AutoPost: Branch Office Income To HO ';
    V_EXCEPTION EXCEPTION;
  begin
  
    SELECT b.cur_bal
      into V_balance
      FROM as_glbalance b
     where b.branch = p_branch
       and b.glcode = p_glcode;
    if V_balance <> 0 then
      v_br_batch := pkg_autopost.fn_get_batch_SL(p_branch, p_tran_date);
      v_ho_batch := pkg_autopost.fn_get_batch_SL(p_Ho_branch, p_tran_date);
    
      SELECT m.glcode
        into v_ho_glcode
        FROM as_br_gl_mapping m
       where m.branch_code = '9999';
    
      SELECT m.glcode
        into v_br_glcode
        FROM as_br_gl_mapping m
       where m.branch_code = p_branch;
    
      IF p_glcode = '160000000' THEN
        for idx in (SELECT l.glcode, l.glname, b.cur_bal, b.fin_year
                      FROM as_glcodelist l
                      join as_glbalance b
                        on (b.glcode = l.glcode)
                     where b.branch = p_branch
                       and l.mainhead = p_glcode
                       and l.tran_yn = 'Y'
                       and b.cur_bal <> 0) loop
          v_batch_sum := v_batch_sum + idx.cur_bal;
          v_batch_sl  := v_batch_sl + 1;
        
          insert into as_transaction
            (entity_num,
             branch,
             tran_date,
             glcode,
             tran_sl,
             dr_amount,
             cr_amount,
             batch_no,
             naration,
             pf_number,
             chq_number,
             chq_date,
             chq_reference)
          values
            (1,
             p_branch,
             p_tran_date,
             idx.glcode,
             v_batch_sl,
             idx.cur_bal,
             0,
             v_br_batch,
             v_narration || ' for FY ' || idx.fin_year,
             '',
             '',
             '',
             '');
        
          insert into as_transaction
            (entity_num,
             branch,
             tran_date,
             glcode,
             tran_sl,
             dr_amount,
             cr_amount,
             batch_no,
             naration,
             pf_number,
             chq_number,
             chq_date,
             chq_reference)
          values
            (1,
             '9999',
             p_tran_date,
             idx.glcode,
             v_batch_sl,
             0,
             idx.cur_bal,
             v_ho_batch,
             v_narration || ' for FY ' || idx.fin_year,
             '',
             '',
             '',
             p_branch || ':' ||
             (SELECT m.brn_name
                FROM prms_mbranch m
               where brn_code = p_branch));
        
          insert into as_transaction
            (entity_num,
             branch,
             tran_date,
             glcode,
             tran_sl,
             dr_amount,
             cr_amount,
             batch_no,
             naration,
             pf_number,
             chq_number,
             chq_date,
             chq_reference)
          values
            (1,
             p_branch,
             p_tran_date,
             v_ho_glcode,
             v_batch_sl,
             0,
             idx.cur_bal,
             v_br_batch,
             v_narration || ' for FY ' || idx.fin_year,
             '',
             '',
             '',
             '');
        
          insert into as_transaction
            (entity_num,
             branch,
             tran_date,
             glcode,
             tran_sl,
             dr_amount,
             cr_amount,
             batch_no,
             naration,
             pf_number,
             chq_number,
             chq_date,
             chq_reference)
          values
            (1,
             '9999',
             p_tran_date,
             v_br_glcode,
             v_batch_sl,
             idx.cur_bal,
             0,
             v_ho_batch,
             v_narration || ' for FY ' || idx.fin_year,
             '',
             '',
             '',
             '');
        
        end loop;
        if v_batch_sum <> 0 then
        
          insert into as_transaction_list
            (entity_num,
             orginated_branch,
             tran_date,
             batch_no,
             transaction_type,
             remarks,
             dr_amount,
             cr_amount,
             enty_by,
             enty_on)
          values
            (1,
             p_branch,
             p_tran_date,
             v_br_batch,
             'V',
             v_narration,
             v_batch_sum,
             v_batch_sum,
             p_user_id,
             trunc(sysdate));
        
          insert into as_transaction_list
            (entity_num,
             orginated_branch,
             tran_date,
             batch_no,
             transaction_type,
             remarks,
             dr_amount,
             cr_amount,
             enty_by,
             enty_on)
          values
            (1,
             '9999',
             p_tran_date,
             v_ho_batch,
             'V',
             v_narration,
             v_batch_sum,
             v_batch_sum,
             '0001',
             trunc(sysdate));
        
          update as_batch_sl s
             set s.batch_sl = v_br_batch
           where s.branch_code = p_branch
             and s.tran_date = p_tran_date;
        
          update as_batch_sl s
             set s.batch_sl = v_ho_batch
           where s.branch_code = '9999'
             and s.tran_date = p_tran_date;
        
          p_batch := 'Branch Batch-' || v_br_batch || ' HO Batch -' ||
                     v_ho_batch;
        
          dbms_output.put_line(v_br_batch || '-' || v_ho_batch);
          pkg_gas.sp_BatchAUthorize(p_branch,
                                    p_tran_date,
                                    v_br_batch,
                                    '0001',
                                    p_error);
          dbms_output.put_line(p_error);
          pkg_gas.sp_BatchAUthorize('9999',
                                    p_tran_date,
                                    v_ho_batch,
                                    '0001',
                                    p_error);
          dbms_output.put_line(p_error);
        
        end if;
      
      END IF;
    else
      p_error := 'No balance Found';
    end if;
  
  EXCEPTION
    WHEN OTHERS THEN
      p_error := '';
  end sp_autopost_income;

begin
  null;
end pkg_autopost;
/
