create or replace package PKG_IT is
  procedure sp_Register_creation(p_nothi_number in varchar2,
                                 p_user_branch  in varchar2,
                                 p_user_Dept    in number,
                                 p_nothi_no_eng in varchar2,
                                 p_nothi_no_ban in varchar2,
                                 p_user_id      in varchar2,
                                 p_error        out varchar2,
                                 p_sucess       out varchar2);
  PROCEDURE SP_ISSUES_ENTRY(P_LOC_CODE   IN VARCHAR2,
                            P_SUB        IN VARCHAR2,
                            P_DETAILS    IN VARCHAR2,
                            P_ISSUE_TYPE IN VARCHAR2,
                            P_PRIORITY   IN VARCHAR2,
                            P_USER       IN VARCHAR2,
                            P_ERROR      OUT VARCHAR2,
                            P_MSG        OUT VARCHAR2);

  procedure sp_Nothi_creation(p_nothi_number   in varchar2,
                              p_user_branch    in varchar2,
                              p_user_Dept      in number,
                              p_nothi_desc_eng in varchar2,
                              p_nothi_desc_ban in varchar2,
                              p_user_id        in varchar2,
                              p_error          out varchar2,
                              p_sucess         out varchar2,
                              p_nothi_no_ban   in varchar2);
  PROCEDURE SP_NOTHI_ENTRY(P_NOTHI_NO     IN VARCHAR2,
                           P_ARTICLE_DATE IN DATE,
                           p_article_sl   in varchar2,
                           P_SUBJECT      IN VARCHAR2,
                           P_ARTICLE_TYPE IN VARCHAR2,
                           P_ARTICLE_NO   IN VARCHAR2,
                           P_USER         IN VARCHAR2,
                           P_Branch       in varchar2,
                           p_dept         in varchar2,
                           P_ERROR        OUT VARCHAR2,
                           P_MSG          OUT VARCHAR2);
  type nothi_info is record(
    nothi_no     VARCHAR2(20),
    article_date DATE,
    article_sl   NUMBER(6),
    subject      VARCHAR2(1000),
    article_no   VARCHAR2(100),
    atricle_type VARCHAR2(1),
    DEPT_CODE    number(3),
    BRANCH_CODE  VARCHAR2(5));

  type v_nothi_info is table of nothi_info;
  function fn_fetch_nothi_activities(p_nothi_no   in varchar2,
                                     p_date       in date,
                                     p_article_sl in number)
    return v_nothi_info
    pipelined;

  PROCEDURE SP_REGISTER_ENTRY(P_REGISTER_NO     IN VARCHAR2,
                              P_ARTICLE_DATE    IN DATE,
                              p_article_sl      in NUMBER,
                              P_ARTICLE_DETAILS IN VARCHAR2,
                              P_USER            IN VARCHAR2,
                              P_ERROR           OUT VARCHAR2,
                              P_MSG             OUT VARCHAR2);
  type register_info is record(
    REGISTER_NO     VARCHAR2(20),
    ARTICLE_DATE    DATE,
    ARTICLE_SL      NUMBER(6),
    ARTICLE_DETAILS VARCHAR2(1000));

  type v_register_info is table of register_info;
  function fn_fetch_register_activities(p_register_no  in varchar2,
                                        p_article_date in date,
                                        p_article_sl   in number)
    return v_register_info
    pipelined;

end PKG_IT;
/
create or replace package body PKG_IT is

  procedure sp_Register_creation(p_nothi_number in varchar2,
                                 p_user_branch  in varchar2,
                                 p_user_Dept    in number,
                                 p_nothi_no_eng in varchar2,
                                 p_nothi_no_ban in varchar2,
                                 p_user_id      in varchar2,
                                 p_error        out varchar2,
                                 p_sucess       out varchar2) is
  
    v_SL           number := 0;
    v_System_nothi varchar2(20) := '';
  begin
    select nvl(max(n.sl), 0) + 1
      into v_SL
      from register_detaills n
     where n.branch = p_user_branch
       and n.dept_code = p_user_Dept;
    v_System_nothi := 'R' || lpad(p_user_branch, 5, '0') ||
                      lpad(p_user_Dept, 2, '0') || lpad(v_SL, 4, '0');
  
    if p_nothi_number is null then
      insert into register_detaills
        (register_no,
         register_description_ban,
         register_description_eng,
         branch,
         dept_code,
         sl,
         entry_by,
         entry_on)
      values
        (v_System_nothi,
         p_nothi_no_ban,
         p_nothi_no_eng,
         p_user_branch,
         p_user_Dept,
         v_SL,
         p_user_id,
         sysdate);
      p_sucess := v_System_nothi;
    else
      update register_detaills k
         set k.register_description_ban = p_nothi_no_ban,
             k.register_description_eng = p_nothi_no_eng,
             k.update_by                = p_user_id,
             k.update_on                = sysdate
       where k.register_no = p_nothi_number;
      p_sucess := p_nothi_number;
    end if;
  exception
    when others then
      p_error := 'Error in sp_Nothi_creation!!';
  end sp_Register_creation;

  procedure sp_Nothi_creation(p_nothi_number   in varchar2,
                              p_user_branch    in varchar2,
                              p_user_Dept      in number,
                              p_nothi_desc_eng in varchar2,
                              p_nothi_desc_ban in varchar2,
                              p_user_id        in varchar2,
                              p_error          out varchar2,
                              p_sucess         out varchar2,
                              p_nothi_no_ban   in varchar2) is
  
    v_SL           number := 0;
    v_System_nothi varchar2(20) := '';
  begin
    select nvl(max(n.sl), 0) + 1
      into v_SL
      from NOTHI_DETAILLS n
     where n.branch = p_user_branch
       and n.dept_code = p_user_Dept;
    v_System_nothi := 'N' || lpad(p_user_branch, 5, '0') ||
                      lpad(p_user_Dept, 2, '0') || lpad(v_SL, 4, '0');
  
    if p_nothi_number is null then
      insert into NOTHI_DETAILLS
        (nothi_no,
         nothi_description_ban,
         nothi_description_eng,
         branch,
         dept_code,
         sl,
         nothi_no_ban,
         entry_by,
         entry_on)
      values
        (v_System_nothi,
         p_nothi_desc_ban,
         p_nothi_desc_eng,
         p_user_branch,
         to_number(p_user_Dept),
         v_SL,
         p_nothi_no_ban,
         p_user_id,
         sysdate);
      p_sucess := v_System_nothi;
    else
      update NOTHI_DETAILLS k
         set k.nothi_description_ban = p_nothi_desc_ban,
             k.nothi_description_eng = p_nothi_desc_eng,
             k.nothi_no_ban          = p_nothi_no_ban,
             k.update_by             = p_user_id,
             k.update_on             = sysdate
       where k.nothi_no = p_nothi_number;
      p_sucess := p_nothi_number;
    end if;
  exception
    when others then
      p_error := 'Error in sp_Nothi_creation!! ' || SQLERRM;
  end sp_Nothi_creation;
  PROCEDURE SP_ISSUES_ENTRY(P_LOC_CODE   IN VARCHAR2,
                            P_SUB        IN VARCHAR2,
                            P_DETAILS    IN VARCHAR2,
                            P_ISSUE_TYPE IN VARCHAR2,
                            P_PRIORITY   IN VARCHAR2,
                            P_USER       IN VARCHAR2,
                            P_ERROR      OUT VARCHAR2,
                            P_MSG        OUT VARCHAR2) IS
    V_MONTH   varchar2(2);
    V_YEAR    varchar2(4);
    V_SL      NUMBER(5) := 0;
    v_issueId varchar2(15);
  begin
    SELECT TO_CHAR(TO_DATE(sysdate, 'dd-mon-yy'), 'mm')
      INTO V_MONTH
      FROM DUAL;
    SELECT TO_CHAR(sysdate, 'YYYY') INTO V_YEAR FROM DUAL;
    SELECT NVL(MAX(to_number(entry_no)) + 1, 1)
      INTO V_SL
      FROM it_issues i
     WHERE i.year = v_year
       AND i.month = v_month;
  
    v_issueId := v_year || lpad(v_month, 2, '0') || lpad(V_SL, 6, '0');
  
    insert into it_issues
      (entity_num,
       issueid,
       year,
       month,
       entry_no,
       issue_date,
       issuer_loc_code,
       subject,
       details,
       issue_type,
       priority,
       status,
       entry_by,
       entry_date)
    values
      (1,
       v_issueId,
       v_year,
       v_month,
       V_SL,
       trunc(sysdate),
       P_LOC_CODE,
       P_SUB,
       p_details,
       p_issue_type,
       p_priority,
       'N',
       p_user,
       sysdate);
    p_msg := 'Issue ID: ' || v_issueId;
  exception
    when others then
      p_error := 'Error in SP_ISSUES_ENTRY ' || sqlerrm;
  end SP_ISSUES_ENTRY;
  PROCEDURE SP_NOTHI_ENTRY(P_NOTHI_NO     IN VARCHAR2,
                           P_ARTICLE_DATE IN DATE,
                           p_article_sl   in varchar2,
                           P_SUBJECT      IN VARCHAR2,
                           P_ARTICLE_TYPE IN VARCHAR2,
                           P_ARTICLE_NO   IN VARCHAR2,
                           P_USER         IN VARCHAR2,
                           P_Branch       in varchar2,
                           p_dept         in varchar2,
                           P_ERROR        OUT VARCHAR2,
                           P_MSG          OUT VARCHAR2) IS
    V_SL NUMBER(6) := 0;
  
  begin
  
    if p_article_sl is not null then
    
      update nothi_activities n
         set n.nothi_no     = P_NOTHI_NO,
             n.article_date = p_article_date,
             n.subject      = p_subject,
             n.article_no   = p_article_no,
             n.atricle_type = p_article_type,
             n.modify_by    = p_user,
             n.modify_on    = sysdate,
             n.dept_code    = p_dept,
             n.branch_code  = P_Branch
       where n.nothi_no = P_NOTHI_NO
         AND n.article_date = P_ARTICLE_DATE
         AND n.article_sl = P_ARTICLE_SL;
      p_msg := 'UP';
    
    else
      SELECT NVL(MAX(to_number(article_sl)) + 1, 1)
        INTO V_SL
        FROM nothi_activities i
       WHERE i.nothi_no = P_NOTHI_NO
         AND i.article_date = P_ARTICLE_DATE;
      insert into nothi_activities
        (nothi_no,
         article_date,
         article_sl,
         subject,
         article_no,
         ATRICLE_TYPE,
         entry_by,
         entry_on,
         dept_code,
         branch_code)
      values
        (P_NOTHI_NO,
         P_ARTICLE_DATE,
         V_SL,
         P_SUBJECT,
         P_ARTICLE_NO,
         P_ARTICLE_TYPE,
         P_USER,
         sysdate,
         p_dept,
         P_Branch);
      p_msg := V_SL;
    end if;
  
  exception
    when others then
      p_error := 'Error in SP_NOTHI_ENTRY ' || sqlerrm;
  end SP_NOTHI_ENTRY;

  function fn_fetch_nothi_activities(p_nothi_no   in varchar2,
                                     p_date       in date,
                                     p_article_sl in number)
    return v_nothi_info
    pipelined is
  
    w_nothi_Info nothi_Info;
  begin
    select nothi_no,
           article_date,
           article_sl,
           subject,
           article_no,
           atricle_type,
           DEPT_CODE,
           BRANCH_CODE
      into w_nothi_info.nothi_no,
           w_nothi_info.article_date,
           w_nothi_info.article_sl,
           w_nothi_info.subject,
           w_nothi_info.article_no,
           w_nothi_info.atricle_type,
           w_nothi_info.DEPT_CODE,
           w_nothi_info.BRANCH_CODE
      from nothi_activities n
     where n.nothi_no = p_nothi_no
       AND n.article_date = p_date
       AND n.article_sl = p_article_sl;
    pipe row(w_nothi_info);
  exception
    when others then
      dbms_output.put_line(sqlerrm);
    
  end fn_fetch_nothi_activities;

  PROCEDURE SP_REGISTER_ENTRY(P_REGISTER_NO     IN VARCHAR2,
                              P_ARTICLE_DATE    IN DATE,
                              p_article_sl      in NUMBER,
                              P_ARTICLE_DETAILS IN VARCHAR2,
                              P_USER            IN VARCHAR2,
                              P_ERROR           OUT VARCHAR2,
                              P_MSG             OUT VARCHAR2) IS
    V_SL NUMBER(6) := 0;
  
  begin
    SELECT NVL(MAX(to_number(article_sl)) + 1, 1)
      INTO V_SL
      FROM register_activities i
     WHERE i.REGISTER_NO = P_REGISTER_NO
       AND i.ARTICLE_DATE = P_ARTICLE_DATE;
  
    if V_SL = 1 then
      insert into register_activities
        (REGISTER_NO,
         ARTICLE_DATE,
         article_sl,
         ARTICLE_DETAILS,
         entry_by,
         entry_on)
      values
        (P_REGISTER_NO,
         P_ARTICLE_DATE,
         V_SL,
         P_ARTICLE_DETAILS,
         P_USER,
         sysdate);
      p_msg := 'Register : ' || P_REGISTER_NO || ',SL No: ' || V_SL ||
               ' has been sucessfully inserted!!';
    else
      update register_activities r
         set r.register_no     = P_REGISTER_NO,
             r.article_date    = P_ARTICLE_DATE,
             r.article_sl      = p_article_sl,
             r.article_details = P_ARTICLE_DETAILS,
             r.modify_by       = p_user,
             r.modify_on       = sysdate
       where r.register_no = P_REGISTER_NO
         AND r.article_date = P_ARTICLE_DATE
         AND r.article_sl = P_ARTICLE_SL;
      p_msg := 'Register : ' || P_REGISTER_NO || ',SL No: ' || p_article_sl ||
               ' has been sucessfully updated!!';
    end if;
  exception
    when others then
      p_error := 'Error in SP_REGISTER_ENTRY ' || sqlerrm;
  end SP_REGISTER_ENTRY;
  function fn_fetch_register_activities(p_register_no  in varchar2,
                                        p_article_date in date,
                                        p_article_sl   in number)
    return v_register_info
    pipelined is
  
    w_register_info register_Info;
  begin
    select REGISTER_NO, ARTICLE_DATE, ARTICLE_SL, ARTICLE_DETAILS
      into w_register_info.REGISTER_NO,
           w_register_info.ARTICLE_DATE,
           w_register_info.ARTICLE_SL,
           w_register_info.ARTICLE_DETAILS
      from REGISTER_activities n
     where n.REGISTER_NO = p_register_no
       AND n.ARTICLE_DATE = p_article_date
       AND n.ARTICLE_SL = p_article_sl;
    pipe row(w_register_info);
  exception
    when others then
      dbms_output.put_line(sqlerrm);
    
  end fn_fetch_register_activities;
begin
  Null;

end PKG_IT;
/
