create or replace package pkg_hrm is
  procedure sp_order_Authorization(p_order_type in varchar2,
                                   p_order_date in date,
                                   p_order_sl   in number,
                                   p_user_id    in varchar2,
                                   p_message    out varchar2);
  type HBAdvanceInfo is record(
    SL                     hrm_hb_advance.sl%type,
    EMP_ID                 hrm_hb_advance.emp_id%type,
    CAT                    hrm_hb_advance.cat%type,
    AMOUNT                 hrm_hb_advance.amount%type,
    PURPOSE                hrm_hb_advance.purpose%type,
    MORT_INFO              hrm_hb_advance.mort_info%type,
    DEED_NO                hrm_hb_advance.deed_no%type,
    REG_DATE               hrm_hb_advance.reg_date%type,
    SUB_REG_OFFICE         hrm_hb_advance.sub_reg_office%type,
    GUARANTOR_NAME         hrm_hb_advance.guarantor_name%type,
    GUARANTOR_PF           hrm_hb_advance.guarantor_pf%type,
    GUARANTOR_DESG         hrm_hb_advance.guarantor_desg%type,
    GUARANTOR_POSTING      hrm_hb_advance.guarantor_posting%type,
    PROPERTY_ADD           hrm_hb_advance.property_add%type,
    NUM_OF_MORT_CHNG       hrm_hb_advance.num_of_mort_chng%type,
    INT_RATE               hrm_hb_advance.int_rate%type,
    REPAY_START_DATE       hrm_hb_advance.repay_start_date%type,
    LAST_DATE_ADV_GRNT     hrm_hb_advance.last_date_adv_grnt%type,
    INSTALLMENT_PERCENTAGE hrm_hb_advance.installment_percentage%type);

  type v_hbadvance_info is table of HBAdvanceInfo;
  type OtherAdvanceInfo is record(
    SL                   hrm_others_advance.sl%type,
    EMP_ID               hrm_others_advance.emp_id%type,
    ADVANCE_CAT          hrm_others_advance.advance_cat%type,
    AMOUNT               hrm_others_advance.amount%type,
    NO_OF_TIMES_AD_TAKEN hrm_others_advance.no_of_times_ad_taken%type,
    INT_RATE             hrm_others_advance.int_rate%type,
    REPAY_START_DATE     hrm_others_advance.repay_start_date%type,
    LAST_DATE_ADV_GRNT   hrm_others_advance.last_date_adv_grnt%type,
    GUARANTOR_NAME       hrm_others_advance.guarantor_name%type,
    GUARANTOR_PF         hrm_others_advance.guarantor_pf%type,
    GUARANTOR_DESG       hrm_others_advance.guarantor_desg%type,
    GUARANTOR_POSTING    hrm_others_advance.guarantor_posting%type,
    INSTALLMENT_AMT      hrm_others_advance.installment_amt%type);

  type v_otherAdvance_info is table of OtherAdvanceInfo;

  procedure sp_get_order_serial(p_order_date in date,
                                p_prder_sl   out varchar2);
  procedure sp_order_increment(p_emp_id         in varchar2,
                               P_order_date     in date,
                               p_order_sl       in number,
                               p_effective_date in varchar2,
                               p_new_basic      in number,
                               p_error          out varchar2);
  procedure sp_order_promotion(p_emp_id        in varchar2,
                               P_order_date    in date,
                               p_order_sl      in number,
                               p_grade         in number,
                               p_posted_branch in varchar2,
                               p_posted_desig  in varchar2,
                               p_posted_dept   in number,
                               p_error         out varchar2);
  procedure sp_order_transfer(p_emp_id        in varchar2,
                              P_order_date    in date,
                              p_order_sl      in number,
                              p_posted_branch in varchar2,
                              p_posted_dept   in number,
                              p_error         out varchar2);
  procedure sp_education_data(p_emp_id           in varchar2,
                              p_degree_code      in varchar2,
                              p_year             in varchar2,
                              p_rollno           in varchar2,
                              p_University_Board in varchar2,
                              p_institute        in varchar2,
                              p_Group_Discipline in varchar2,
                              p_result           in varchar2,
                              p_user_id          in varchar2,
                              p_error            out varchar2);
  procedure sp_Profession_data(p_emp_id        in varchar2,
                               p_degree_code   in varchar2,
                               p_passing_year  in number,
                               p_result        in varchar2,
                               p_organize_name in varchar2,
                               p_user_id       in varchar2,
                               p_error         out varchar2);
  procedure sp_Training_data(p_emp_id           in varchar2,
                             p_Training_subject in varchar2,
                             p_inst_code        in varchar2,
                             p_start_date       in date,
                             p_end_date         in date,
                             p_user_id          in varchar2,
                             p_error            out varchar2);
  procedure sp_Reward_data(p_emp_id             in varchar2,
                           p_reward_name        in varchar2,
                           p_reward_description in varchar2,
                           p_RewardBy           in varchar2,
                           p_RewardOn           in date,
                           p_user_id            in varchar2,
                           p_error              out varchar2);
  procedure sp_leave_data(p_emp_id            in varchar2,
                          p_leave_code        in varchar2,
                          p_leave_description in varchar2,
                          p_start_date        date,
                          p_enddate           date,
                          p_balance_type      in varchar2,
                          p_update_by         in varchar2,
                          p_error             out varchar2);
  procedure sp_SalaryIncrementHistory_data(p_emp_id    in varchar2,
                                           p_basic_amt in number,
                                           P_Date      in date,
                                           p_user_id   in varchar2,
                                           p_error     out varchar2);
  procedure sp_TransferHistory_data(p_emp_id    in varchar2,
                                    p_from_date in date,
                                    p_to_date   in date,
                                    p_branch    in varchar2,
                                    p_dept      in number,
                                    p_resp      in varchar2,
                                    p_user_id   in varchar2,
                                    p_error     out varchar2);
  procedure sp_SalaryPromotionHistory_data(p_emp_id      in varchar2,
                                           p_designation in number,
                                           P_Date        in date,
                                           p_user_id     in varchar2,
                                           p_error       out varchar2);
  procedure sp_new_employee_insertion(p_employee_id       in varchar2,
                                      p_employee_name     in varchar2,
                                      p_fathersName       in varchar2,
                                      p_MothersName       in varchar2,
                                      p_branch_code       in varchar2,
                                      p_designation       in number,
                                      p_joining_date      in varchar2,
                                      p_dept_code         in number,
                                      p_joining_grade     in number,
                                      p_joining_scale     in number,
                                      p_joining_quota     in number,
                                      p_gender_type       in varchar2,
                                      p_blood_grp         in varchar2,
                                      p_rhfactor          in varchar2,
                                      p_dob               in varchar2,
                                      p_contact_no        in varchar2,
                                      p_tin               in varchar2,
                                      p_email             in varchar2,
                                      p_seniority_code    in varchar2,
                                      p_address           in varchar2,
                                      p_permanent_add     in varchar2,
                                      p_entd_by           in varchar2,
                                      p_religion          in char,
                                      p_home_dist         in varchar2,
                                      p_nid_no            in varchar2,
                                      p_marital_status    in varchar2,
                                      p_passport_no       in varchar2,
                                      p_emergency_contact in varchar2,
                                      p_emergency_phone   in varchar2,
                                      p_nameBangla        in varchar2,
                                      p_fathersNameB      in varchar2,
                                      p_mothersNameB      in varchar2,
                                      p_msg               out varchar2);

  procedure sp_training_subject(p_subject_code in varchar2,
                                p_subject_eng  in varchar2,
                                p_subject_ban  in varchar2,
                                p_remarks      in varchar2,
                                p_error        out varchar2);
  procedure sp_training_institute(p_inst_code in varchar2,
                                  p_inst_eng  in varchar2,
                                  p_inst_ban  in varchar2,
                                  p_inst_loc  in varchar2,
                                  p_error     out varchar2);
  procedure sp_insert_update_hb_advance(p_emp_id                     in number,
                                        p_category                   in varchar2,
                                        p_serial_no                  in number,
                                        p_amount                     in number,
                                        p_purpose                    in varchar2,
                                        p_mortgage_info              in varchar2,
                                        p_deed_no                    in varchar2,
                                        p_date_of_reg                in date,
                                        p_sub_regi_office            in varchar2,
                                        p_guarantor_name             in varchar2,
                                        p_guarantor_pf               in number,
                                        p_guarantor_desg             in varchar2,
                                        p_posting                    in varchar2,
                                        p_address_of_property        in varchar2,
                                        p_no_of_mortgage_change      in number,
                                        p_rate_of_interest           in number,
                                        p_repayment_start_date       in date,
                                        p_last_date_of_advance_grant in date,
                                        p_installment_percentage     in number,
                                        p_error                      out varchar2,
                                        p_msg                        out varchar2);
  procedure sp_insert_update_other_advance(p_emp_id                     in number,
                                           p_advance_cat                in varchar2,
                                           p_serial_no                  in number,
                                           p_amount                     in number,
                                           p_no_of_times_ad_taken       in number,
                                           p_rate_of_interest           in number,
                                           p_repayment_start_date       in date,
                                           p_last_date_of_advance_grant in date,
                                           p_guarantor_name             in varchar2,
                                           p_guarantor_pf               in number,
                                           p_guarantor_desg             in varchar2,
                                           p_posting                    in varchar2,
                                           p_installment_amt            in number,
                                           p_error                      out varchar2,
                                           p_msg                        out varchar2);
  function fn_get_HBAdvanceInfo(p_emp_id    in number,
                                p_category  in varchar2,
                                p_serial_no in number)
    return v_hbadvance_info
    pipelined;
  function fn_get_OtherAdvanceInfo(p_emp_id    in number,
                                   p_category  in varchar2,
                                   p_serial_no in number)
    return v_otherAdvance_info
    pipelined;

  type DeductionInfo is record(
    EMP_ID          ELMS_DEDUCTION.emp_id%type,
    YEAR            ELMS_DEDUCTION.year%type,
    MONTH           ELMS_DEDUCTION.month%type,
    EFFECTIVE_DATE  varchar2(20),
    SL              ELMS_DEDUCTION.sl%type,
    DEDUCTION_TYPE  ELMS_DEDUCTION.deduction_type%type,
    DEDUCTION       ELMS_DEDUCTION.deduction%type,
    PF_AD_DEDUCTION ELMS_DEDUCTION.pf_ad_deduction%type);

  type v_Deduction_info is table of DeductionInfo;

  function fn_get_DeductionInfo(p_emp_id        in number,
                                p_year          in number,
                                p_month         in varchar2,
                                p_deductionType in varchar2,
                                p_serial_no     in number)
    return v_Deduction_info
    pipelined;

  procedure sp_insert_update_deduction(p_emp_id          in number,
                                       p_year            in number,
                                       p_month           in varchar2,
                                       p_effective_date  in date,
                                       p_serial_no       in number,
                                       p_deduction_type  in varchar2,
                                       p_deduction       in number,
                                       p_pf_ad_deduction in number,
                                       p_user_id         in varchar2,
                                       p_error           out varchar2,
                                       p_msg             out varchar2);

  procedure sp_order_Rejection(p_order_type in varchar2,
                               p_order_date in date,
                               p_order_sl   in number,
                               p_user_id    in varchar2,
                               p_message    out varchar2);

end pkg_hrm;
/
create or replace package body pkg_hrm is
  procedure sp_get_order_serial(p_order_date in date,
                                p_prder_sl   out varchar2)
  
   is
  begin
    select nvl(max(l.ordersl), 0) + 1
      into p_prder_sl
      from hr_order_list l
     where l.order_date = p_order_date;
  
  end sp_get_order_serial;

  procedure sp_order_Authorization(p_order_type in varchar2,
                                   p_order_date in date,
                                   p_order_sl   in number,
                                   p_user_id    in varchar2,
                                   p_message    out varchar2) is
  
    v_error   varchar2(100) := '';
    v_auth_on hr_order_list.auth_on%type;
    v_rej_on  hr_order_list.rej_on%type;
  begin
  
    select l.auth_on, l.rej_on
      into v_auth_on, v_rej_on
      from hr_order_list l
     where l.order_date = p_order_date
       and l.ordersl = p_order_sl;
  
    if v_rej_on is not null then
      p_message := '202';
    else
      if v_auth_on is not null then
        p_message := '204';
      else
        if p_order_type = 'IO' then
          for idx in (select *
                        from hr_increment_order i
                       where i.order_date = p_order_date
                         and i.ordersl = p_order_sl) loop
            pkg_prms.sp_employee_updation(idx.empid,
                                          'NA',
                                          idx.post_basic,
                                          'NA',
                                          idx.effective_date,
                                          v_error);
            insert into hr_salaryincrementhistory
              (emp_id, effect_date, basic_amount, update_by, update_on)
            values
              (idx.empid,
               idx.effective_date,
               idx.post_basic,
               p_user_id,
               sysdate);
          end loop;
          update hr_order_list l
             set l.auth_by = p_user_id, l.auth_on = sysdate
           where l.order_date = p_order_date
             and l.ordersl = p_order_sl;
          p_message := '200';
        elsif p_order_type = 'TO' then
          for idx in (select o.empid,
                             o.order_date,
                             o.ordersl,
                             o.pre_dept_code,
                             o.attach_dept_code,
                             k.effective_date,
                             o.pre_branch_code,
                             o.post_branch_code
                        from hr_order_list k
                        join hr_transfer_order o
                          on (k.order_date = o.order_date and
                             k.ordersl = o.ordersl)
                       where k.order_date = p_order_date
                         and k.ordersl = p_order_sl) loop
          
            insert into HR_TRANSFERHISTORY
              (emp_id,
               from_date,
               to_date,
               branch_code,
               attach_dept,
               update_by,
               update_on)
            values
              (idx.empid,
               idx.order_date,
               '',
               idx.post_branch_code,
               idx.attach_dept_code,
               p_user_id,
               sysdate);
          
          end loop;
          update hr_order_list l
             set l.auth_by = p_user_id, l.auth_on = sysdate
           where l.order_date = p_order_date
             and l.ordersl = p_order_sl;
          p_message := '200';
          
        elsif p_order_type = 'PO' then   
          
          null;
          
        end if;
      end if;
    end if;
  exception
    when others then
      -- dbms_output.put_line(sqlerrm);
      p_message := '201' || sqlerrm;
  end sp_order_Authorization;

  procedure sp_order_Rejection(p_order_type in varchar2,
                               p_order_date in date,
                               p_order_sl   in number,
                               p_user_id    in varchar2,
                               p_message    out varchar2) is
  
    v_error   varchar2(100) := '';
    v_auth_on hr_order_list.auth_on%type;
    v_rej_on  hr_order_list.rej_on%type;
  begin
  
    select l.auth_on, l.rej_on
      into v_auth_on, v_rej_on
      from hr_order_list l
     where l.order_date = p_order_date
       and l.ordersl = p_order_sl;
  
    if v_rej_on is not null then
      p_message := '202';
    else
      if v_auth_on is not null then
        p_message := '204';
      else
        update hr_order_list l
           set l.rej_by = p_user_id, l.rej_on = sysdate
         where l.order_date = p_order_date
           and l.ordersl = p_order_sl;
        p_message := '200';
      end if;
    end if;
  exception
    when others then
      p_message := '201';
  end sp_order_Rejection;

  procedure sp_education_data(p_emp_id           in varchar2,
                              p_degree_code      in varchar2,
                              p_year             in varchar2,
                              p_rollno           in varchar2,
                              p_University_Board in varchar2,
                              p_institute        in varchar2,
                              p_Group_Discipline in varchar2,
                              p_result           in varchar2,
                              p_user_id          in varchar2,
                              p_error            out varchar2) is
    v_exist number := 0;
  begin
    select count(*)
      into v_exist
      from hr_education_data e
     where e.emp_id = p_emp_id
       and e.degree_code = p_degree_code;
  
    if v_exist <> 0 then
      delete from hr_education_data e
       where e.emp_id = p_emp_id
         and e.degree_code = p_degree_code;
    end if;
    insert into hr_education_data
      (emp_id,
       degree_code,
       passingyear,
       rollno,
       university_board,
       institute,
       group_discipline,
       result,
       update_by,
       update_on)
    values
      (p_emp_id,
       p_degree_code,
       p_year,
       p_rollno,
       p_university_board,
       p_institute,
       p_group_discipline,
       p_result,
       p_user_id,
       sysdate);
  Exception
    When others then
      p_error := sqlerrm;
  end sp_education_data;
  procedure sp_TransferHistory_data(p_emp_id    in varchar2,
                                    p_from_date in date,
                                    p_to_date   in date,
                                    p_branch    in varchar2,
                                    p_dept      in number,
                                    p_resp      in varchar2,
                                    p_user_id   in varchar2,
                                    p_error     out varchar2) is
    v_exist   number := 0;
    v_to_date date;
  begin
    if p_to_date is null then
      v_to_date := '01-JAN-2023';
    else
      v_to_date := p_to_date;
    end if;
  
    select count(*)
      into v_exist
      from hr_TransferHistory e
     where e.emp_id = p_emp_id
       and e.from_date = p_from_date
       and e.to_date = v_to_date;
  
    if v_exist <> 0 then
      delete from hr_TransferHistory e
       where e.emp_id = p_emp_id
         and e.from_date = p_from_date
         and e.to_date = v_to_date;
    end if;
    insert into hr_TransferHistory
      (emp_id,
       from_date,
       to_date,
       branch_code,
       attach_dept,
       responsibility,
       update_by,
       update_on)
    values
      (p_emp_id,
       p_from_date,
       v_to_date,
       p_branch,
       p_dept,
       p_resp,
       p_user_id,
       sysdate);
  Exception
    When others then
      p_error := sqlerrm;
  end sp_TransferHistory_data;

  procedure sp_SalaryIncrementHistory_data(p_emp_id    in varchar2,
                                           p_basic_amt in number,
                                           P_Date      in date,
                                           p_user_id   in varchar2,
                                           p_error     out varchar2) is
    v_exist number := 0;
  begin
    select count(*)
      into v_exist
      from hr_salaryIncrementHistory e
     where e.emp_id = p_emp_id
       and e.effect_date = P_Date;
  
    if v_exist <> 0 then
      delete from hr_salaryIncrementHistory e
       where e.emp_id = p_emp_id
         and e.effect_date = P_Date;
    end if;
    insert into hr_salaryIncrementHistory
      (emp_id, effect_date, basic_amount, update_by, update_on)
    values
      (p_emp_id, P_Date, p_basic_amt, p_user_id, sysdate);
  Exception
    When others then
      p_error := sqlerrm;
  end sp_SalaryIncrementHistory_data;

  procedure sp_SalaryPromotionHistory_data(p_emp_id      in varchar2,
                                           p_designation in number,
                                           P_Date        in date,
                                           p_user_id     in varchar2,
                                           p_error       out varchar2) is
    v_exist number := 0;
  begin
    select count(*)
      into v_exist
      from HR_PromotionHISTORY e
     where e.emp_id = p_emp_id
       and e.designation_code = p_designation;
  
    if v_exist <> 0 then
      delete from HR_PromotionHISTORY e
       where e.emp_id = p_emp_id
         and e.designation_code = p_designation;
    end if;
    insert into HR_PromotionHISTORY
      (emp_id, effect_date, designation_code, update_by, update_on)
    values
      (p_emp_id, P_Date, p_designation, p_user_id, sysdate);
  Exception
    When others then
      p_error := sqlerrm;
  end sp_SalaryPromotionHistory_data;

  procedure sp_Profession_data(p_emp_id        in varchar2,
                               p_degree_code   in varchar2,
                               p_passing_year  in number,
                               p_result        in varchar2,
                               p_organize_name in varchar2,
                               p_user_id       in varchar2,
                               p_error         out varchar2) is
    v_exist number := 0;
  begin
    select count(*)
      into v_exist
      from hr_ProfessionDegree e
     where e.emp_id = p_emp_id
       and e.degree_code = p_degree_code;
  
    if v_exist <> 0 then
      delete from hr_ProfessionDegree e
       where e.emp_id = p_emp_id
         and e.degree_code = p_degree_code;
    end if;
    insert into hr_professiondegree
      (emp_id,
       degree_code,
       passing_year,
       result,
       organize_name,
       update_by,
       update_on)
    values
      (p_emp_id,
       p_degree_code,
       p_passing_year,
       p_result,
       p_organize_name,
       p_user_id,
       sysdate);
  Exception
    When others then
      p_error := sqlerrm;
  end sp_Profession_data;

  procedure sp_Training_data(p_emp_id           in varchar2,
                             p_Training_subject in varchar2,
                             p_inst_code        in varchar2,
                             p_start_date       in date,
                             p_end_date         in date,
                             p_user_id          in varchar2,
                             p_error            out varchar2) is
    v_exist number := 0;
  begin
    select count(*)
      into v_exist
      from hr_TraningData e
     where e.emp_id = p_emp_id
       and e.inst_code = p_inst_code
       and e.start_date = p_start_date
       and e.end_date = p_end_date;
  
    if v_exist <> 0 then
      delete from hr_TraningData e
       where e.emp_id = p_emp_id
         and e.inst_code = p_inst_code
         and e.start_date = p_start_date
         and e.end_date = p_end_date;
    end if;
    insert into hr_TraningData
      (emp_id,
       subject_code,
       inst_code,
       start_date,
       end_date,
       cat_code,
       update_by,
       update_on)
    values
      (p_emp_id,
       p_Training_subject,
       p_inst_code,
       p_start_date,
       p_end_date,
       '',
       p_user_id,
       sysdate);
  Exception
    When others then
      p_error := sqlerrm;
  end sp_Training_data;

  procedure sp_Reward_data(p_emp_id             in varchar2,
                           p_reward_name        in varchar2,
                           p_reward_description in varchar2,
                           p_RewardBy           in varchar2,
                           p_RewardOn           in date,
                           p_user_id            in varchar2,
                           p_error              out varchar2) is
    v_exist number := 0;
  begin
    select count(*)
      into v_exist
      from hr_rewardData e
     where e.emp_id = p_emp_id
       and e.rewardby = p_RewardBy
       and e.rewardon = p_RewardOn;
    if v_exist <> 0 then
      delete from hr_rewardData e
       where e.emp_id = p_emp_id
         and e.rewardby = p_RewardBy
         and e.rewardon = p_RewardOn;
    end if;
  
    insert into hr_rewardData
      (emp_id,
       reward_name,
       reward_description,
       rewardby,
       rewardon,
       update_by,
       update_on)
    values
      (p_emp_id,
       p_reward_name,
       p_reward_description,
       p_RewardBy,
       p_RewardOn,
       p_user_id,
       sysdate);
  Exception
    When others then
      p_error := sqlerrm;
  end sp_Reward_data;

  procedure sp_leave_data(p_emp_id            in varchar2,
                          p_leave_code        in varchar2,
                          p_leave_description in varchar2,
                          p_start_date        date,
                          p_enddate           date,
                          p_balance_type      in varchar2,
                          p_update_by         in varchar2,
                          p_error             out varchar2) is
    v_exist number := 0;
  begin
    select count(*)
      into v_exist
      from hr_leave_data e
     where e.emp_id = p_emp_id
       and e.leave_code = p_leave_code
       and e.start_date = p_start_date
       and e.enddate = p_enddate;
    if v_exist <> 0 then
      delete from hr_leave_data e
       where e.emp_id = p_emp_id
         and e.leave_code = p_leave_code
         and e.start_date = p_start_date
         and e.enddate = p_enddate;
    end if;
  
    insert into hr_leave_data
      (emp_id,
       leave_code,
       leave_description,
       start_date,
       enddate,
       balance_type,
       update_by,
       update_on)
    values
      (p_emp_id,
       p_leave_code,
       p_leave_description,
       p_start_date,
       p_enddate,
       p_balance_type,
       p_update_by,
       sysdate);
  Exception
    When others then
      p_error := sqlerrm;
  end sp_leave_data;

  procedure sp_new_employee_insertion(p_employee_id       in varchar2,
                                      p_employee_name     in varchar2,
                                      p_fathersName       in varchar2,
                                      p_MothersName       in varchar2,
                                      p_branch_code       in varchar2,
                                      p_designation       in number,
                                      p_joining_date      in varchar2,
                                      p_dept_code         in number,
                                      p_joining_grade     in number,
                                      p_joining_scale     in number,
                                      p_joining_quota     in number,
                                      p_gender_type       in varchar2,
                                      p_blood_grp         in varchar2,
                                      p_rhfactor          in varchar2,
                                      p_dob               in varchar2,
                                      p_contact_no        in varchar2,
                                      p_tin               in varchar2,
                                      p_email             in varchar2,
                                      p_seniority_code    in varchar2,
                                      p_address           in varchar2,
                                      p_permanent_add     in varchar2,
                                      p_entd_by           in varchar2,
                                      p_religion          in char,
                                      p_home_dist         in varchar2,
                                      p_nid_no            in varchar2,
                                      p_marital_status    in varchar2,
                                      p_passport_no       in varchar2,
                                      p_emergency_contact in varchar2,
                                      p_emergency_phone   in varchar2,
                                      p_nameBangla        in varchar2,
                                      p_fathersNameB      in varchar2,
                                      p_mothersNameB      in varchar2,
                                      p_msg               out varchar2) is
  
    v_exist number(2) := 0;
  begin
    select nvl(count(e.emp_id), 0)
      into v_exist
      from prms_employee e
     where e.emp_id = p_employee_id;
    if v_exist <> 0 then
      update prms_employee
         set emp_name          = p_employee_name,
             joining_desig     = p_designation,
             joining_date      = p_joining_date,
             gender            = p_gender_type,
             blood_grp         = p_blood_grp,
             rhfactor          = p_rhfactor,
             tin_no            = p_tin,
             email             = p_email,
             contact_no        = p_contact_no,
             dob               = p_dob,
             address           = p_address,
             mod_by            = p_entd_by,
             mod_on            = trunc(sysdate),
             religion          = p_religion,
             home_district     = p_home_dist,
             nid               = p_nid_no,
             fathers_name      = p_fathersName,
             mothers_name      = p_MothersName,
             joining_office    = p_branch_code,
             joining_grade     = p_joining_grade,
             joining_scal      = p_joining_scale,
             joining_quota     = p_joining_quota,
             marital_status    = p_marital_status,
             passport_number   = p_passport_no,
             permanent_address = p_permanent_add,
             emergency_contact = p_emergency_contact,
             emergency_phone   = p_emergency_phone,
             joining_dept      = p_dept_code,
             seniority_code    = p_seniority_code,
             NAMEBANGLA        = p_nameBangla,
             FATHERSNAMEBANGLA = p_fathersNameB,
             MOTHERSNAMEBANGLA = p_mothersNameB
      
       where emp_id = p_employee_id;
    
    else
      insert into prms_employee
        (emp_id,
         emp_name,
         joining_desig,
         joining_date,
         gender,
         blood_grp,
         rhfactor,
         tin_no,
         email,
         contact_no,
         dob,
         address,
         entd_by,
         entd_on,
         religion,
         home_district,
         nid,
         fathers_name,
         mothers_name,
         joining_office,
         joining_grade,
         joining_scal,
         joining_quota,
         marital_status,
         passport_number,
         permanent_address,
         emergency_contact,
         emergency_phone,
         joining_dept,
         seniority_code,
         NAMEBANGLA,
         FATHERSNAMEBANGLA,
         MOTHERSNAMEBANGLA)
      values
        (p_employee_id,
         p_employee_name,
         p_designation,
         p_joining_date,
         p_gender_type,
         p_blood_grp,
         p_rhfactor,
         p_tin,
         p_email,
         p_contact_no,
         p_dob,
         p_address,
         p_entd_by,
         trunc(sysdate),
         p_religion,
         p_home_dist,
         p_nid_no,
         p_fathersName,
         p_MothersName,
         p_branch_code,
         p_joining_grade,
         p_joining_scale,
         p_joining_quota,
         p_marital_status,
         p_passport_no,
         p_permanent_add,
         p_emergency_contact,
         p_emergency_phone,
         p_dept_code,
         p_seniority_code,
         p_nameBangla,
         p_fathersNameB,
         p_mothersNameB);
    
      insert into prms_emp_sal
        (emp_id,
         emp_brn_code,
         desig_code,
         desig_seniority_code,
         status_code,
         pf_deduction_pct,
         medical_allowance,
         sq_residence,
         pf_lien,
         payment_bank,
         acc_no_active,
         bank_acc,
         dearness_pct,
         pen_pct,
         arrear_basic,
         new_basic,
         bonus_yn,
         hbfc_own,
         entd_by,
         entd_on,
         emp_dept_code,
         scale,
         grade)
      values
        (p_employee_id,
         p_branch_code,
         p_designation,
         p_seniority_code,
         'TEM',
         0,
         1500,
         'N',
         'N',
         'Y',
         '?',
         'NF',
         0,
         55,
         0,
         0,
         'Y',
         'Y',
         p_entd_by,
         trunc(Sysdate),
         p_dept_code,
         p_joining_grade,
         p_joining_scale);
    
      insert into prms_emp_sal_hist
        (emp_id,
         effective_date,
         eft_serial,
         emp_brn_code,
         desig_code,
         desig_seniority_code,
         status_code,
         pf_deduction_pct,
         medical_allowance,
         sq_residence,
         pf_lien,
         payment_bank,
         acc_no_active,
         bank_acc,
         dearness_pct,
         pen_pct,
         arrear_basic,
         new_basic,
         bonus_yn,
         hbfc_own,
         entd_by,
         entd_on,
         emp_dept_code,
         scale,
         grade)
      values
        (p_employee_id,
         p_joining_date,
         1,
         p_branch_code,
         p_designation,
         p_seniority_code,
         'TEM',
         0,
         1500,
         'N',
         'Y',
         'Y',
         'Y',
         'NF',
         0,
         55,
         0,
         0,
         'Y',
         'Y',
         p_entd_by,
         trunc(Sysdate),
         p_dept_code,
         p_joining_grade,
         p_joining_scale);
      insert into prms_allowance (emp_id) values (p_employee_id);
      insert into prms_deduc
        (emp_id, welfare, gen_insurance, revenue)
      values
        (p_employee_id, 150, 40, 10);
    
    end if;
  
  exception
    when others then
      p_msg := 'Error in ' || sqlerrm;
  end sp_new_employee_insertion;
  procedure sp_order_increment(p_emp_id         in varchar2,
                               P_order_date     in date,
                               p_order_sl       in number,
                               p_effective_date in varchar2,
                               p_new_basic      in number,
                               p_error          out varchar2) is
    v_curr_basic  number := 0;
    v_branch_code varchar2(10);
  begin
    select s.emp_brn_code, s.new_basic
      into v_branch_code, v_curr_basic
      from prms_emp_sal s
     where s.emp_id = p_emp_id;
  
    insert into HR_INCREMENT_ORDER
      (order_date,
       ordersl,
       empid,
       pre_basic,
       post_basic,
       effective_date,
       attached_branch)
    values
      (P_order_date,
       p_order_sl,
       p_emp_id,
       v_curr_basic,
       p_new_basic,
       p_effective_date,
       v_branch_code);
  
  exception
    when others then
      p_error := 'Error in sp_order_increment' || sqlerrm;
  end sp_order_increment;

  procedure sp_order_promotion(p_emp_id        in varchar2,
                               P_order_date    in date,
                               p_order_sl      in number,
                               p_grade         in number,
                               p_posted_branch in varchar2,
                               p_posted_desig  in varchar2,
                               p_posted_dept   in number,
                               p_error         out varchar2) is
    v_prev_branch     varchar2(10) := '';
    v_prev_desig_code number;
    v_dept_code       number;
  begin
  
    select s.emp_brn_code, s.desig_code, s.emp_dept_code
      into v_prev_branch, v_prev_desig_code, v_dept_code
      from prms_emp_sal s
     where s.emp_id = p_emp_id;
  
    insert into hr_promotion_order
      (ORDER_DATE,
       ORDERSL,
       EMPID,
       PRE_BRANCH_CODE,
       POST_BRANCH_CODE,
       PRE_DESIGNATION,
       POST_DESIGNATION,
       PRE_DEPT_CODE,
       POST_DEPT_CODE,
       Post_grad)
    values
      (P_order_date,
       p_order_sl,
       p_emp_id,
       v_prev_branch,
       p_posted_branch,
       v_prev_desig_code,
       p_posted_desig,
       v_dept_code,
       p_posted_dept,
       p_grade);
  
  exception
    when others then
      p_error := 'Error in sp_order_promotion' || sqlerrm;
  end sp_order_promotion;

  procedure sp_order_transfer(p_emp_id        in varchar2,
                              P_order_date    in date,
                              p_order_sl      in number,
                              p_posted_branch in varchar2,
                              p_posted_dept   in number,
                              p_error         out varchar2) is
  
    v_prev_branch varchar2(10) := '';
    v_dept_code   number;
  begin
    select s.emp_brn_code, s.emp_dept_code
      into v_prev_branch, v_dept_code
      from prms_emp_sal s
     where s.emp_id = p_emp_id;
    insert into HR_TRANSFER_ORDER
      (order_date,
       ordersl,
       empid,
       pre_branch_code,
       post_branch_code,
       pre_dept_code,
       attach_dept_code)
    values
      (P_order_date,
       p_order_sl,
       p_emp_id,
       v_prev_branch,
       p_posted_branch,
       v_dept_code,
       p_posted_dept);
  
  exception
    when others then
      p_error := 'Error in sp_order_transfer' || sqlerrm;
  end sp_order_transfer;

  procedure sp_training_subject(p_subject_code in varchar2,
                                p_subject_eng  in varchar2,
                                p_subject_ban  in varchar2,
                                p_remarks      in varchar2,
                                p_error        out varchar2) is
    v_exist number := 0;
  begin
    select count(*)
      into v_exist
      from hr_traning_subject k
     where k.subject_code = p_subject_code;
    if v_exist <> 0 then
      update hr_traning_subject
         set subject_desc     = p_subject_eng,
             subject_desc_ban = p_subject_ban,
             rematks          = p_remarks
       where subject_code = p_subject_code;
    else
      insert into hr_traning_subject
        (subject_code, subject_desc, subject_desc_ban, rematks)
      values
        (p_subject_code, p_subject_eng, p_subject_ban, p_remarks);
    end if;
  exception
    when others then
      p_error := 'Error in sp_training_subject ' || sqlerrm;
  end sp_training_subject;

  procedure sp_training_institute(p_inst_code in varchar2,
                                  p_inst_eng  in varchar2,
                                  p_inst_ban  in varchar2,
                                  p_inst_loc  in varchar2,
                                  p_error     out varchar2) is
    v_exist number := 0;
  begin
  
    select count(*)
      into v_exist
      from hr_institute k
     where k.inst_code = p_inst_code;
    if v_exist <> 0 then
      update hr_institute k
         set k.inst_name     = p_inst_eng,
             k.inst_name_ban = p_inst_ban,
             k.location      = p_inst_loc
       where k.inst_code = p_inst_code;
    else
      insert into hr_institute
        (inst_code, inst_name, location, inst_name_ban)
      values
        (p_inst_code, p_inst_eng, p_inst_loc, p_inst_ban);
    end if;
  
  exception
    when others then
      p_error := 'Error in sp_training_institute ' || sqlerrm;
  end sp_training_institute;
  procedure sp_insert_update_other_advance(p_emp_id                     in number,
                                           p_advance_cat                in varchar2,
                                           p_serial_no                  in number,
                                           p_amount                     in number,
                                           p_no_of_times_ad_taken       in number,
                                           p_rate_of_interest           in number,
                                           p_repayment_start_date       in date,
                                           p_last_date_of_advance_grant in date,
                                           p_guarantor_name             in varchar2,
                                           p_guarantor_pf               in number,
                                           p_guarantor_desg             in varchar2,
                                           p_posting                    in varchar2,
                                           p_installment_amt            in number,
                                           p_error                      out varchar2,
                                           p_msg                        out varchar2) is
  
    v_data_exist number := 0;
    new_sl       number := 0;
  begin
    SELECT count(a.SL)
      into v_data_exist
      FROM hrm_others_advance a
     where a.emp_id = p_emp_id
       AND a.advance_cat = p_advance_cat
       AND a.sl = p_serial_no;
  
    select NVL(max(SL), 0) + 1
      into new_sl
      from hrm_others_advance a
     where a.emp_id = p_emp_id
       AND a.advance_cat = p_advance_cat;
  
    if v_data_exist = 0 then
      insert into hrm_others_advance
        (SL,
         EMP_ID,
         ADVANCE_CAT,
         AMOUNT,
         NO_OF_TIMES_AD_TAKEN,
         INT_RATE,
         REPAY_START_DATE,
         LAST_DATE_ADV_GRNT,
         GUARANTOR_NAME,
         GUARANTOR_PF,
         GUARANTOR_DESG,
         GUARANTOR_POSTING,
         INSTALLMENT_AMT)
      values
        (new_sl,
         p_emp_id,
         p_advance_cat,
         p_amount,
         p_no_of_times_ad_taken,
         p_rate_of_interest,
         p_repayment_start_date,
         p_last_date_of_advance_grant,
         p_guarantor_name,
         p_guarantor_pf,
         p_guarantor_desg,
         p_posting,
         p_installment_amt);
      p_msg := 'Values inserted successfully and serial generated!';
    else
      update hrm_others_advance a
         set a.ADVANCE_CAT          = p_advance_cat,
             a.AMOUNT               = p_amount,
             a.NO_OF_TIMES_AD_TAKEN = p_no_of_times_ad_taken,
             a.INT_RATE             = p_rate_of_interest,
             a.REPAY_START_DATE     = p_repayment_start_date,
             a.LAST_DATE_ADV_GRNT   = p_last_date_of_advance_grant,
             a.GUARANTOR_NAME       = p_guarantor_name,
             a.GUARANTOR_PF         = p_guarantor_pf,
             a.GUARANTOR_DESG       = p_guarantor_desg,
             a.GUARANTOR_POSTING    = p_posting,
             a.INSTALLMENT_AMT      = p_installment_amt
       where a.emp_id = p_emp_id
         AND a.advance_cat = p_advance_cat
         AND a.sl = p_serial_no;
    
      p_msg := 'Values updated successfully';
    end if;
  exception
    when others then
      p_error := 'Error in sp_insert_update_other_advance' || sqlerrm;
    
  end sp_insert_update_other_advance;

  procedure sp_insert_update_hb_advance(p_emp_id                     in number,
                                        p_category                   in varchar2,
                                        p_serial_no                  in number,
                                        p_amount                     in number,
                                        p_purpose                    in varchar2,
                                        p_mortgage_info              in varchar2,
                                        p_deed_no                    in varchar2,
                                        p_date_of_reg                in date,
                                        p_sub_regi_office            in varchar2,
                                        p_guarantor_name             in varchar2,
                                        p_guarantor_pf               in number,
                                        p_guarantor_desg             in varchar2,
                                        p_posting                    in varchar2,
                                        p_address_of_property        in varchar2,
                                        p_no_of_mortgage_change      in number,
                                        p_rate_of_interest           in number,
                                        p_repayment_start_date       in date,
                                        p_last_date_of_advance_grant in date,
                                        p_installment_percentage     in number,
                                        p_error                      out varchar2,
                                        p_msg                        out varchar2) is
  
    v_data_exist number := 0;
    new_sl       number := 0;
  begin
    SELECT count(a.SL)
      into v_data_exist
      FROM hrm_hb_advance a
     where a.emp_id = p_emp_id
       AND a.cat = p_category
       AND a.sl = p_serial_no;
  
    select NVL(max(SL), 0) + 1
      into new_sl
      from hrm_hb_advance a
     where a.emp_id = p_emp_id
       AND a.cat = p_category;
  
    if v_data_exist = 0 then
      insert into hrm_hb_advance
        (SL,
         EMP_ID,
         CAT,
         AMOUNT,
         PURPOSE,
         MORT_INFO,
         DEED_NO,
         REG_DATE,
         SUB_REG_OFFICE,
         GUARANTOR_NAME,
         GUARANTOR_PF,
         GUARANTOR_DESG,
         GUARANTOR_POSTING,
         PROPERTY_ADD,
         NUM_OF_MORT_CHNG,
         INT_RATE,
         REPAY_START_DATE,
         LAST_DATE_ADV_GRNT,
         INSTALLMENT_PERCENTAGE)
      values
        (new_sl,
         p_emp_id,
         p_category,
         p_amount,
         p_purpose,
         p_mortgage_info,
         p_deed_no,
         p_date_of_reg,
         p_sub_regi_office,
         p_guarantor_name,
         p_guarantor_pf,
         p_guarantor_desg,
         p_posting,
         p_address_of_property,
         p_no_of_mortgage_change,
         p_rate_of_interest,
         p_repayment_start_date,
         p_last_date_of_advance_grant,
         p_installment_percentage);
      p_msg := 'Values inserted successfully and serial generated!';
    else
      update hrm_hb_advance a
         set a.CAT                    = p_category,
             a.AMOUNT                 = p_amount,
             a.PURPOSE                = p_purpose,
             a.MORT_INFO              = p_mortgage_info,
             a.DEED_NO                = p_deed_no,
             a.REG_DATE               = p_date_of_reg,
             a.SUB_REG_OFFICE         = p_sub_regi_office,
             a.GUARANTOR_NAME         = p_guarantor_name,
             a.GUARANTOR_PF           = p_guarantor_pf,
             a.GUARANTOR_DESG         = p_guarantor_desg,
             a.GUARANTOR_POSTING      = p_posting,
             a.PROPERTY_ADD           = p_address_of_property,
             a.NUM_OF_MORT_CHNG       = p_no_of_mortgage_change,
             a.INT_RATE               = p_rate_of_interest,
             a.REPAY_START_DATE       = p_repayment_start_date,
             a.LAST_DATE_ADV_GRNT     = p_last_date_of_advance_grant,
             a.INSTALLMENT_PERCENTAGE = p_installment_percentage
       where a.emp_id = p_emp_id
         AND a.cat = p_category
         AND a.sl = p_serial_no;
    
      p_msg := 'Values updated successfully';
    end if;
  exception
    when others then
      p_error := 'Error in sp_insert_update_hb_advance' || sqlerrm;
    
  end sp_insert_update_hb_advance;
  function fn_get_OtherAdvanceInfo(p_emp_id    in number,
                                   p_category  in varchar2,
                                   p_serial_no in number)
    return v_otherAdvance_info
    pipelined is
    v_data_exist        number := 0;
    w_otherAdvance_info OtherAdvanceInfo;
  
  begin
    SELECT count(h.SL)
      into v_data_exist
      FROM hrm_others_advance h
     where h.emp_id = p_emp_id
       and h.advance_cat = p_category
       and h.sl = p_serial_no;
  
    if v_data_exist != 0 then
    
      select *
        into w_otherAdvance_info.SL,
             w_otherAdvance_info.EMP_ID,
             w_otherAdvance_info.ADVANCE_CAT,
             w_otherAdvance_info.AMOUNT,
             w_otherAdvance_info.NO_OF_TIMES_AD_TAKEN,
             w_otherAdvance_info.INT_RATE,
             w_otherAdvance_info.REPAY_START_DATE,
             w_otherAdvance_info.LAST_DATE_ADV_GRNT,
             w_otherAdvance_info.GUARANTOR_NAME,
             w_otherAdvance_info.GUARANTOR_PF,
             w_otherAdvance_info.GUARANTOR_DESG,
             w_otherAdvance_info.GUARANTOR_POSTING,
             w_otherAdvance_info.INSTALLMENT_AMT
        from hrm_others_advance h
       where h.emp_id = p_emp_id
         and h.advance_cat = p_category
         and h.sl = p_serial_no;
    
      pipe row(w_otherAdvance_info);
    end if;
  
  end fn_get_OtherAdvanceInfo;

  function fn_get_HBAdvanceInfo(p_emp_id    in number,
                                p_category  in varchar2,
                                p_serial_no in number)
    return v_hbadvance_info
    pipelined is
    v_data_exist     number := 0;
    w_hbadvance_info HBAdvanceInfo;
  
  begin
    SELECT count(h.SL)
      into v_data_exist
      FROM hrm_hb_advance h
     where h.emp_id = p_emp_id
       and h.cat = p_category
       and h.sl = p_serial_no;
  
    if v_data_exist != 0 then
    
      select *
        into w_hbadvance_info.SL,
             w_hbadvance_info.EMP_ID,
             w_hbadvance_info.CAT,
             w_hbadvance_info.AMOUNT,
             w_hbadvance_info.PURPOSE,
             w_hbadvance_info.MORT_INFO,
             w_hbadvance_info.DEED_NO,
             w_hbadvance_info.REG_DATE,
             w_hbadvance_info.SUB_REG_OFFICE,
             w_hbadvance_info.GUARANTOR_NAME,
             w_hbadvance_info.GUARANTOR_PF,
             w_hbadvance_info.GUARANTOR_DESG,
             w_hbadvance_info.GUARANTOR_POSTING,
             w_hbadvance_info.PROPERTY_ADD,
             w_hbadvance_info.NUM_OF_MORT_CHNG,
             w_hbadvance_info.INT_RATE,
             w_hbadvance_info.REPAY_START_DATE,
             w_hbadvance_info.LAST_DATE_ADV_GRNT,
             w_hbadvance_info.INSTALLMENT_PERCENTAGE
        from hrm_hb_advance h
       where h.emp_id = p_emp_id
         and h.cat = p_category
         and h.sl = p_serial_no;
    
      pipe row(w_hbadvance_info);
    end if;
  
  end fn_get_HBAdvanceInfo;

  function fn_get_DeductionInfo(p_emp_id        in number,
                                p_year          in number,
                                p_month         in varchar2,
                                p_deductionType in varchar2,
                                p_serial_no     in number)
    return v_Deduction_info
    pipelined is
    v_data_exist     number := 0;
    w_Deduction_info DeductionInfo;
  
  begin
    SELECT count(h.sl)
      into v_data_exist
      FROM ELMS_DEDUCTION h
     where h.emp_id = p_emp_id
       and h.year = p_year
       and h.month = p_month
       and h.deduction_type = p_deductionType
       and h.sl = p_serial_no;
  
    if v_data_exist != 0 then
    
      select to_char(h.effective_date, 'DD-MON-YYYY'),
             h.deduction,
             h.pf_ad_deduction
        into w_Deduction_info.effective_date,
             w_Deduction_info.deduction,
             w_Deduction_info.pf_ad_deduction
        from ELMS_DEDUCTION h
       where h.emp_id = p_emp_id
         and h.year = p_year
         and h.month = p_month
         and h.deduction_type = p_deductionType
         and h.sl = p_serial_no;
    
      pipe row(w_Deduction_info);
    end if;
  
  end fn_get_DeductionInfo;

  procedure sp_insert_update_deduction(p_emp_id          in number,
                                       p_year            in number,
                                       p_month           in varchar2,
                                       p_effective_date  in date,
                                       p_serial_no       in number,
                                       p_deduction_type  in varchar2,
                                       p_deduction       in number,
                                       p_pf_ad_deduction in number,
                                       p_user_id         in varchar2,
                                       p_error           out varchar2,
                                       p_msg             out varchar2) is
  
    v_data_exist number := 0;
    new_sl       number := 0;
  begin
    SELECT count(h.sl)
      into v_data_exist
      FROM ELMS_DEDUCTION h
     where h.emp_id = p_emp_id
       and h.year = p_year
       and h.month = p_month
       and h.deduction_type = p_deduction_type
       and h.sl = p_serial_no;
  
    select NVL(max(sl), 0) + 1
      into new_sl
      from ELMS_DEDUCTION h
     where h.emp_id = p_emp_id
       and h.year = p_year
       and h.month = p_month
       and h.deduction_type = p_deduction_type;
  
    if v_data_exist = 0 then
      insert into ELMS_DEDUCTION
        (emp_id,
         year,
         month,
         effective_date,
         sl,
         deduction_type,
         deduction,
         pf_ad_deduction,
         enty_by,
         enty_date)
      values
        (p_emp_id,
         p_year,
         p_month,
         p_effective_date,
         new_sl,
         p_deduction_type,
         p_deduction,
         p_pf_ad_deduction,
         p_user_id,
         sysdate);
      p_msg := 'Data Sucessfully Inserted and  Serial No: ' || new_sl;
    else
      update ELMS_DEDUCTION h
         set h.DEDUCTION       = p_deduction,
             h.PF_AD_DEDUCTION = p_pf_ad_deduction,
             h.effective_date  = p_effective_date,
             mod_by            = p_user_id,
             mod_on            = sysdate
      
       where h.emp_id = p_emp_id
         and h.year = p_year
         and h.month = p_month
            -- and h.effective_date = p_effective_date
         and h.deduction_type = p_deduction_type
         and h.SL = p_serial_no;
    
      p_msg := 'Data Sucessfully Modified';
    end if;
  exception
    when others then
      p_error := 'Error in sp_insert_update_other_advance' || sqlerrm;
    
  end sp_insert_update_deduction;

begin
  null;
end pkg_hrm;
/
