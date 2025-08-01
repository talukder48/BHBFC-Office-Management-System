create or replace package pkg_Report_LMS is
  type Overdue_installment is record(
    Branch_Name   Varchar2(50),
    Report_header Varchar2(150),
    Product       Varchar2(70),
    ProductType   Varchar2(70),
    LOAN_CODE     Varchar2(15),
    NAME1         Varchar2(150),
    LN_CRITERIA   Varchar2(15),
    BALANCE       number(18, 2),
    OVERDUE       number(18, 2),
    INSTALLMENT   number(12, 2),
    NO_OF_OD_AD   number(6));
  type v_Overdue_installment is table of Overdue_installment;
  function fn_get_Overdue_data(p_branch_code in varchar2,
                               p_product     in varchar2,
                               p_type        in varchar2,
                               p_nature      in varchar2,
                               p_fin_year    in varchar2,
                               p_printType   in varchar2)
    return v_Overdue_installment
    pipelined;

  type RecoveryFrom_ODFD is record(
    Branch_Name    Varchar2(50),
    Report_header  Varchar2(150),
    Product        Varchar2(70),
    ProductType    Varchar2(70),
    PRIN_FALL_DUE  number(18, 2),
    INT_FALL_DUE   number(18, 2),
    TOTAL_FALL_DUE number(18, 2),
    PRIN_OVERDUE   number(18, 2),
    IN_OVERDUE     number(18, 2),
    TTL_OVERDUE    number(18, 2),
    TORAL_DUE      number(18, 2));
  type v_RecoveryFrom_ODFD is table of RecoveryFrom_ODFD;
  function fn_get_RecoveryFrom_ODFD(p_branch_code in varchar2,
                                    p_product     in varchar2,
                                    p_type        in varchar2,
                                    p_nature      in varchar2,
                                    p_fin_year    in varchar2,
                                    p_printType   in varchar2)
    return v_RecoveryFrom_ODFD
    pipelined;
  type classificationAccount is record(
    Branch_Name      Varchar2(50),
    Report_header    Varchar2(150),
    Product          Varchar2(70),
    ProductType      Varchar2(70),
    LOAN_CODE        Varchar2(15),
    Borrower_name    Varchar2(150),
    LN_CRITERIA      Varchar2(10),
    PREV_LN_CRITERIA Varchar2(10),
    OUT_STAT_BAL     number(18, 2),
    DEFFERED         number(18, 2),
    INT_RECOVERY     number(18, 2),
    INT_SUS_DEFFERED number(18, 2),
    INT_SUS_RECOVERY number(18, 2),
    INT_SUS_TOTAL    number(18, 2),
    PROVISION        number(18, 2),
    RESC_DEFFERED    number(18, 2),
    RESC_RECOVERY    number(18, 2),
    RESC_INT_CHRG    number(18, 2),
    TOT_RECOVERY     number(18, 2));
  type v_classificationAccount is table of classificationAccount;

  type InterestWiseRecov is record(
    Branch_Name      Varchar2(50),
    Report_header    Varchar2(150),
    Product          Varchar2(70),
    ProductType      Varchar2(70),
    INT_RATE         number(18, 2),
    OVERDUE_LVL      varchar2(150),
    CUM_PRIN_INST_OV number(18, 2),
    CUM_INT_INST_OV  number(18, 2),
    CUR_IDCP_AMT     number(18, 2),
    CUM_PEN_INT_AMT  number(18, 2),
    Q_TOTAL          number(18, 2),
    RECOVERABLE_LVL  varchar2(150),
    CUR_PRIN_REAL    number(18, 2),
    CUR_INT_REAL     number(18, 2),
    R_TOTAL          number(18, 2),
    QR_TOTAL         number(18, 2));
  type v_InterestWiseRecov is table of InterestWiseRecov;
  function fn_get_InterestWiseRecovery(p_branch_code in varchar2,
                                       p_product     in varchar2,
                                       p_type        in varchar2,
                                       p_nature      in varchar2,
                                       p_fin_year    in varchar2,
                                       p_printType   in varchar2)
    return v_InterestWiseRecov
    pipelined;
  type classification is record(
    LOC_CODE          varchar2(10),
    BRANCH_NAME       varchar2(50),
    UC_BAL            number(18, 6),
    SS_BAL            number(18, 6),
    DF_BAL            number(18, 6),
    BD_BAL            number(18, 6),
    Abandone_property number(18, 6),
    CL_BAL            number(18, 6),
    BALANCE           number(18, 6));
  type v_classification is table of classification;
  type OBSI is record(
    product_nature varchar2(10),
    loc_code       varchar2(10),
    loc_name       varchar2(50),
    obsi_amount    number(18, 6),
    is_defered     number(18, 6),
    is_recoverable number(18, 6));
  type v_OBSI is table of OBSI;

  function fn_obsi(p_fin_year    in varchar2,
                   p_branch_code in varchar2,
                   p_status      in varchar2) return v_OBSI
    pipelined;

  type rec_data is record(
    product_nature varchar2(10),
    loc_code       varchar2(10),
    loc_name       varchar2(50),
    cl_account     number(10),
    cl_balance     number(18, 6),
    uc_account     number(10),
    uc_balance     number(18, 6),
    cl_overdue     number(18, 6),
    uc_overdue     number(18, 6),
    cl_falldue     number(18, 6),
    uc_falldue     number(18, 6),
    cl_recovery    number(18, 6),
    uc_recovery    number(18, 6));

  type v_data is table of rec_data;

  function fn_loan_recovery_data(p_fin_year    in varchar2,
                                 p_branch_code in varchar2) return v_data
    pipelined;

  type expired_loan is record(
    product_nature varchar2(10),
    LOC_CODE       varchar2(10),
    loc_name       varchar2(50),
    LOAN_CODE      varchar2(13),
    NAME1          varchar2(100),
    SANC_DATE      date,
    SANC_AMT       number(18, 6),
    INT_RATE       number(5, 2),
    REPAY_DATE     date,
    exp_date       date,
    LOAN_PERIOD    number(5),
    ln_criteria    varchar2(5),
    balance        number(18, 6),
    overdue        number(18, 6),
    falldue        number(18, 6),
    Installment    number(18, 6),
    recovery       number(18, 6),
    legal_act      varchar2(1),
    cum_disb       number(18, 6));
  type v_expired_loan is table of expired_loan;

  type overdue_loan is record(
    product_nature varchar2(10),
    LOC_CODE       varchar2(10),
    loc_name       varchar2(50),
    LOAN_CODE      varchar2(13),
    NAME1          varchar2(100),
    cell_no        varchar2(20),
    SANC_DATE      date,
    SANC_AMT       number(18, 6),
    INT_RATE       number(5, 2),
    REPAY_DATE     date,
    exp_date       date,
    LOAN_PERIOD    number(5),
    ln_criteria    varchar2(5),
    balance        number(18, 6),
    overdue        number(18, 6),
    total_inst     number(18, 6),
    inst_due       number(18, 6),
    falldue        number(18, 6),
    Installment    number(18, 6),
    recovery       number(18, 6),
    legal_act      varchar2(1),
    cum_disb       number(18, 6));
  type v_overdue_loan is table of overdue_loan;
  function fn_loan_expired_data(p_fin_year    in varchar2,
                                p_branch_code in varchar2)
    return v_expired_loan
    pipelined;
  function fn_loan_AccountList(p_branch_code in varchar2)
    return v_expired_loan
    pipelined;
  type Collection is record(
    product_nature  varchar2(10),
    PERIOD          VARCHAR2(10),
    BANK            VARCHAR2(10),
    LOAN_TYPE       VARCHAR2(2),
    LOAN_ACC        VARCHAR2(10),
    LOAN_CAT        VARCHAR2(2),
    LOC_CODE        VARCHAR2(5),
    MEMO_NO         VARCHAR2(10),
    PAY_Date        Date,
    PAY_AMT         NUMBER(12, 2),
    ENTRY_USER      VARCHAR2(20),
    LOAN_PRODUCT    VARCHAR2(4),
    BRANCH_CODE     VARCHAR2(5),
    ACTUAL_LOC_CODE VARCHAR2(5));
  type v_Collection is table of Collection;

  type LoanInfo is record(
    product           varchar2(50),
    prod_type         varchar2(60),
    branch_name       varchar2(50),
    LOAN_CODE         varchar2(13),
    LOAN_TYPE         varchar2(1),
    LOAN_ACC          varchar2(8),
    LOAN_CAT          varchar2(2),
    LOAN_RESC         varchar2(2),
    LOC_CODE          varchar2(4),
    OPEN_DATE         date,
    PROJ_CODE         varchar2(2),
    SOURCE_LAND       varchar2(100),
    AREA_BUILD        varchar2(120),
    NO_FLOOR          number(2),
    NO_UNIT           number(3),
    SANC_DATE         date,
    SANC_AMT          number(13, 2),
    TOTAL_DISB        number(13, 2),
    IDCP_AMT          number(13, 2),
    PRIN_INST         number(13, 2),
    INT_INST          number(13, 2),
    REPAY_DATE        date,
    INT_RATE          number(5, 2),
    NAME1             varchar2(150),
    NAME2             varchar2(150),
    F_NAME            varchar2(150),
    M_ADD1            varchar2(200),
    S_ADD1            varchar2(200),
    LOAN_PERIOD       number(3),
    LEDG_NO           varchar2(3),
    PENAL             varchar2(1),
    HB_EMPL           varchar2(1),
    MORT_DATE         date,
    MORT_DESC         varchar2(100),
    GRATUITY          varchar2(1),
    GA_REBATE         varchar2(1),
    FLAT              varchar2(1),
    ACQUIRE           varchar2(1),
    SECOND_MOD        varchar2(1),
    SM_BANK           varchar2(150),
    SM_SAN_AMT        number(13, 2),
    SM_BK_ADD1        varchar2(150),
    SM_BK_ADD2        varchar2(150),
    SM_BK_ADD3        varchar2(150),
    SM_SANC_DT        date,
    LOAN_CLASS        varchar2(2),
    LN_CRITERIA       varchar2(2),
    OB_DESC           varchar2(150),
    LEGAL_ACT         varchar2(1),
    LOAN_CL_DT        date,
    S_THANA_CODE      varchar2(2),
    S_DIST_CODE       varchar2(2),
    ENTRY_USER        varchar2(20),
    ENTRY_DATE        date,
    UPDATE_USER       varchar2(20),
    UPDATE_DATE       date,
    LOAN_ACTIVE       varchar2(1),
    OLD_LOAN_CODE     varchar2(13),
    RESC_NO           varchar2(2),
    FUTURE            varchar2(2),
    RESC_PRIN_OV      number(13, 2),
    RESC_INT_OV       number(13, 2),
    RESC_MONTH        varchar2(2),
    M_NAME            varchar2(150),
    TIN_NO            varchar2(30),
    RP_DT             date,
    H_NAME            varchar2(150),
    PHONE_RES         varchar2(20),
    PHONE_OFF         varchar2(20),
    CELL_NO           varchar2(20),
    EMAIL             varchar2(140),
    LOC_CODE_OLD      varchar2(4),
    S_THANA_CODE_OLD  varchar2(4),
    NID1              varchar2(17),
    NID2              varchar2(17),
    LOAN_PRODUCT      varchar2(1),
    BANK_ACCOUNT_NO   varchar2(17),
    BANK_NAME         varchar2(170),
    REFIX             varchar2(25),
    PROFESSION        varchar2(120),
    SOURCE_OF_FINANCE varchar2(120),
    NAME_OF_FINANCE   varchar2(200),
    ADDITIONAL_INT    varchar2(1),
    DISTRICT          VARCHAR2(150),
    THANA             VARCHAR2(150),
    PROJECT_NAME      VARCHAR2(150),
    PRODUCT_NATURE    VARCHAR2(150));
  type v_LoanInfo is table of LoanInfo;

  type reshedule_info is record(
    product               varchar2(15),
    prod_type             varchar2(60),
    product_nature        varchar2(50),
    Branch_name           varchar2(50),
    Borrower_name         varchar2(50),
    loc_code              varchar2(4),
    loan_code             varchar2(13),
    reshedule_sl          NUMBER(2),
    reshedule_start_date  DATE,
    emi_amt               NUMBER(13, 2),
    prin_inst             NUMBER(13, 2),
    int_inst              NUMBER(13, 2),
    overdue_int_repay_prd NUMBER(18, 2),
    time_extension        NUMBER(3)
    
    );

  type refix_info is record(
    product        varchar2(15),
    prod_type      varchar2(60),
    product_nature varchar2(50),
    Branch_name    varchar2(50),
    Borrower_name  varchar2(50),
    loc_code       varchar2(4),
    loan_code      varchar2(13),
    rf_sl          NUMBER(2),
    effective_date DATE,
    prin_inst      NUMBER(13, 2),
    int_inst       NUMBER(13, 2),
    int_rate       NUMBER(13, 2)
    
    );

  type lawsuit_info is record(
    product        varchar2(60),
    prod_type      varchar2(60),
    Branch_name    varchar2(50),
    Borrower_name  varchar2(100),
    product_nature varchar2(50),
    loc_code       varchar2(4),
    loan_code      varchar2(13),
    sl_no          NUMBER(2),
    status         CHAR(1),
    l_file_date    DATE,
    court_name     VARCHAR2(200),
    lawsuit_no     VARCHAR2(50),
    lawsuit_type   VARCHAR2(50),
    next_h_date    DATE,
    remarks        VARCHAR2(3000));

  type v_lawsuit_info is table of lawsuit_info;
  type v_refix_info is table of refix_info;

  type v_reshedule_info is table of reshedule_info;

  function fn_get_loan_info(p_branch_code in varchar2,
                            p_from_date   in date,
                            p_to_date     in date) return v_LoanInfo
    pipelined;

  function fn_fetch_reshedule_info(p_branch_code in varchar2,
                                   p_from_date   in date,
                                   p_to_date     in date)
    return v_reshedule_info
    pipelined;

  function fn_fetch_refix_info(p_branch    in varchar2,
                               p_from_date in date,
                               p_to_date   in date) return v_refix_info
    pipelined;
  function fn_fetch_lawsuit_info(p_branch_code in varchar2,
                                 p_from_date   in date,
                                 p_to_date     in date) return v_lawsuit_info
    pipelined;

  function fn_Collection(p_fin_year    in varchar2,
                         p_branch_code in varchar2,
                         p_loan_code   in varchar2) return v_Collection
    pipelined;
  function fn_Collection_beftn(p_fromDate    in date,
                               p_toDate      in date,
                               p_branch_code in varchar2,
                               p_entry_user  in varchar2) return v_Collection
    pipelined;
  function fn_activeLoan_data(p_fin_year    in varchar2,
                              p_branch_code in varchar2)
    return v_expired_loan
    pipelined;

  function fn_overdueLoan_data(p_fin_year    in varchar2,
                               p_branch_code in varchar2,
                               p_amount      in varchar2,
                               param         in varchar2)
    return v_overdue_loan
    pipelined;

  function fn_activeLoan_data_previous(p_fin_year    in varchar2,
                                       p_branch_code in varchar2)
    return v_expired_loan
    pipelined;
  function fn_activeLoan_withCredit_bal(p_fin_year    in varchar2,
                                        p_branch_code in varchar2)
    return v_expired_loan
    pipelined;

  function fn_activeLoan_withDebit_bal(p_fin_year    in varchar2,
                                       p_branch_code in varchar2)
    return v_expired_loan
    pipelined;

  function fn_activeLoan_withZero_bal(p_fin_year    in varchar2,
                                      p_branch_code in varchar2)
    return v_expired_loan
    pipelined;
  type slab_data is record(
    product_nature varchar2(10),
    loc_code       varchar2(10),
    loc_name       varchar2(50),
    prin_balance   number(18, 6),
    int_balance    number(18, 6),
    prin_overdue   number(18, 6),
    int_overdue    number(18, 6),
    prin_falldue   number(18, 6),
    int_falldue    number(18, 6),
    prin_recovery  number(18, 6),
    int_recovery   number(18, 6));
  type v_slab_data is table of slab_data;

  function fn_loan_recovery_slab_data(p_fin_year    in varchar2,
                                      p_branch_code in varchar2)
    return v_slab_data
    pipelined;

  TYPE Ledger IS RECORD(
    Nature               varchar2(10),
    Serial               number,
    LOAN_CODE            VARCHAR2(13),
    LOAN_RESC            VARCHAR2(2),
    LEGAL_ACT            VARCHAR2(2),
    LOC_CODE             VARCHAR2(4),
    SANC_DATE            date,
    SANC_AMT             number,
    Disburse_AMT         number,
    PRIN_INST            number,
    INT_INST             number,
    total_INST           number,
    REPAY_DATE           date,
    INT_RATE             number,
    NAME                 VARCHAR2(100),
    ADDRESS              VARCHAR2(150),
    LOAN_PERIOD          VARCHAR2(13),
    LN_CRITERIA          VARCHAR2(13),
    PRL_OR_LPR_DATE      date,
    gracePeriod          number,
    int_amt_by_gov       number,
    int_rate_by_gov      number,
    BK_CODE              VARCHAR2(6),
    TRANS_TYPE           VARCHAR2(3),
    REF_NO               VARCHAR2(15),
    TRANS_DATE           DATE,
    REAL_AMT             NUMBER,
    month                VARCHAR2(3),
    PRIN_REAL            NUMBER,
    PRIN_DRCR            NUMBER,
    ADJ_PRIN_BAL         NUMBER,
    INT_CHARGED          NUMBER,
    PEN_INT_AMT          NUMBER,
    INT_DRCR             NUMBER,
    INT_REAL             NUMBER,
    ADJ_INT_BAL          NUMBER,
    Prin_Inst_ov         NUMBER,
    INT_INST_OV          NUMBER,
    total                NUMBER,
    PREV_CUM_PRIN_BAL    NUMBER,
    PREV_CUM_PEN_INT_AMT NUMBER,
    PREV_CUM_INT_BAL     NUMBER,
    prev_Prin_Inst_ov    NUMBER,
    prev_INT_INST_OV     NUMBER,
    prev_total           NUMBER,
    gov_poreal_amt       number,
    client_poreal_amt    number,
    CUR_PRIN_REAL        number,
    CUR_INT_REAL         number,
    CUR_LUMP_REAL        number,
    CUR_PEN_REAL         number,
    CUR_INT_CHARGE       number,
    CUR_PEN_CHARGED      number,
    CUR_IDCP_AMT         number,
    CUM_PRIN_INST_NO_OV  number,
    CUM_PRIN_INST_OV     number,
    CUM_INT_INST_NO_OV   number,
    CUM_INT_INST_OV      number,
    CUM_LUMP_INST        number,
    CUR_PRIN_DR          number,
    CUR_PRIN_CR          number,
    CUR_INT_DR           number,
    CUR_INT_CR           number,
    CUM_PRIN_BAL         number,
    CUM_INT_BAL          number,
    rs_no                varchar2(40),
    RS_Start             varchar2(100),
    RS_EMI               varchar2(100),
    Refix_description    varchar2(1000));
  type V_Ledger is table of Ledger;

  TYPE LoanLedger IS RECORD(
    particular_code number,
    Serial          number,
    particuars      varchar2(40),
    code            varchar2(20),
    Principal_dr    number(18, 2),
    Principal_cr    number(18, 2),
    Principal_Bal   number(18, 2),
    Interest_dr     number(18, 2),
    Interest_cr     number(18, 2),
    Interest_Bal    number(18, 2),
    Total_bal       number(18, 2));
  type V_LoanLedger is table of LoanLedger;

  type BankSummary is record(
    Branch_code   varchar2(10),
    Branch_name   varchar2(50),
    BANK          varchar2(10),
    BK_DESC       varchar2(100),
    P_TYPE        varchar2(2),
    TYPE_NAME     varchar2(30),
    PRODUCT       varchar2(2),
    PRODUCT_NAME  varchar2(40),
    NAME1         varchar2(100),
    LOAN_CODE     varchar2(14),
    MEMO_NO       varchar2(10),
    Error_message varchar2(200),
    PAY_DATE      date,
    PAY_AMT       number(18, 2),
    PURPOSE       varchar2(2),
    IDCP          varchar2(2));

  type Dusburse is record(
    product        varchar2(50),
    prod_type      varchar2(60),
    LOC_CODE       varchar2(10),
    Branch_name    varchar2(50),
    LOAN_CODE      varchar2(15),
    Borrower_name  varchar2(150),
    ISSU_DATE      date,
    DISB_AMT       number(13, 2),
    CHEQUE_NO      varchar2(15),
    NO_OF_DISB     varchar2(10),
    DELV_DATE      date,
    DISB_COMP      varchar2(2),
    product_nature varchar2(10));
  type v_Dusburse is table of Dusburse;
  function fn_get_disburse_List(p_branch_code in varchar2,
                                
                                p_from_date in date,
                                p_to_date   in date) return v_Dusburse
    pipelined;
  type v_BankSummary is table of BankSummary;
  function fn_get_bank_summary(p_branch_code in varchar2,
                               p_product     in varchar2,
                               p_type        in varchar2,
                               p_nature      in varchar2,
                               p_from_date   in date,
                               p_to_date     in date,
                               p_bank        in varchar2)
    return v_BankSummary
    pipelined;
  function fn_get_bank_summary_outGoing(p_branch_code in varchar2,
                                        p_from_date   in date,
                                        p_to_date     in date,
                                        p_bank        in varchar2)
    return v_BankSummary
    pipelined;
  type BankSuspense is record(
    Branch_code    varchar2(10),
    Branch_name    varchar2(50),
    BANK           varchar2(10),
    BK_DESC        varchar2(50),
    product_nature varchar2(10),
    loan_cat       varchar2(2),
    P_TYPE         varchar2(2),
    PRODUCT        varchar2(2),
    LOAN_ACC       varchar2(14),
    MEMO_NO        varchar2(10),
    Error_message  varchar2(100),
    PAY_DATE       date,
    PAY_AMT        number(18, 2),
    PURPOSE        varchar2(2),
    IDCP           varchar2(2));
  type v_BankSuspense is table of BankSuspense;

  type non_mortage is record(
    Branch_code varchar2(10),
    LOAN_CODE   varchar2(14),
    NATURE      VARCHAR2(100));
  type v_non_mortage is table of non_mortage;

  type non_mortage_Disburse is record(
    Branch_code   varchar2(10),
    LOAN_CODE     varchar2(14),
    NATURE        VARCHAR2(100),
    name          varchar2(100),
    disburse_amt  number(18, 2),
    no_ofDisburse number);
  type v_non_mortage_Disburse is table of non_mortage_Disburse;
  function fn_get_non_mortage_disburse return v_non_mortage_Disburse
    PIPELINED;

  function fn_get_non_mortage return v_non_mortage
    PIPELINED;
  function fn_get_bank_suspense_summary(p_branch_code in varchar2,
                                        p_from_date   in date,
                                        p_to_date     in date,
                                        p_bank        in varchar2)
    return v_BankSuspense
    pipelined;

  function fn_get_personal_ledger_stmt(p_loc_code    in varchar2,
                                       p_loan_code   in varchar2,
                                       p_fin_year    in varchar2,
                                       p_report_type in varchar2)
    return V_Ledger
    pipelined;
  function fn_get_loan_ledger(p_branch_code in varchar2,
                              p_loan_type   in varchar2,
                              p_fin_year    in varchar2,
                              p_report_type in varchar2) return V_LoanLedger
    pipelined;
  function fn_get_personal_stmt(p_loc_code    in varchar2,
                                p_loan_code   in varchar2,
                                p_fin_year    in varchar2,
                                p_report_type in varchar2) return V_Ledger
    pipelined;

  function fn_get_loan_ledger_old(p_branch_code in varchar2,
                                  p_loan_type   in varchar2,
                                  p_fin_year    in varchar2,
                                  p_report_type in varchar2)
    return V_LoanLedger
    pipelined;
  procedure sp_product_nature(p_office_code in varchar2,
                              p_loan_code   in varchar2,
                              p_nature      out varchar2);

  function fn_get_zero_payment return v_expired_loan
    pipelined;
  function fn_get_personal_stmt_emi(p_loc_code    in varchar2,
                                    p_loan_code   in varchar2,
                                    p_fin_year    in varchar2,
                                    p_report_type in varchar2)
    return V_Ledger
    pipelined;

  function fn_get_personal_stmt_ocr(p_loc_code    in varchar2,
                                    p_loan_code   in varchar2,
                                    p_fin_year    in varchar2,
                                    p_report_type in varchar2)
    return V_Ledger
    pipelined;

  function fn_get_personal_stmt_isf(p_loc_code    in varchar2,
                                    p_loan_code   in varchar2,
                                    p_fin_year    in varchar2,
                                    p_report_type in varchar2)
    return V_Ledger
    pipelined;
  function fn_get_classification(p_finyear     in varchar2,
                                 p_report_type in varchar2)
    return v_classification
    pipelined;

  function fn_get_loan_ledger_emi(p_branch_code in varchar2,
                                  p_product     in varchar2,
                                  p_loan_type   in varchar2,
                                  p_fin_year    in varchar2,
                                  p_report_type in varchar2)
    return V_LoanLedger
    pipelined;

  function fn_get_loan_ledger_ocr(p_branch_code in varchar2,
                                  p_product     in varchar2,
                                  p_loan_type   in varchar2,
                                  p_fin_year    in varchar2,
                                  p_report_type in varchar2)
    return V_LoanLedger
    pipelined;

  function fn_get_loan_ledger_isf(p_branch_code in varchar2,
                                  p_product     in varchar2,
                                  p_loan_type   in varchar2,
                                  p_fin_year    in varchar2,
                                  p_report_type in varchar2)
    return V_LoanLedger
    pipelined;
  function fn_get_memoList(p_branch_code in varchar2,
                           p_product     in varchar2,
                           p_type        in varchar2,
                           p_nature      in varchar2,
                           p_from_date   in date,
                           p_to_date     in date,
                           p_bank        in varchar2) return v_BankSummary
    pipelined;
  function fn_get_memoList_outgoing(p_branch_code in varchar2,
                                    p_from_date   in date,
                                    p_to_date     in date,
                                    p_bank        in varchar2)
    return v_BankSummary
    pipelined;
  function fn_get_classification_account(p_branch_code in varchar2,
                                         p_product     in varchar2,
                                         p_type        in varchar2,
                                         p_nature      in varchar2,
                                         p_fin_year    in varchar2,
                                         p_printType   in varchar2)
    return v_classificationAccount
    pipelined;

  function fn_get_memoList_outgoingV0(p_branch_code in varchar2,
                                      p_product     in varchar2,
                                      p_type        in varchar2,
                                      p_nature      in varchar2,
                                      p_from_date   in date,
                                      p_to_date     in date,
                                      p_bank        in varchar2)
    return v_BankSummary
    pipelined;
  function fn_get_bank_summary_outGoingV0(p_branch_code in varchar2,
                                          p_product     in varchar2,
                                          p_type        in varchar2,
                                          p_nature      in varchar2,
                                          p_from_date   in date,
                                          p_to_date     in date,
                                          p_bank        in varchar2)
    return v_BankSummary
    pipelined;

  type voucher is record(
    Branch_name    varchar2(50),
    loc_code       varchar2(4),
    loan_code      varchar2(13),
    Product        Varchar2(70),
    ProductType    Varchar2(70),
    vouch_no       varchar2(10),
    v_date         date,
    purpose        varchar2(2),
    prn_debit      number(13, 2),
    prn_credit     number(13, 2),
    int_debit      number(13, 2),
    int_credit     number(13, 2),
    inc_debit      number(13, 2),
    inc_credit     number(13, 2),
    remarks        varchar2(30),
    product_nature varchar2(10));
  type v_voucher is table of voucher;
  function fn_get_voucher_data(p_branch_code in varchar2,
                               
                               p_from_date in date,
                               p_to_date   in date) return v_voucher
    pipelined;

  type reshedule is record(
    loc_code             varchar2(4),
    loan_code            varchar2(13),
    reshedule_sl         NUMBER(2),
    reshedule_start_date DATE,
    emi_amt              NUMBER(13, 2),
    overdue_int_repay    NUMBER(13, 2),
    time_extension       NUMBER(3));
  type v_reshedule is table of reshedule;
  function fn_get_Shot_loan_stmt(p_branch_code    in varchar2,
                                 p_loan_code      in varchar2,
                                 p_fin_year       in varchar2,
                                 p_report_type    in varchar2,
                                 p_product_mature in varchar2)
    return V_LoanLedger
    pipelined;
  function fn_loan_expired_data_upto(p_fin_year    in varchar2,
                                     p_branch_code in varchar2)
    return v_expired_loan
    pipelined;
  procedure sp_monzil_recovery_data(p_fin_year    in varchar2,
                                    p_branch_code in varchar2,
                                    p_cl_balance  out number,
                                    p_uc_balance  out number,
                                    p_cl_overdue  out number,
                                    p_uc_overdue  out number,
                                    p_cl_falldue  out number,
                                    p_uc_falldue  out number,
                                    p_cl_recovery out number,
                                    p_uc_recovery out number,
                                    p_cl_account  out number,
                                    p_uc_account  out number);

  procedure sp_monzil_recovery_data_slab(p_fin_year    in varchar2,
                                         p_branch_code in varchar2,
                                         prin_balance  out number,
                                         int_balance   out number,
                                         prin_overdue  out number,
                                         int_overdue   out number,
                                         prin_falldue  out number,
                                         int_falldue   out number,
                                         prin_recovery out number,
                                         int_recovery  out number);

  function fn_get_personal_stmt1_10(p_loc_code    in varchar2,
                                    p_loan_code   in varchar2,
                                    p_fin_year    in varchar2,
                                    p_report_type in varchar2)
    return V_Ledger
    pipelined;

  function fn_get_disburse_List_byData(p_branch_code in varchar2,
                                       p_from_date   in date,
                                       p_to_date     in date)
    return v_Dusburse
    pipelined;
end pkg_Report_LMS;
/
create or replace package body pkg_Report_LMS is

  function fn_obsi(p_fin_year    in varchar2,
                   p_branch_code in varchar2,
                   p_status      in varchar2) return v_OBSI
    pipelined is
    w_OBSI OBSI;
  begin
  
    if p_status = 'F' then
    
      w_OBSI.product_nature := 'OLD';
      for id in (select *
                   from prms_mbranch m
                  where m.bran_cat_code = 'B'
                    and m.brn_code like p_branch_code) loop
        w_OBSI.loc_code := id.brn_code;
        w_OBSI.loc_name := id.brn_name;
        select nvl(sum(CUR_INTCRGDEF_B), 0) OBSI,
               nvl(SUM(CUR_INTSUSDEF_F), 0) Interest_suspence_def,
               nvl(sum(CUR_INTSUSREC_G), 0) Interest_suspence_recoverable
          into w_OBSI.obsi_amount, w_OBSI.is_defered, w_OBSI.is_recoverable
          from yr_end_bal@olddb
         where fin_year = p_fin_year
           and loc_code = id.brn_code;
        pipe row(w_OBSI);
      end loop;
    
      w_OBSI.product_nature := 'EMI';
      for id in (select *
                   from prms_mbranch m
                  where m.bran_cat_code = 'B'
                    and m.brn_code like p_branch_code) loop
        w_OBSI.loc_code := id.brn_code;
        w_OBSI.loc_name := id.brn_name;
        select nvl(sum(CUR_INTCRGDEF_B), 0) OBSI,
               nvl(SUM(cur_intsusdef_f), 0) Interest_suspence_def,
               nvl(sum(decode(ln_criteria,
                              'SS',
                              NVL(cum_int_bal, 0),
                              'DF',
                              NVL(cum_int_bal, 0),
                              'BD',
                              NVL(cum_int_bal, 0),
                              0)),
                   0) Interest_suspence_recoverable
          into w_OBSI.obsi_amount, w_OBSI.is_defered, w_OBSI.is_recoverable
          from yr_end_bal@emidb
         where fin_year = p_fin_year
           and loc_code = id.brn_code;
        pipe row(w_OBSI);
      end loop;
    
      w_OBSI.product_nature := 'ISF';
      for id in (select *
                   from prms_mbranch m
                  where m.bran_cat_code = 'B'
                    and m.brn_code like p_branch_code) loop
        w_OBSI.loc_code := id.brn_code;
        w_OBSI.loc_name := id.brn_name;
        select nvl(sum(CUR_INTCRGDEF_B), 0) OBSI,
               nvl(SUM(cur_intsusdef_f), 0) Interest_suspence_def,
               nvl(sum(decode(ln_criteria,
                              'SS',
                              NVL(cum_int_bal, 0),
                              'DF',
                              NVL(cum_int_bal, 0),
                              'BD',
                              NVL(cum_int_bal, 0),
                              0)),
                   0) Interest_suspence_recoverable
          into w_OBSI.obsi_amount, w_OBSI.is_defered, w_OBSI.is_recoverable
          from yr_end_bal@isfdb
         where fin_year = p_fin_year
           and loc_code = id.brn_code;
        pipe row(w_OBSI);
      end loop;
    
      w_OBSI.product_nature := 'OCR';
      for id in (select *
                   from prms_mbranch m
                  where m.bran_cat_code = 'B'
                    and m.brn_code like p_branch_code) loop
        w_OBSI.loc_code := id.brn_code;
        w_OBSI.loc_name := id.brn_name;
        select nvl(sum(CUR_INTCRGDEF_B), 0) OBSI,
               nvl(SUM(cur_intsusdef_f), 0) Interest_suspence_def,
               nvl(sum(decode(ln_criteria,
                              'SS',
                              NVL(cum_int_bal, 0),
                              'DF',
                              NVL(cum_int_bal, 0),
                              'BD',
                              NVL(cum_int_bal, 0),
                              0)),
                   0) Interest_suspence_recoverable
          into w_OBSI.obsi_amount, w_OBSI.is_defered, w_OBSI.is_recoverable
          from yr_end_bal@OCRDB
         where fin_year = p_fin_year
           and loc_code = id.brn_code;
        pipe row(w_OBSI);
      end loop;
    
      w_OBSI.product_nature := 'GOV';
      for id in (select *
                   from prms_mbranch m
                  where m.bran_cat_code = 'B'
                    and m.brn_code like p_branch_code) loop
        w_OBSI.loc_code := id.brn_code;
        w_OBSI.loc_name := id.brn_name;
        select nvl(sum(CUR_INTCRGDEF_B), 0) OBSI,
               nvl(SUM(CUR_INTSUSDEF_F), 0) Interest_suspence_def,
               nvl(sum(CUR_INTSUSREC_G), 0) Interest_suspence_recoverable
          into w_OBSI.obsi_amount, w_OBSI.is_defered, w_OBSI.is_recoverable
          from yr_end_bal@GOVDB
         where fin_year = p_fin_year
           and loc_code = id.brn_code;
        pipe row(w_OBSI);
      end loop;
    
      w_OBSI.product_nature := 'Manzil';
      for id in (select *
                   from prms_mbranch m
                  where m.bran_cat_code = 'B'
                    and m.brn_code like p_branch_code) loop
        w_OBSI.loc_code := id.brn_code;
        w_OBSI.loc_name := id.brn_name;
        select nvl(sum(b.cum_un_profit_bal), 0) OBSI,
               0 Interest_suspence_def,
               0 Interest_suspence_recoverable
          into w_OBSI.obsi_amount, w_OBSI.is_defered, w_OBSI.is_recoverable
          from yr_end_bal b
         where fin_year = p_fin_year
           and loc_code = id.brn_code;
        pipe row(w_OBSI);
      end loop;
    
    else
      w_OBSI.product_nature := 'OLD';
      for id in (select *
                   from prms_mbranch m
                  where m.bran_cat_code = 'B'
                    and m.brn_code like p_branch_code) loop
        w_OBSI.loc_code := id.brn_code;
        w_OBSI.loc_name := id.brn_name;
        select nvl(sum(CUR_INTCRGDEF_B), 0) OBSI,
               nvl(SUM(CUR_INTSUSDEF_F), 0) Interest_suspence_def,
               nvl(sum(CUR_INTSUSREC_G), 0) Interest_suspence_recoverable
          into w_OBSI.obsi_amount, w_OBSI.is_defered, w_OBSI.is_recoverable
          from tmp_rpt_bal@olddb
         where fin_year = p_fin_year
           and loc_code = id.brn_code;
        pipe row(w_OBSI);
      end loop;
    
      w_OBSI.product_nature := 'EMI';
      for id in (select *
                   from prms_mbranch m
                  where m.bran_cat_code = 'B'
                    and m.brn_code like p_branch_code) loop
        w_OBSI.loc_code := id.brn_code;
        w_OBSI.loc_name := id.brn_name;
        select nvl(sum(CUR_INTCRGDEF_B), 0) OBSI,
               nvl(SUM(cur_intsusdef_f), 0) Interest_suspence_def,
               nvl(sum(decode(ln_criteria,
                              'SS',
                              NVL(cum_int_bal, 0),
                              'DF',
                              NVL(cum_int_bal, 0),
                              'BD',
                              NVL(cum_int_bal, 0),
                              0)),
                   0) Interest_suspence_recoverable
          into w_OBSI.obsi_amount, w_OBSI.is_defered, w_OBSI.is_recoverable
          from tmp_rpt_bal@emidb
         where fin_year = p_fin_year
           and loc_code = id.brn_code;
        pipe row(w_OBSI);
      end loop;
    
      w_OBSI.product_nature := 'ISF';
      for id in (select *
                   from prms_mbranch m
                  where m.bran_cat_code = 'B'
                    and m.brn_code like p_branch_code) loop
        w_OBSI.loc_code := id.brn_code;
        w_OBSI.loc_name := id.brn_name;
        select nvl(sum(CUR_INTCRGDEF_B), 0) OBSI,
               nvl(SUM(cur_intsusdef_f), 0) Interest_suspence_def,
               nvl(sum(decode(ln_criteria,
                              'SS',
                              NVL(cum_int_bal, 0),
                              'DF',
                              NVL(cum_int_bal, 0),
                              'BD',
                              NVL(cum_int_bal, 0),
                              0)),
                   0) Interest_suspence_recoverable
          into w_OBSI.obsi_amount, w_OBSI.is_defered, w_OBSI.is_recoverable
          from tmp_rpt_bal@isfdb
         where fin_year = p_fin_year
           and loc_code = id.brn_code;
        pipe row(w_OBSI);
      end loop;
    
      w_OBSI.product_nature := 'OCR';
      for id in (select *
                   from prms_mbranch m
                  where m.bran_cat_code = 'B'
                    and m.brn_code like p_branch_code) loop
        w_OBSI.loc_code := id.brn_code;
        w_OBSI.loc_name := id.brn_name;
        select nvl(sum(CUR_INTCRGDEF_B), 0) OBSI,
               nvl(SUM(cur_intsusdef_f), 0) Interest_suspence_def,
               nvl(sum(decode(ln_criteria,
                              'SS',
                              NVL(cum_int_bal, 0),
                              'DF',
                              NVL(cum_int_bal, 0),
                              'BD',
                              NVL(cum_int_bal, 0),
                              0)),
                   0) Interest_suspence_recoverable
          into w_OBSI.obsi_amount, w_OBSI.is_defered, w_OBSI.is_recoverable
          from tmp_rpt_bal@OCRDB
         where fin_year = p_fin_year
           and loc_code = id.brn_code;
        pipe row(w_OBSI);
      end loop;
    
      w_OBSI.product_nature := 'GOV';
      for id in (select *
                   from prms_mbranch m
                  where m.bran_cat_code = 'B'
                    and m.brn_code like p_branch_code) loop
        w_OBSI.loc_code := id.brn_code;
        w_OBSI.loc_name := id.brn_name;
        select nvl(sum(CUR_INTCRGDEF_B), 0) OBSI,
               nvl(SUM(CUR_INTSUSDEF_F), 0) Interest_suspence_def,
               nvl(sum(CUR_INTSUSREC_G), 0) Interest_suspence_recoverable
          into w_OBSI.obsi_amount, w_OBSI.is_defered, w_OBSI.is_recoverable
          from tmp_rpt_bal@GOVDB
         where fin_year = p_fin_year
           and loc_code = id.brn_code;
        pipe row(w_OBSI);
      end loop;
    
      w_OBSI.product_nature := 'Manzil';
      for id in (select *
                   from prms_mbranch m
                  where m.bran_cat_code = 'B'
                    and m.brn_code like p_branch_code) loop
        w_OBSI.loc_code := id.brn_code;
        w_OBSI.loc_name := id.brn_name;
        select nvl(sum(b.cum_un_profit_bal), 0) OBSI,
               0 Interest_suspence_def,
               0 Interest_suspence_recoverable
          into w_OBSI.obsi_amount, w_OBSI.is_defered, w_OBSI.is_recoverable
          from yr_end_bal b
         where fin_year = p_fin_year
           and loc_code = id.brn_code;
        pipe row(w_OBSI);
      end loop;
    
    end if;
  
  end fn_obsi;
  function fn_loan_expired_data_new(p_fin_year    in varchar2,
                                    p_branch_code in varchar2)
    return v_expired_loan
    pipelined is
    w_expired_loan expired_loan;
  begin
    /* select m.brn_name
     into w_expired_loan.loc_name
     from prms_mbranch m
    where m.bran_cat_code = 'B'
      and m.brn_code = p_branch_code;*/
    w_expired_loan.product_nature := 'OLD';
    for idx in (SELECT LOC_CODE,
                       LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       INT_RATE,
                       repay_date,
                       loan_period
                  FROM loan_mas@olddb m
                 where m.loc_code like p_branch_code
                   and ADD_MONTHS(m.repay_date, m.loan_period) between
                       '01-jul-' || substr(p_fin_year, 1, 4) and
                       '30-jun-' || substr(p_fin_year, 6, 4)
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'EMI';
    for idx in (SELECT LOC_CODE,
                       LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       INT_RATE,
                       repay_date,
                       loan_period
                  FROM loan_mas@emidb m
                 where m.loc_code like p_branch_code
                   and ADD_MONTHS(m.repay_date, m.loan_period) between
                       '01-jul-' || substr(p_fin_year, 1, 4) and
                       '30-jun-' || substr(p_fin_year, 6, 4)
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      pipe row(w_expired_loan);
    end loop;
  
  end fn_loan_expired_data_new;

  function fn_loan_expired_data(p_fin_year    in varchar2,
                                p_branch_code in varchar2)
    return v_expired_loan
    pipelined is
    w_expired_loan expired_loan;
  begin
    select m.brn_name
      into w_expired_loan.loc_name
      from prms_mbranch m
     where m.bran_cat_code = 'B'
       and m.brn_code = p_branch_code;
    w_expired_loan.product_nature := 'OLD';
    for idx in (SELECT LOC_CODE,
                       LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       INT_RATE,
                       repay_date,
                       loan_period
                  FROM loan_mas@olddb m
                 where m.loc_code = p_branch_code
                   and ADD_MONTHS(m.repay_date, m.loan_period) between
                       '01-jul-' || substr(p_fin_year, 1, 4) and
                       '30-jun-' || substr(p_fin_year, 6, 4)
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.exp_date    := ADD_MONTHS(idx.repay_date,
                                               idx.loan_period);
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'EMI';
    for idx in (SELECT LOC_CODE,
                       LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       INT_RATE,
                       repay_date,
                       loan_period
                  FROM loan_mas@emidb m
                 where m.loc_code = p_branch_code
                   and ADD_MONTHS(m.repay_date, m.loan_period) between
                       '01-jul-' || substr(p_fin_year, 1, 4) and
                       '30-jun-' || substr(p_fin_year, 6, 4)
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.exp_date    := ADD_MONTHS(idx.repay_date,
                                               idx.loan_period);
      pipe row(w_expired_loan);
    end loop;
  
  end fn_loan_expired_data;

  function fn_loan_expired_data_upto(p_fin_year    in varchar2,
                                     p_branch_code in varchar2)
    return v_expired_loan
    pipelined is
    w_expired_loan expired_loan;
  begin
    select m.brn_name
      into w_expired_loan.loc_name
      from prms_mbranch m
     where m.bran_cat_code = 'B'
       and m.brn_code = p_branch_code;
    w_expired_loan.product_nature := 'OLD';
    for idx in (SELECT LOC_CODE,
                       LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       INT_RATE,
                       repay_date,
                       loan_period
                  FROM loan_mas@olddb m
                 where m.loc_code = p_branch_code
                   and ADD_MONTHS(m.repay_date, m.loan_period) <=
                       '30-jun-' || substr(p_fin_year, 6, 4)
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.exp_date    := ADD_MONTHS(idx.repay_date,
                                               idx.loan_period);
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'EMI';
    for idx in (SELECT LOC_CODE,
                       LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       INT_RATE,
                       repay_date,
                       loan_period
                  FROM loan_mas@emidb m
                 where m.loc_code = p_branch_code
                   and ADD_MONTHS(m.repay_date, m.loan_period) <=
                       '30-jun-' || substr(p_fin_year, 6, 4)
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.exp_date    := ADD_MONTHS(idx.repay_date,
                                               idx.loan_period);
      pipe row(w_expired_loan);
    end loop;
  
  end fn_loan_expired_data_upto;

  function fn_loan_AccountList(p_branch_code in varchar2)
    return v_expired_loan
    pipelined is
    w_expired_loan expired_loan;
  begin
    if p_branch_code = '9999' then
      pipe row(w_expired_loan);
    else
      for idx in (select *
                    from (select 'OLD' Nature,
                                 m.loc_code,
                                 m.loan_code,
                                 m.name1
                            from loan_mas@olddb m
                           where m.loc_code like p_branch_code
                             and m.loan_active = 'Y'
                          union
                          select 'EMI', m.loc_code, m.loan_code, m.name1
                            from loan_mas@emidb m
                           where m.loc_code like p_branch_code
                             and m.loan_active = 'Y'
                          union
                          select 'OCR', m.loc_code, m.loan_code, m.name1
                            from loan_mas@ocrdb m
                           where m.loc_code like p_branch_code
                             and m.loan_active = 'Y'
                          union
                          select 'ISF', m.loc_code, m.loan_code, m.name1
                            from loan_mas@isfdb m
                           where m.loc_code like p_branch_code
                             and m.loan_active = 'Y'
                          union
                          select 'GOV', m.loc_code, m.loan_code, m.name1
                            from loan_mas@govdb m
                           where m.loc_code like p_branch_code
                             and m.loan_active = 'Y')
                   order by loc_code) loop
        w_expired_loan.product_nature := idx.nature;
        w_expired_loan.LOC_CODE       := idx.loc_code;
        w_expired_loan.LOAN_CODE      := idx.LOAN_CODE;
        w_expired_loan.NAME1          := idx.NAME1;
        pipe row(w_expired_loan);
      end loop;
    end if;
  
  end fn_loan_AccountList;

  function fn_activeLoan_withCredit_bal(p_fin_year    in varchar2,
                                        p_branch_code in varchar2)
    return v_expired_loan
    pipelined is
    w_expired_loan expired_loan;
    v_branch       varchar2(10) := '';
  begin
    select m.brn_name
      into w_expired_loan.loc_name
      from prms_mbranch m
     where m.brn_code = p_branch_code;
  
    if p_branch_code = '9999' then
      v_branch := '%%';
    else
      v_branch := p_branch_code;
    end if;
  
    w_expired_loan.product_nature := 'OLD';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@olddb m
                  join tmp_rpt_bal@olddb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like v_branch
                   and b.cum_prin_bal + b.cum_int_bal < 0
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
    
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'EMI';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@emidb m
                  join tmp_rpt_bal@emidb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like v_branch
                   and b.cum_prin_bal + b.cum_int_bal < 0
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
    
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'ISF';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@isfdb m
                  join tmp_rpt_bal@isfdb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like v_branch
                   and b.cum_prin_bal + b.cum_int_bal < 0
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
    
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'OCR';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@ocrdb m
                  join tmp_rpt_bal@ocrdb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like v_branch
                   and b.cum_prin_bal + b.cum_int_bal < 0
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
    
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'GOV';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@govdb m
                  join tmp_rpt_bal@govdb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like v_branch
                   and b.cum_prin_bal + b.cum_int_bal < 0
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
    
      pipe row(w_expired_loan);
    end loop;
  
  end fn_activeLoan_withCredit_bal;

  function fn_activeLoan_withDebit_bal(p_fin_year    in varchar2,
                                       p_branch_code in varchar2)
    return v_expired_loan
    pipelined is
    w_expired_loan expired_loan;
    v_branch       varchar2(10) := '';
  begin
    select m.brn_name
      into w_expired_loan.loc_name
      from prms_mbranch m
     where m.brn_code = p_branch_code;
  
    if p_branch_code = '9999' then
      v_branch := '%%';
    else
      v_branch := p_branch_code;
    end if;
  
    w_expired_loan.product_nature := 'OLD';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@olddb m
                  join tmp_rpt_bal@olddb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like v_branch
                   and b.cum_prin_bal + b.cum_int_bal > 0
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
    
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'EMI';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@emidb m
                  join tmp_rpt_bal@emidb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like v_branch
                   and b.cum_prin_bal + b.cum_int_bal > 0
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
    
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'ISF';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@isfdb m
                  join tmp_rpt_bal@isfdb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like v_branch
                   and b.cum_prin_bal + b.cum_int_bal > 0
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
    
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'OCR';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@ocrdb m
                  join tmp_rpt_bal@ocrdb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like v_branch
                   and b.cum_prin_bal + b.cum_int_bal > 0
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
    
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'GOV';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@govdb m
                  join tmp_rpt_bal@govdb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like v_branch
                   and b.cum_prin_bal + b.cum_int_bal > 0
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
    
      pipe row(w_expired_loan);
    end loop;
  
  end fn_activeLoan_withDebit_bal;

  function fn_activeLoan_withZero_bal(p_fin_year    in varchar2,
                                      p_branch_code in varchar2)
    return v_expired_loan
    pipelined is
    w_expired_loan expired_loan;
    v_branch       varchar2(10) := '';
  begin
    select m.brn_name
      into w_expired_loan.loc_name
      from prms_mbranch m
     where m.brn_code = p_branch_code;
  
    if p_branch_code = '9999' then
      v_branch := '%%';
    else
      v_branch := p_branch_code;
    end if;
  
    w_expired_loan.product_nature := 'OLD';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@olddb m
                  join tmp_rpt_bal@olddb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like v_branch
                   and b.cum_prin_bal + b.cum_int_bal = 0
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
    
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'EMI';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@emidb m
                  join tmp_rpt_bal@emidb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like v_branch
                   and b.cum_prin_bal + b.cum_int_bal = 0
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
    
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'ISF';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@isfdb m
                  join tmp_rpt_bal@isfdb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like v_branch
                   and b.cum_prin_bal + b.cum_int_bal = 0
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
    
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'OCR';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@ocrdb m
                  join tmp_rpt_bal@ocrdb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like v_branch
                   and b.cum_prin_bal + b.cum_int_bal = 0
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
    
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'GOV';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@govdb m
                  join tmp_rpt_bal@govdb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like v_branch
                   and b.cum_prin_bal + b.cum_int_bal = 0
                   and m.loan_active = 'Y') loop
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
    
      pipe row(w_expired_loan);
    end loop;
  
  end fn_activeLoan_withZero_bal;
  function fn_overdueLoan_data(p_fin_year    in varchar2,
                               p_branch_code in varchar2,
                               p_amount      in varchar2,
                               param         in varchar2)
    return v_overdue_loan
    pipelined is
    w_overdue_loan overdue_loan;
    v_inst         number := 1;
  begin
  
    /* select m.brn_name
     into w_overdue_loan.loc_name
     from prms_mbranch m
    where m.bran_cat_code = 'B'
      and m.brn_code = p_branch_code;*/
    w_overdue_loan.product_nature := 'OLD';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       cell_no,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_inst_ov + b.cum_int_inst_ov overdue,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.prin_inst + b.int_inst total_inst,
                       ((b.cum_prin_inst_ov + b.cum_int_inst_ov) / case
                         when b.prin_inst + b.int_inst > 0 then
                          b.prin_inst + b.int_inst
                         else
                          1
                       end) inst_due,
                       b.LN_CRITERIA
                  from loan_mas@olddb m
                  join tmp_rpt_bal@olddb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like p_branch_code
                   and m.loan_active = 'Y'
                   and ((b.cum_prin_inst_ov + b.cum_int_inst_ov) >=
                       to_number(p_amount) and param = '1')
                    or (((b.cum_prin_inst_ov + b.cum_int_inst_ov) / case
                         when b.prin_inst + b.int_inst > 0 then
                          b.prin_inst + b.int_inst
                         else
                          1
                       end) >= to_number(p_amount) and param = '2')) loop
    
      if idx.ln_criteria <> 'UC' then
        select nvl(sum(fur_prin_fall_due + fur_int_fall_due), 0)
          into w_overdue_loan.falldue
          from yr_end_bal@olddb b
         where fin_year = '2020-2021'
           and b.repay_date is not null
           and ln_criteria <> 'UC'
           and loan_code = idx.LOAN_CODE
           and loc_code = idx.loc_code;
      end if;
      w_overdue_loan.LOC_CODE    := idx.loc_code;
      w_overdue_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_overdue_loan.NAME1       := idx.NAME1;
      w_overdue_loan.cell_no     := idx.cell_no;
      w_overdue_loan.SANC_DATE   := idx.SANC_DATE;
      w_overdue_loan.SANC_AMT    := idx.SANC_AMT;
      w_overdue_loan.INT_RATE    := idx.INT_RATE;
      w_overdue_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_overdue_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_overdue_loan.ln_criteria := idx.LN_CRITERIA;
      w_overdue_loan.balance     := idx.total_bal;
      w_overdue_loan.overdue     := idx.overdue;
      w_overdue_loan.total_inst  := idx.total_inst;
      w_overdue_loan.inst_due    := idx.inst_due;
      select sum(nvl(k.pay_amt, 0))
        into w_overdue_loan.recovery
      
        from tmp_receipt@olddb k
       where k.ln_type_bk = substr(idx.loan_code, 1, 1)
         and k.loan_acc = substr(idx.loan_code, 2, 8)
         and k.loc_code = idx.loc_code
         and k.period like '%-21-22';
      dbms_output.put_line(p_amount);
      pipe row(w_overdue_loan);
    end loop;
  
    w_overdue_loan.product_nature := 'EMI';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       cell_no,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_inst_ov + b.cum_n_int_inst_ov overdue,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.prin_inst + b.int_inst total_inst,
                       ((b.cum_prin_inst_ov + b.cum_int_inst_ov) / case
                         when b.prin_inst + b.int_inst > 0 then
                          b.prin_inst + b.int_inst
                         else
                          1
                       end) inst_due,
                       b.LN_CRITERIA
                  from loan_mas@emidb m
                  join tmp_rpt_bal@emidb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like p_branch_code
                   and m.loan_active = 'Y'
                   and ((b.cum_prin_inst_ov + b.cum_int_inst_ov) >=
                       to_number(p_amount) and param = '1')
                    or (((b.cum_prin_inst_ov + b.cum_int_inst_ov) / case
                         when b.prin_inst + b.int_inst > 0 then
                          b.prin_inst + b.int_inst
                         else
                          1
                       end) >= to_number(p_amount) and param = '2')) loop
    
      if idx.ln_criteria <> 'UC' then
        select nvl(sum(fur_prin_fall_due + fur_int_fall_due), 0)
          into w_overdue_loan.falldue
          from yr_end_bal@emidb b
         where fin_year = '2020-2021'
           and b.repay_date is not null
           and ln_criteria <> 'UC'
           and loan_code = idx.LOAN_CODE
           and loc_code = idx.loc_code;
      end if;
    
      w_overdue_loan.LOC_CODE    := idx.loc_code;
      w_overdue_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_overdue_loan.NAME1       := idx.NAME1;
      w_overdue_loan.cell_no     := idx.cell_no;
      w_overdue_loan.SANC_DATE   := idx.SANC_DATE;
      w_overdue_loan.SANC_AMT    := idx.SANC_AMT;
      w_overdue_loan.INT_RATE    := idx.INT_RATE;
      w_overdue_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_overdue_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_overdue_loan.ln_criteria := idx.LN_CRITERIA;
      w_overdue_loan.balance     := idx.total_bal;
      w_overdue_loan.overdue     := idx.overdue;
      w_overdue_loan.total_inst  := idx.total_inst;
      w_overdue_loan.inst_due    := idx.inst_due;
      select sum(nvl(k.pay_amt, 0))
        into w_overdue_loan.recovery
        from tmp_receipt@emidb k
       where k.ln_type_bk = substr(idx.loan_code, 1, 1)
         and k.loan_acc = substr(idx.loan_code, 2, 8)
         and k.loc_code = idx.loc_code
         and k.period like '%-21-22';
      pipe row(w_overdue_loan);
    
    end loop;
  
    w_overdue_loan.product_nature := 'ISF';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       cell_no,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_inst_ov + b.cum_n_int_inst_ov overdue,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.prin_inst + b.int_inst total_inst,
                       ((b.cum_prin_inst_ov + b.cum_int_inst_ov) / case
                         when b.prin_inst + b.int_inst > 0 then
                          b.prin_inst + b.int_inst
                         else
                          1
                       end) inst_due,
                       b.LN_CRITERIA
                  from loan_mas@isfdb m
                  join tmp_rpt_bal@isfdb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like p_branch_code
                   and m.loan_active = 'Y'
                   and ((b.cum_prin_inst_ov + b.cum_int_inst_ov) >=
                       to_number(p_amount) and param = '1')
                    or (((b.cum_prin_inst_ov + b.cum_int_inst_ov) / case
                         when b.prin_inst + b.int_inst > 0 then
                          b.prin_inst + b.int_inst
                         else
                          1
                       end) >= to_number(p_amount) and param = '2')) loop
      if idx.ln_criteria <> 'UC' then
        select nvl(sum(fur_prin_fall_due + fur_int_fall_due), 0)
          into w_overdue_loan.falldue
          from yr_end_bal@isfdb b
         where fin_year = '2020-2021'
           and b.repay_date is not null
           and ln_criteria <> 'UC'
           and loan_code = idx.LOAN_CODE
           and loc_code = idx.loc_code;
      end if;
      w_overdue_loan.LOC_CODE    := idx.loc_code;
      w_overdue_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_overdue_loan.NAME1       := idx.NAME1;
      w_overdue_loan.cell_no     := idx.cell_no;
      w_overdue_loan.SANC_DATE   := idx.SANC_DATE;
      w_overdue_loan.SANC_AMT    := idx.SANC_AMT;
      w_overdue_loan.INT_RATE    := idx.INT_RATE;
      w_overdue_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_overdue_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_overdue_loan.ln_criteria := idx.LN_CRITERIA;
      w_overdue_loan.balance     := idx.total_bal;
      w_overdue_loan.overdue     := idx.overdue;
      w_overdue_loan.total_inst  := idx.total_inst;
      w_overdue_loan.inst_due    := idx.inst_due;
      select sum(nvl(k.pay_amt, 0))
        into w_overdue_loan.recovery
        from tmp_receipt@isfdb k
       where k.ln_type_bk = substr(idx.loan_code, 1, 1)
         and k.loan_acc = substr(idx.loan_code, 2, 8)
         and k.loc_code = idx.loc_code
         and k.period like '%-21-22';
    
      pipe row(w_overdue_loan);
    end loop;
  
    w_overdue_loan.product_nature := 'OCR';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       cell_no,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_inst_ov + b.cum_n_int_inst_ov overdue,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.prin_inst + b.int_inst total_inst,
                       ((b.cum_prin_inst_ov + b.cum_int_inst_ov) / case
                         when b.prin_inst + b.int_inst > 0 then
                          b.prin_inst + b.int_inst
                         else
                          1
                       end) inst_due,
                       b.LN_CRITERIA
                  from loan_mas@ocrdb m
                  join tmp_rpt_bal@ocrdb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like p_branch_code
                   and m.loan_active = 'Y'
                   and ((b.cum_prin_inst_ov + b.cum_int_inst_ov) >=
                       to_number(p_amount) and param = '1')
                    or (((b.cum_prin_inst_ov + b.cum_int_inst_ov) / case
                         when b.prin_inst + b.int_inst > 0 then
                          b.prin_inst + b.int_inst
                         else
                          1
                       end) >= to_number(p_amount) and param = '2')) loop
      if idx.ln_criteria <> 'UC' then
        select nvl(sum(fur_prin_fall_due + fur_int_fall_due), 0)
          into w_overdue_loan.falldue
          from yr_end_bal@ocrdb b
         where fin_year = '2020-2021'
           and b.repay_date is not null
           and ln_criteria <> 'UC'
           and loan_code = idx.LOAN_CODE
           and loc_code = idx.loc_code;
      end if;
      w_overdue_loan.LOC_CODE    := idx.loc_code;
      w_overdue_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_overdue_loan.NAME1       := idx.NAME1;
      w_overdue_loan.cell_no     := idx.cell_no;
      w_overdue_loan.SANC_DATE   := idx.SANC_DATE;
      w_overdue_loan.SANC_AMT    := idx.SANC_AMT;
      w_overdue_loan.INT_RATE    := idx.INT_RATE;
      w_overdue_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_overdue_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_overdue_loan.ln_criteria := idx.LN_CRITERIA;
      w_overdue_loan.balance     := idx.total_bal;
      w_overdue_loan.overdue     := idx.overdue;
      w_overdue_loan.total_inst  := idx.total_inst;
      w_overdue_loan.inst_due    := idx.inst_due;
      select sum(nvl(k.pay_amt, 0))
        into w_overdue_loan.recovery
        from tmp_receipt@ocrdb k
       where k.ln_type_bk = substr(idx.loan_code, 1, 1)
         and k.loan_acc = substr(idx.loan_code, 2, 8)
         and k.loc_code = idx.loc_code
         and k.period like '%-21-22';
    
      pipe row(w_overdue_loan);
    end loop;
  
    w_overdue_loan.product_nature := 'GOV';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       cell_no,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_inst_ov + b.cum_n_int_inst_ov overdue,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.prin_inst + b.int_inst total_inst,
                       ((b.cum_prin_inst_ov + b.cum_int_inst_ov) / case
                         when b.prin_inst + b.int_inst > 0 then
                          b.prin_inst + b.int_inst
                         else
                          1
                       end) inst_due,
                       b.LN_CRITERIA
                  from loan_mas@govdb m
                  join tmp_rpt_bal@govdb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like p_branch_code
                   and m.loan_active = 'Y'
                   and ((b.cum_prin_inst_ov + b.cum_int_inst_ov) >=
                       to_number(p_amount) and param = '1')
                    or (((b.cum_prin_inst_ov + b.cum_int_inst_ov) / case
                         when b.prin_inst + b.int_inst > 0 then
                          b.prin_inst + b.int_inst
                         else
                          1
                       end) >= to_number(p_amount) and param = '2')) loop
      if idx.ln_criteria <> 'UC' then
        select nvl(sum(fur_prin_fall_due + fur_int_fall_due), 0)
          into w_overdue_loan.falldue
          from yr_end_bal@govdb b
         where fin_year = '2020-2021'
           and b.repay_date is not null
           and ln_criteria <> 'UC'
           and loan_code = idx.LOAN_CODE
           and loc_code = idx.loc_code;
      end if;
      w_overdue_loan.LOC_CODE    := idx.loc_code;
      w_overdue_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_overdue_loan.NAME1       := idx.NAME1;
      w_overdue_loan.cell_no     := idx.cell_no;
      w_overdue_loan.SANC_DATE   := idx.SANC_DATE;
      w_overdue_loan.SANC_AMT    := idx.SANC_AMT;
      w_overdue_loan.INT_RATE    := idx.INT_RATE;
      w_overdue_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_overdue_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_overdue_loan.ln_criteria := idx.LN_CRITERIA;
      w_overdue_loan.balance     := idx.total_bal;
      w_overdue_loan.overdue     := idx.overdue;
      w_overdue_loan.total_inst  := idx.total_inst;
      w_overdue_loan.inst_due    := idx.inst_due;
      select sum(nvl(k.pay_amt, 0))
        into w_overdue_loan.recovery
        from tmp_receipt@govdb k
       where k.ln_type_bk = substr(idx.loan_code, 1, 1)
         and k.loan_acc = substr(idx.loan_code, 2, 8)
         and k.loc_code = idx.loc_code
         and k.period like '%-21-22';
    
      pipe row(w_overdue_loan);
    end loop;
  
  end fn_overdueLoan_data;

  function fn_activeLoan_data(p_fin_year    in varchar2,
                              p_branch_code in varchar2)
    return v_expired_loan
    pipelined is
    w_expired_loan expired_loan;
  begin
    /* select m.brn_name
     into w_expired_loan.loc_name
     from prms_mbranch m
    where m.bran_cat_code = 'B'
      and m.brn_code = p_branch_code;*/
    w_expired_loan.product_nature := 'OLD';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_inst_ov + b.cum_int_inst_ov overdue,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@olddb m
                  join tmp_rpt_bal@olddb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like p_branch_code
                   and m.loan_active = 'Y') loop
    
      if idx.ln_criteria <> 'UC' then
        select nvl(sum(fur_prin_fall_due + fur_int_fall_due), 0)
          into w_expired_loan.falldue
          from yr_end_bal@olddb b
         where fin_year = '2020-2021'
           and b.repay_date is not null
           and ln_criteria <> 'UC'
           and loan_code = idx.LOAN_CODE
           and loc_code = idx.loc_code;
      end if;
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
      w_expired_loan.overdue     := idx.overdue;
      select sum(nvl(k.pay_amt, 0))
        into w_expired_loan.recovery
        from tmp_receipt@olddb k
       where k.ln_type_bk = substr(idx.loan_code, 1, 1)
         and k.loan_acc = substr(idx.loan_code, 2, 8)
         and k.loc_code = idx.loc_code
         and k.period like '%-21-22';
    
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'EMI';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_inst_ov + b.cum_n_int_inst_ov overdue,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@emidb m
                  join tmp_rpt_bal@emidb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like p_branch_code
                   and m.loan_active = 'Y') loop
    
      if idx.ln_criteria <> 'UC' then
        select nvl(sum(fur_prin_fall_due + fur_int_fall_due), 0)
          into w_expired_loan.falldue
          from yr_end_bal@emidb b
         where fin_year = '2020-2021'
           and b.repay_date is not null
           and ln_criteria <> 'UC'
           and loan_code = idx.LOAN_CODE
           and loc_code = idx.loc_code;
      end if;
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
      w_expired_loan.overdue     := idx.overdue;
    
      select sum(nvl(k.pay_amt, 0))
        into w_expired_loan.recovery
        from tmp_receipt@emidb k
       where k.ln_type_bk = substr(idx.loan_code, 1, 1)
         and k.loan_acc = substr(idx.loan_code, 2, 8)
         and k.loc_code = idx.loc_code
         and k.period like '%-21-22';
      pipe row(w_expired_loan);
    
    end loop;
  
    w_expired_loan.product_nature := 'ISF';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_inst_ov + b.cum_n_int_inst_ov overdue,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@isfdb m
                  join tmp_rpt_bal@isfdb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like p_branch_code
                   and m.loan_active = 'Y') loop
      if idx.ln_criteria <> 'UC' then
        select nvl(sum(fur_prin_fall_due + fur_int_fall_due), 0)
          into w_expired_loan.falldue
          from yr_end_bal@isfdb b
         where fin_year = '2020-2021'
           and b.repay_date is not null
           and ln_criteria <> 'UC'
           and loan_code = idx.LOAN_CODE
           and loc_code = idx.loc_code;
      end if;
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
      w_expired_loan.overdue     := idx.overdue;
    
      select sum(nvl(k.pay_amt, 0))
        into w_expired_loan.recovery
        from tmp_receipt@isfdb k
       where k.ln_type_bk = substr(idx.loan_code, 1, 1)
         and k.loan_acc = substr(idx.loan_code, 2, 8)
         and k.loc_code = idx.loc_code
         and k.period like '%-21-22';
    
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'OCR';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_inst_ov + b.cum_n_int_inst_ov overdue,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@ocrdb m
                  join tmp_rpt_bal@ocrdb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like p_branch_code
                   and m.loan_active = 'Y') loop
      if idx.ln_criteria <> 'UC' then
        select nvl(sum(fur_prin_fall_due + fur_int_fall_due), 0)
          into w_expired_loan.falldue
          from yr_end_bal@ocrdb b
         where fin_year = '2020-2021'
           and b.repay_date is not null
           and ln_criteria <> 'UC'
           and loan_code = idx.LOAN_CODE
           and loc_code = idx.loc_code;
      end if;
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
      w_expired_loan.overdue     := idx.overdue;
    
      select sum(nvl(k.pay_amt, 0))
        into w_expired_loan.recovery
        from tmp_receipt@ocrdb k
       where k.ln_type_bk = substr(idx.loan_code, 1, 1)
         and k.loan_acc = substr(idx.loan_code, 2, 8)
         and k.loc_code = idx.loc_code
         and k.period like '%-21-22';
    
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'GOV';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_inst_ov + b.cum_n_int_inst_ov overdue,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@govdb m
                  join tmp_rpt_bal@govdb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like p_branch_code
                   and m.loan_active = 'Y') loop
      if idx.ln_criteria <> 'UC' then
        select nvl(sum(fur_prin_fall_due + fur_int_fall_due), 0)
          into w_expired_loan.falldue
          from yr_end_bal@govdb b
         where fin_year = '2020-2021'
           and b.repay_date is not null
           and ln_criteria <> 'UC'
           and loan_code = idx.LOAN_CODE
           and loc_code = idx.loc_code;
      end if;
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
      w_expired_loan.overdue     := idx.overdue;
    
      select sum(nvl(k.pay_amt, 0))
        into w_expired_loan.recovery
        from tmp_receipt@govdb k
       where k.ln_type_bk = substr(idx.loan_code, 1, 1)
         and k.loan_acc = substr(idx.loan_code, 2, 8)
         and k.loc_code = idx.loc_code
         and k.period like '%-21-22';
    
      pipe row(w_expired_loan);
    end loop;
  
  end fn_activeLoan_data;

  function fn_activeLoan_data_previous(p_fin_year    in varchar2,
                                       p_branch_code in varchar2)
    return v_expired_loan
    pipelined is
    w_expired_loan expired_loan;
  begin
    /* select m.brn_name
     into w_expired_loan.loc_name
     from prms_mbranch m
    where m.bran_cat_code = 'B'
      and m.brn_code = p_branch_code;*/
    w_expired_loan.product_nature := 'OLD';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_inst_ov + b.cum_n_int_inst_ov overdue,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@olddb m
                  join tmp_rpt_bal@olddb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like p_branch_code
                   and m.loan_active = 'Y') loop
    
      if idx.ln_criteria <> 'UC' then
        select nvl(sum(fur_prin_fall_due + fur_int_fall_due), 0)
          into w_expired_loan.falldue
          from yr_end_bal@olddb b
         where fin_year = '2020-2021'
           and b.repay_date is not null
              -- and ln_criteria <> 'UC'
           and loan_code = idx.LOAN_CODE
           and loc_code = idx.loc_code;
      end if;
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
      w_expired_loan.overdue     := idx.overdue;
    
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'EMI';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_inst_ov + b.cum_n_int_inst_ov overdue,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@emidb m
                  join tmp_rpt_bal@emidb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like p_branch_code
                   and m.loan_active = 'Y') loop
    
      if idx.ln_criteria <> 'UC' then
        select nvl(sum(fur_prin_fall_due + fur_int_fall_due), 0)
          into w_expired_loan.falldue
          from yr_end_bal@emidb b
         where fin_year = '2020-2021'
           and b.repay_date is not null
              --  and ln_criteria <> 'UC'
           and loan_code = idx.LOAN_CODE
           and loc_code = idx.loc_code;
      end if;
    
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
      w_expired_loan.overdue     := idx.overdue;
    
    end loop;
  
    w_expired_loan.product_nature := 'ISF';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_inst_ov + b.cum_n_int_inst_ov overdue,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@isfdb m
                  join tmp_rpt_bal@isfdb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like p_branch_code
                   and m.loan_active = 'Y') loop
      if idx.ln_criteria <> 'UC' then
        select nvl(sum(fur_prin_fall_due + fur_int_fall_due), 0)
          into w_expired_loan.falldue
          from yr_end_bal@isfdb b
         where fin_year = '2020-2021'
           and b.repay_date is not null
              --  and ln_criteria <> 'UC'
           and loan_code = idx.LOAN_CODE
           and loc_code = idx.loc_code;
      end if;
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
      w_expired_loan.overdue     := idx.overdue;
    
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'OCR';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_inst_ov + b.cum_n_int_inst_ov overdue,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@ocrdb m
                  join tmp_rpt_bal@ocrdb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like p_branch_code
                   and m.loan_active = 'Y') loop
      if idx.ln_criteria <> 'UC' then
        select nvl(sum(fur_prin_fall_due + fur_int_fall_due), 0)
          into w_expired_loan.falldue
          from yr_end_bal@ocrdb b
         where fin_year = '2020-2021'
           and b.repay_date is not null
              -- and ln_criteria <> 'UC'
           and loan_code = idx.LOAN_CODE
           and loc_code = idx.loc_code;
      end if;
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
      w_expired_loan.overdue     := idx.overdue;
    
      pipe row(w_expired_loan);
    end loop;
  
    w_expired_loan.product_nature := 'GOV';
    for idx in (SELECT m.LOC_CODE,
                       m.LOAN_CODE,
                       NAME1,
                       SANC_DATE,
                       SANC_AMT,
                       m.INT_RATE,
                       m.repay_date,
                       loan_period,
                       b.cum_prin_inst_ov + b.cum_n_int_inst_ov overdue,
                       b.cum_prin_bal + b.cum_int_bal total_bal,
                       b.LN_CRITERIA
                  from loan_mas@govdb m
                  join tmp_rpt_bal@govdb b
                    on (m.loc_code = b.loc_code and
                       m.loan_code = b.loan_code)
                 where m.loc_code like p_branch_code
                   and m.loan_active = 'Y') loop
      if idx.ln_criteria <> 'UC' then
        select nvl(sum(fur_prin_fall_due + fur_int_fall_due), 0)
          into w_expired_loan.falldue
          from yr_end_bal@govdb b
         where fin_year = '2020-2021'
           and b.repay_date is not null
              -- and ln_criteria <> 'UC'
           and loan_code = idx.LOAN_CODE
           and loc_code = idx.loc_code;
      end if;
      w_expired_loan.LOC_CODE    := idx.loc_code;
      w_expired_loan.LOAN_CODE   := idx.LOAN_CODE;
      w_expired_loan.NAME1       := idx.NAME1;
      w_expired_loan.SANC_DATE   := idx.SANC_DATE;
      w_expired_loan.SANC_AMT    := idx.SANC_AMT;
      w_expired_loan.INT_RATE    := idx.INT_RATE;
      w_expired_loan.REPAY_DATE  := idx.REPAY_DATE;
      w_expired_loan.LOAN_PERIOD := idx.LOAN_PERIOD;
      w_expired_loan.ln_criteria := idx.LN_CRITERIA;
      w_expired_loan.balance     := idx.total_bal;
      w_expired_loan.overdue     := idx.overdue;
    
      pipe row(w_expired_loan);
    end loop;
  
  end fn_activeLoan_data_previous;

  procedure sp_monzil_recovery_data(p_fin_year    in varchar2,
                                    p_branch_code in varchar2,
                                    p_cl_balance  out number,
                                    p_uc_balance  out number,
                                    p_cl_overdue  out number,
                                    p_uc_overdue  out number,
                                    p_cl_falldue  out number,
                                    p_uc_falldue  out number,
                                    p_cl_recovery out number,
                                    p_uc_recovery out number,
                                    p_cl_account  out number,
                                    p_uc_account  out number) is
  begin
    select nvl(sum(b.cum_prin_bal + b.cum_un_profit_bal + b.cum_rent_bal +
                   b.cum_add_rent_bal),
               0)
      into p_uc_balance
      from yr_end_bal b
     where b.fin_year = p_fin_year
       and b.loc_code = p_branch_code
       and b.ln_criteria = 'UC';
  
    select nvl(sum(b.cum_prin_bal + b.cum_un_profit_bal + b.cum_rent_bal +
                   b.cum_add_rent_bal),
               0)
      into p_cl_balance
      from yr_end_bal b
     where b.fin_year = p_fin_year
       and b.loc_code = p_branch_code
       and b.ln_criteria <> 'UC';
  
    select nvl(sum(b.adv_prin + b.adv_un_profit + b.adv_profit_rent +
                   b.adv_add_rent),
               0)
      into p_uc_overdue
      from yr_end_bal b
     where b.fin_year = p_fin_year
       and b.loc_code = p_branch_code
       and b.ln_criteria = 'UC';
  
    select nvl(sum(b.adv_prin + b.adv_un_profit + b.adv_profit_rent +
                   b.adv_add_rent),
               0)
      into p_cl_overdue
      from yr_end_bal b
     where b.fin_year = p_fin_year
       and b.loc_code = p_branch_code
       and b.ln_criteria <> 'UC';
  
    select nvl(sum(b.adv_prin + b.adv_un_profit + b.adv_profit_rent +
                   b.adv_add_rent),
               0)
      into p_uc_overdue
      from yr_end_bal b
     where b.fin_year = p_fin_year
       and b.loc_code = p_branch_code
       and b.ln_criteria = 'UC';
  
    select nvl(sum(b.prin_real + b.un_profit_real + b.profit_rent_real +
                   b.add_rent_real),
               0)
      into p_cl_recovery
      from yr_end_bal b
     where b.fin_year = p_fin_year
       and b.loc_code = p_branch_code
       and b.ln_criteria <> 'UC';
  
    select nvl(sum(b.prin_real + b.un_profit_real + b.profit_rent_real +
                   b.add_rent_real),
               0)
      into p_uc_recovery
      from yr_end_bal b
     where b.fin_year = p_fin_year
       and b.loc_code = p_branch_code
       and b.ln_criteria = 'UC';
  
    select count(*)
      into p_cl_account
      from yr_end_bal b
     where b.fin_year = p_fin_year
       and b.loc_code = p_branch_code
       and b.ln_criteria <> 'UC';
  
    select count(*)
      into p_uc_account
      from yr_end_bal b
     where b.fin_year = p_fin_year
       and b.loc_code = p_branch_code
       and b.ln_criteria = 'UC';
  
    p_cl_falldue := 0;
    p_uc_falldue := 0;
  
  end sp_monzil_recovery_data;

  procedure sp_monzil_recovery_data_slab(p_fin_year    in varchar2,
                                         p_branch_code in varchar2,
                                         prin_balance  out number,
                                         int_balance   out number,
                                         prin_overdue  out number,
                                         int_overdue   out number,
                                         prin_falldue  out number,
                                         int_falldue   out number,
                                         prin_recovery out number,
                                         int_recovery  out number) is
  begin
    select nvl(sum(b.cum_prin_bal), 0)
      into prin_balance
      from yr_end_bal b
     where b.fin_year = p_fin_year
       and b.loc_code = p_branch_code;
  
    select nvl(sum(b.cum_un_profit_bal + b.cum_rent_bal +
                   b.cum_add_rent_bal),
               0)
      into int_balance
      from yr_end_bal b
     where b.fin_year = p_fin_year
       and b.loc_code = p_branch_code;
  
    select nvl(sum(b.adv_prin), 0)
      into prin_overdue
      from yr_end_bal b
     where b.fin_year = p_fin_year
       and b.loc_code = p_branch_code;
  
    select nvl(sum(b.adv_un_profit + b.adv_profit_rent + b.adv_add_rent), 0)
      into int_overdue
      from yr_end_bal b
     where b.fin_year = p_fin_year
       and b.loc_code = p_branch_code;
  
    select nvl(sum(b.prin_real), 0)
      into prin_recovery
      from yr_end_bal b
     where b.fin_year = p_fin_year
       and b.loc_code = p_branch_code;
  
    select nvl(sum(b.un_profit_real + b.profit_rent_real + b.add_rent_real),
               0)
      into int_recovery
      from yr_end_bal b
     where b.fin_year = p_fin_year
       and b.loc_code = p_branch_code;
  
    prin_falldue := 0;
    int_falldue  := 0;
  
  end sp_monzil_recovery_data_slab;

  function fn_loan_recovery_data(p_fin_year    in varchar2,
                                 p_branch_code in varchar2) return v_data
    pipelined is
    w_data rec_data;
  
  begin
    for id in (select *
                 from prms_mbranch m
                where m.bran_cat_code = 'B'
                  and m.brn_code like p_branch_code
                  and m.brn_code not in ('0109', '5006')) loop
      w_data.product_nature := 'OCR';
      w_data.loc_code       := id.brn_code;
      w_data.loc_name       := id.brn_name;
      pkg_lms_report.sp_loan_recovery_data@ocrdb(p_fin_year,
                                                 id.brn_code,
                                                 w_data.cl_balance,
                                                 w_data.uc_balance,
                                                 w_data.cl_overdue,
                                                 w_data.uc_overdue,
                                                 w_data.cl_falldue,
                                                 w_data.uc_falldue,
                                                 w_data.cl_recovery,
                                                 w_data.uc_recovery,
                                                 w_data.cl_account,
                                                 w_data.uc_account);
      pipe row(w_data);
    
    end loop;
  
    for id in (select *
                 from prms_mbranch m
                where m.bran_cat_code = 'B'
                  and m.brn_code like p_branch_code
                  and m.brn_code not in ('0109', '5006')) loop
      w_data.product_nature := 'Manzil';
      w_data.loc_code       := id.brn_code;
      w_data.loc_name       := id.brn_name;
      sp_monzil_recovery_data(p_fin_year,
                              id.brn_code,
                              w_data.cl_balance,
                              w_data.uc_balance,
                              w_data.cl_overdue,
                              w_data.uc_overdue,
                              w_data.cl_falldue,
                              w_data.uc_falldue,
                              w_data.cl_recovery,
                              w_data.uc_recovery,
                              w_data.cl_account,
                              w_data.uc_account);
      pipe row(w_data);
    
    end loop;
  
    for id in (select *
                 from prms_mbranch m
                where m.bran_cat_code = 'B'
                  and m.brn_code like p_branch_code
                  and m.brn_code not in ('0109', '5006')) loop
      w_data.product_nature := 'EMI';
      w_data.loc_code       := id.brn_code;
      w_data.loc_name       := id.brn_name;
      pkg_lms_report.sp_loan_recovery_data@emidb(p_fin_year,
                                                 id.brn_code,
                                                 w_data.cl_balance,
                                                 w_data.uc_balance,
                                                 w_data.cl_overdue,
                                                 w_data.uc_overdue,
                                                 w_data.cl_falldue,
                                                 w_data.uc_falldue,
                                                 w_data.cl_recovery,
                                                 w_data.uc_recovery,
                                                 w_data.cl_account,
                                                 w_data.uc_account);
      pipe row(w_data);
    end loop;
    for id in (select *
                 from prms_mbranch m
                where m.bran_cat_code = 'B'
                  and m.brn_code like p_branch_code
                  and m.brn_code not in ('0109', '5006')) loop
      w_data.product_nature := 'ISF';
      w_data.loc_code       := id.brn_code;
      w_data.loc_name       := id.brn_name;
      pkg_lms_report.sp_loan_recovery_data@isfdb(p_fin_year,
                                                 id.brn_code,
                                                 w_data.cl_balance,
                                                 w_data.uc_balance,
                                                 w_data.cl_overdue,
                                                 w_data.uc_overdue,
                                                 w_data.cl_falldue,
                                                 w_data.uc_falldue,
                                                 w_data.cl_recovery,
                                                 w_data.uc_recovery,
                                                 w_data.cl_account,
                                                 w_data.uc_account);
      pipe row(w_data);
    end loop;
    for id in (select *
                 from prms_mbranch m
                where m.bran_cat_code = 'B'
                  and m.brn_code like p_branch_code
                  and m.brn_code not in ('0109', '5006')) loop
      w_data.product_nature := 'OLD';
      w_data.loc_code       := id.brn_code;
      w_data.loc_name       := id.brn_name;
      pkg_lms_report.sp_loan_recovery_data@olddb(p_fin_year,
                                                 id.brn_code,
                                                 w_data.cl_balance,
                                                 w_data.uc_balance,
                                                 w_data.cl_overdue,
                                                 w_data.uc_overdue,
                                                 w_data.cl_falldue,
                                                 w_data.uc_falldue,
                                                 w_data.cl_recovery,
                                                 w_data.uc_recovery,
                                                 w_data.cl_account,
                                                 w_data.uc_account);
      pipe row(w_data);
    
    end loop;
    for id in (select *
                 from prms_mbranch m
                where m.bran_cat_code = 'B'
                  and m.brn_code like p_branch_code
                  and m.brn_code not in ('0109', '5006')) loop
      w_data.product_nature := 'GOV';
      w_data.loc_code       := id.brn_code;
      w_data.loc_name       := id.brn_name;
      pkg_lms_report.sp_loan_recovery_data@govdb(p_fin_year,
                                                 id.brn_code,
                                                 w_data.cl_balance,
                                                 w_data.uc_balance,
                                                 w_data.cl_overdue,
                                                 w_data.uc_overdue,
                                                 w_data.cl_falldue,
                                                 w_data.uc_falldue,
                                                 w_data.cl_recovery,
                                                 w_data.uc_recovery,
                                                 w_data.cl_account,
                                                 w_data.uc_account);
      pipe row(w_data);
    
    end loop;
  
  end fn_loan_recovery_data;

  function fn_loan_recovery_slab_data(p_fin_year    in varchar2,
                                      p_branch_code in varchar2)
    return v_slab_data
    pipelined is
    w_slab_data slab_data;
  
  begin
    for id in (select *
                 from prms_mbranch m
                where m.bran_cat_code = 'B'
                  and m.brn_code like p_branch_code
                  and m.brn_code not in ('0109', '5006')) loop
      w_slab_data.product_nature := 'OCR';
      w_slab_data.loc_code       := id.brn_code;
      w_slab_data.loc_name       := id.brn_name;
      pkg_lms_report.sp_loan_recovery_Data_slab@ocrdb(p_fin_year,
                                                      id.brn_code,
                                                      w_slab_data.prin_balance,
                                                      w_slab_data.int_balance,
                                                      w_slab_data.prin_overdue,
                                                      w_slab_data.int_overdue,
                                                      w_slab_data.prin_falldue,
                                                      w_slab_data.int_falldue,
                                                      w_slab_data.prin_recovery,
                                                      w_slab_data.int_recovery);
      pipe row(w_slab_data);
    end loop;
  
    for id in (select *
                 from prms_mbranch m
                where m.bran_cat_code = 'B'
                  and m.brn_code like p_branch_code
                  and m.brn_code not in ('0109', '5006')) loop
      w_slab_data.product_nature := 'ISF';
      w_slab_data.loc_code       := id.brn_code;
      w_slab_data.loc_name       := id.brn_name;
      pkg_lms_report.sp_loan_recovery_Data_slab@isfdb(p_fin_year,
                                                      id.brn_code,
                                                      w_slab_data.prin_balance,
                                                      w_slab_data.int_balance,
                                                      w_slab_data.prin_overdue,
                                                      w_slab_data.int_overdue,
                                                      w_slab_data.prin_falldue,
                                                      w_slab_data.int_falldue,
                                                      w_slab_data.prin_recovery,
                                                      w_slab_data.int_recovery);
      pipe row(w_slab_data);
    end loop;
  
    for id in (select *
                 from prms_mbranch m
                where m.bran_cat_code = 'B'
                  and m.brn_code like p_branch_code
                  and m.brn_code not in ('0109', '5006')) loop
      w_slab_data.product_nature := 'EMI';
      w_slab_data.loc_code       := id.brn_code;
      w_slab_data.loc_name       := id.brn_name;
      pkg_lms_report.sp_loan_recovery_Data_slab@emidb(p_fin_year,
                                                      id.brn_code,
                                                      w_slab_data.prin_balance,
                                                      w_slab_data.int_balance,
                                                      w_slab_data.prin_overdue,
                                                      w_slab_data.int_overdue,
                                                      w_slab_data.prin_falldue,
                                                      w_slab_data.int_falldue,
                                                      w_slab_data.prin_recovery,
                                                      w_slab_data.int_recovery);
      pipe row(w_slab_data);
    end loop;
  
    for id in (select *
                 from prms_mbranch m
                where m.bran_cat_code = 'B'
                  and m.brn_code like p_branch_code
                  and m.brn_code not in ('0109', '5006')) loop
      w_slab_data.product_nature := 'GOV';
      w_slab_data.loc_code       := id.brn_code;
      w_slab_data.loc_name       := id.brn_name;
      pkg_lms_report.sp_loan_recovery_Data_slab@govdb(p_fin_year,
                                                      id.brn_code,
                                                      w_slab_data.prin_balance,
                                                      w_slab_data.int_balance,
                                                      w_slab_data.prin_overdue,
                                                      w_slab_data.int_overdue,
                                                      w_slab_data.prin_falldue,
                                                      w_slab_data.int_falldue,
                                                      w_slab_data.prin_recovery,
                                                      w_slab_data.int_recovery);
      pipe row(w_slab_data);
    end loop;
  
    for id in (select *
                 from prms_mbranch m
                where m.bran_cat_code = 'B'
                  and m.brn_code like p_branch_code
                  and m.brn_code not in ('0109', '5006')) loop
      w_slab_data.product_nature := 'OLD';
      w_slab_data.loc_code       := id.brn_code;
      w_slab_data.loc_name       := id.brn_name;
      pkg_lms_report.sp_loan_recovery_Data_slab@olddb(p_fin_year,
                                                      id.brn_code,
                                                      w_slab_data.prin_balance,
                                                      w_slab_data.int_balance,
                                                      w_slab_data.prin_overdue,
                                                      w_slab_data.int_overdue,
                                                      w_slab_data.prin_falldue,
                                                      w_slab_data.int_falldue,
                                                      w_slab_data.prin_recovery,
                                                      w_slab_data.int_recovery);
      pipe row(w_slab_data);
    end loop;
  
    for id in (select *
                 from prms_mbranch m
                where m.bran_cat_code = 'B'
                  and m.brn_code like p_branch_code
                  and m.brn_code not in ('0109', '5006')) loop
      w_slab_data.product_nature := 'Manzil';
      w_slab_data.loc_code       := id.brn_code;
      w_slab_data.loc_name       := id.brn_name;
      sp_monzil_recovery_data_slab(p_fin_year,
                                   id.brn_code,
                                   w_slab_data.prin_balance,
                                   w_slab_data.int_balance,
                                   w_slab_data.prin_overdue,
                                   w_slab_data.int_overdue,
                                   w_slab_data.prin_falldue,
                                   w_slab_data.int_falldue,
                                   w_slab_data.prin_recovery,
                                   w_slab_data.int_recovery);
      pipe row(w_slab_data);
    end loop;
  
  end fn_loan_recovery_slab_data;

  function fn_Collection_beftn(p_fromDate    in date,
                               p_toDate      in date,
                               p_branch_code in varchar2,
                               p_entry_user  in varchar2) return v_Collection
    pipelined is
    w_Collection Collection;
  
  begin
    w_collection.product_nature := 'OCR';
    for idx in (select PERIOD,
                       BANK,
                       LOAN_TYPE,
                       LOAN_ACC,
                       LOAN_CAT,
                       LOC_CODE,
                       MEMO_NO,
                       PAY_DATE,
                       PAY_AMT,
                       ENTRY_USER,
                       ENTRY_DATE,
                       LOAN_PRODUCT,
                       BRANCH_CODE,
                       ACTUAL_LOC_CODE
                  from tmp_receipt@ocrdb d
                 where d.ENTRY_USER = p_entry_user
                   and LOC_CODE like p_branch_code
                   and PAY_DATE between p_fromDate and p_toDate) loop
    
      w_collection.PERIOD          := idx.PERIOD;
      w_collection.BANK            := idx.BANK;
      w_collection.LOAN_TYPE       := idx.LOAN_TYPE;
      w_collection.LOAN_ACC        := idx.LOAN_ACC;
      w_collection.LOAN_CAT        := idx.LOAN_CAT;
      w_collection.LOC_CODE        := idx.LOC_CODE;
      w_collection.MEMO_NO         := idx.MEMO_NO;
      w_collection.PAY_DATE        := idx.PAY_DATE;
      w_collection.PAY_AMT         := idx.PAY_AMT;
      w_collection.ENTRY_USER      := idx.ENTRY_USER;
      w_collection.LOAN_PRODUCT    := idx.LOAN_PRODUCT;
      w_collection.BRANCH_CODE     := idx.BRANCH_CODE;
      w_collection.ACTUAL_LOC_CODE := idx.ACTUAL_LOC_CODE;
      pipe row(w_Collection);
    end loop;
    w_collection.product_nature := 'ISF';
    for idx in (select PERIOD,
                       BANK,
                       LOAN_TYPE,
                       LOAN_ACC,
                       LOAN_CAT,
                       LOC_CODE,
                       MEMO_NO,
                       PAY_DATE,
                       PAY_AMT,
                       ENTRY_USER,
                       ENTRY_DATE,
                       LOAN_PRODUCT,
                       BRANCH_CODE,
                       ACTUAL_LOC_CODE
                  from tmp_receipt@isfdb d
                 where d.ENTRY_USER = p_entry_user
                   and LOC_CODE like p_branch_code
                   and PAY_DATE between p_fromDate and p_toDate) loop
    
      w_collection.PERIOD          := idx.PERIOD;
      w_collection.BANK            := idx.BANK;
      w_collection.LOAN_TYPE       := idx.LOAN_TYPE;
      w_collection.LOAN_ACC        := idx.LOAN_ACC;
      w_collection.LOAN_CAT        := idx.LOAN_CAT;
      w_collection.LOC_CODE        := idx.LOC_CODE;
      w_collection.MEMO_NO         := idx.MEMO_NO;
      w_collection.PAY_DATE        := idx.PAY_DATE;
      w_collection.PAY_AMT         := idx.PAY_AMT;
      w_collection.ENTRY_USER      := idx.ENTRY_USER;
      w_collection.LOAN_PRODUCT    := idx.LOAN_PRODUCT;
      w_collection.BRANCH_CODE     := idx.BRANCH_CODE;
      w_collection.ACTUAL_LOC_CODE := idx.ACTUAL_LOC_CODE;
      pipe row(w_Collection);
    end loop;
    w_collection.product_nature := 'EMI';
    for idx in (select PERIOD,
                       BANK,
                       LOAN_TYPE,
                       LOAN_ACC,
                       LOAN_CAT,
                       LOC_CODE,
                       MEMO_NO,
                       PAY_DATE,
                       PAY_AMT,
                       ENTRY_USER,
                       ENTRY_DATE,
                       LOAN_PRODUCT,
                       BRANCH_CODE,
                       ACTUAL_LOC_CODE
                  from tmp_receipt@emidb d
                 where d.ENTRY_USER = p_entry_user
                   and LOC_CODE like p_branch_code
                   and PAY_DATE between p_fromDate and p_toDate) loop
    
      w_collection.PERIOD          := idx.PERIOD;
      w_collection.BANK            := idx.BANK;
      w_collection.LOAN_TYPE       := idx.LOAN_TYPE;
      w_collection.LOAN_ACC        := idx.LOAN_ACC;
      w_collection.LOAN_CAT        := idx.LOAN_CAT;
      w_collection.LOC_CODE        := idx.LOC_CODE;
      w_collection.MEMO_NO         := idx.MEMO_NO;
      w_collection.PAY_DATE        := idx.PAY_DATE;
      w_collection.PAY_AMT         := idx.PAY_AMT;
      w_collection.ENTRY_USER      := idx.ENTRY_USER;
      w_collection.LOAN_PRODUCT    := idx.LOAN_PRODUCT;
      w_collection.BRANCH_CODE     := idx.BRANCH_CODE;
      w_collection.ACTUAL_LOC_CODE := idx.ACTUAL_LOC_CODE;
      pipe row(w_Collection);
    end loop;
    w_collection.product_nature := 'GOV';
    for idx in (select PERIOD,
                       BANK,
                       LOAN_TYPE,
                       LOAN_ACC,
                       LOAN_CAT,
                       LOC_CODE,
                       MEMO_NO,
                       PAY_DATE,
                       PAY_AMT,
                       ENTRY_USER,
                       ENTRY_DATE,
                       8 LOAN_PRODUCT,
                       BRANCH_CODE,
                       ACTUAL_LOC_CODE
                  from tmp_receipt@govdb d
                 where d.ENTRY_USER = p_entry_user
                   and LOC_CODE like p_branch_code
                   and PAY_DATE between p_fromDate and p_toDate) loop
    
      w_collection.PERIOD          := idx.PERIOD;
      w_collection.BANK            := idx.BANK;
      w_collection.LOAN_TYPE       := idx.LOAN_TYPE;
      w_collection.LOAN_ACC        := idx.LOAN_ACC;
      w_collection.LOAN_CAT        := idx.LOAN_CAT;
      w_collection.LOC_CODE        := idx.LOC_CODE;
      w_collection.MEMO_NO         := idx.MEMO_NO;
      w_collection.PAY_DATE        := idx.PAY_DATE;
      w_collection.PAY_AMT         := idx.PAY_AMT;
      w_collection.ENTRY_USER      := idx.ENTRY_USER;
      w_collection.LOAN_PRODUCT    := idx.LOAN_PRODUCT;
      w_collection.BRANCH_CODE     := idx.BRANCH_CODE;
      w_collection.ACTUAL_LOC_CODE := idx.ACTUAL_LOC_CODE;
      pipe row(w_Collection);
    end loop;
  
    w_collection.product_nature := 'OLD';
    for idx in (select PERIOD,
                       BANK,
                       LOAN_TYPE,
                       LOAN_ACC,
                       LOAN_CAT,
                       LOC_CODE,
                       MEMO_NO,
                       PAY_DATE,
                       PAY_AMT,
                       ENTRY_USER,
                       ENTRY_DATE,
                       8 LOAN_PRODUCT,
                       BRANCH_CODE,
                       ACTUAL_LOC_CODE
                  from tmp_receipt@olddb d
                 where d.ENTRY_USER = p_entry_user
                   and LOC_CODE like p_branch_code
                   and PAY_DATE between p_fromDate and p_toDate) loop
    
      w_collection.PERIOD          := idx.PERIOD;
      w_collection.BANK            := idx.BANK;
      w_collection.LOAN_TYPE       := idx.LOAN_TYPE;
      w_collection.LOAN_ACC        := idx.LOAN_ACC;
      w_collection.LOAN_CAT        := idx.LOAN_CAT;
      w_collection.LOC_CODE        := idx.LOC_CODE;
      w_collection.MEMO_NO         := idx.MEMO_NO;
      w_collection.PAY_DATE        := idx.PAY_DATE;
      w_collection.PAY_AMT         := idx.PAY_AMT;
      w_collection.ENTRY_USER      := idx.ENTRY_USER;
      w_collection.LOAN_PRODUCT    := idx.LOAN_PRODUCT;
      w_collection.BRANCH_CODE     := idx.BRANCH_CODE;
      w_collection.ACTUAL_LOC_CODE := idx.ACTUAL_LOC_CODE;
      pipe row(w_Collection);
    end loop;
  end fn_Collection_beftn;
  function fn_Collection(p_fin_year    in varchar2,
                         p_branch_code in varchar2,
                         p_loan_code   in varchar2) return v_Collection
    pipelined is
    w_Collection Collection;
  
  begin
  
    for idx in (select PERIOD,
                       BANK,
                       LOAN_TYPE,
                       LOAN_ACC,
                       LOAN_CAT,
                       LOC_CODE,
                       MEMO_NO,
                       PAY_DATE,
                       PAY_AMT,
                       ENTRY_USER,
                       ENTRY_DATE,
                       LOAN_PRODUCT,
                       BRANCH_CODE,
                       ACTUAL_LOC_CODE
                  from tmp_receipt@ocrdb d
                 where d.loan_acc = substr(p_loan_code, 2, 8)
                   and
                      
                       decode(ACTUAL_LOC_CODE,
                              '',
                              LOC_CODE,
                              (case
                                when ACTUAL_LOC_CODE <> LOC_CODE then
                                 ACTUAL_LOC_CODE
                                else
                                 LOC_CODE
                              end)) = p_branch_code
                   and d.period like '%-' || substr(p_fin_year, 3, 2) || '-' ||
                       substr(p_fin_year, 8, 2)) loop
    
      w_collection.PERIOD          := idx.PERIOD;
      w_collection.BANK            := idx.BANK;
      w_collection.LOAN_TYPE       := idx.LOAN_TYPE;
      w_collection.LOAN_ACC        := idx.LOAN_ACC;
      w_collection.LOAN_CAT        := idx.LOAN_CAT;
      w_collection.LOC_CODE        := idx.LOC_CODE;
      w_collection.MEMO_NO         := idx.MEMO_NO;
      w_collection.PAY_DATE        := idx.PAY_DATE;
      w_collection.PAY_AMT         := idx.PAY_AMT;
      w_collection.ENTRY_USER      := idx.ENTRY_USER;
      w_collection.LOAN_PRODUCT    := idx.LOAN_PRODUCT;
      w_collection.BRANCH_CODE     := idx.BRANCH_CODE;
      w_collection.ACTUAL_LOC_CODE := idx.ACTUAL_LOC_CODE;
      pipe row(w_Collection);
    end loop;
  
    for idx in (select PERIOD,
                       BANK,
                       LOAN_TYPE,
                       LOAN_ACC,
                       LOAN_CAT,
                       LOC_CODE,
                       MEMO_NO,
                       PAY_DATE,
                       PAY_AMT,
                       ENTRY_USER,
                       ENTRY_DATE,
                       LOAN_PRODUCT,
                       BRANCH_CODE,
                       ACTUAL_LOC_CODE
                  from tmp_receipt@isfdb d
                 where d.loan_acc = substr(p_loan_code, 2, 8)
                   and decode(ACTUAL_LOC_CODE,
                              '',
                              LOC_CODE,
                              (case
                                when ACTUAL_LOC_CODE <> LOC_CODE then
                                 ACTUAL_LOC_CODE
                                else
                                 LOC_CODE
                              end)) = p_branch_code
                   and d.period like '%-' || substr(p_fin_year, 3, 2) || '-' ||
                       substr(p_fin_year, 8, 2)) loop
    
      w_collection.PERIOD          := idx.PERIOD;
      w_collection.BANK            := idx.BANK;
      w_collection.LOAN_TYPE       := idx.LOAN_TYPE;
      w_collection.LOAN_ACC        := idx.LOAN_ACC;
      w_collection.LOAN_CAT        := idx.LOAN_CAT;
      w_collection.LOC_CODE        := idx.LOC_CODE;
      w_collection.MEMO_NO         := idx.MEMO_NO;
      w_collection.PAY_DATE        := idx.PAY_DATE;
      w_collection.PAY_AMT         := idx.PAY_AMT;
      w_collection.ENTRY_USER      := idx.ENTRY_USER;
      w_collection.LOAN_PRODUCT    := idx.LOAN_PRODUCT;
      w_collection.BRANCH_CODE     := idx.BRANCH_CODE;
      w_collection.ACTUAL_LOC_CODE := idx.ACTUAL_LOC_CODE;
      pipe row(w_Collection);
    end loop;
  
    for idx in (select PERIOD,
                       BANK,
                       LOAN_TYPE,
                       LOAN_ACC,
                       LOAN_CAT,
                       LOC_CODE,
                       MEMO_NO,
                       PAY_DATE,
                       PAY_AMT,
                       ENTRY_USER,
                       ENTRY_DATE,
                       LOAN_PRODUCT,
                       BRANCH_CODE,
                       ACTUAL_LOC_CODE
                  from tmp_receipt@emidb d
                 where d.loan_acc = substr(p_loan_code, 2, 8)
                   and decode(ACTUAL_LOC_CODE,
                              '',
                              LOC_CODE,
                              (case
                                when ACTUAL_LOC_CODE <> LOC_CODE then
                                 ACTUAL_LOC_CODE
                                else
                                 LOC_CODE
                              end)) = p_branch_code
                   and d.period like '%-' || substr(p_fin_year, 3, 2) || '-' ||
                       substr(p_fin_year, 8, 2)) loop
    
      w_collection.PERIOD          := idx.PERIOD;
      w_collection.BANK            := idx.BANK;
      w_collection.LOAN_TYPE       := idx.LOAN_TYPE;
      w_collection.LOAN_ACC        := idx.LOAN_ACC;
      w_collection.LOAN_CAT        := idx.LOAN_CAT;
      w_collection.LOC_CODE        := idx.LOC_CODE;
      w_collection.MEMO_NO         := idx.MEMO_NO;
      w_collection.PAY_DATE        := idx.PAY_DATE;
      w_collection.PAY_AMT         := idx.PAY_AMT;
      w_collection.ENTRY_USER      := idx.ENTRY_USER;
      w_collection.LOAN_PRODUCT    := idx.LOAN_PRODUCT;
      w_collection.BRANCH_CODE     := idx.BRANCH_CODE;
      w_collection.ACTUAL_LOC_CODE := idx.ACTUAL_LOC_CODE;
      pipe row(w_Collection);
    end loop;
  
    for idx in (select PERIOD,
                       BANK,
                       LOAN_TYPE,
                       LOAN_ACC,
                       LOAN_CAT,
                       LOC_CODE,
                       MEMO_NO,
                       PAY_DATE,
                       PAY_AMT,
                       ENTRY_USER,
                       ENTRY_DATE,
                       8 LOAN_PRODUCT,
                       BRANCH_CODE,
                       ACTUAL_LOC_CODE
                  from tmp_receipt@govdb d
                 where d.loan_acc = substr(p_loan_code, 2, 8)
                   and decode(ACTUAL_LOC_CODE,
                              '',
                              LOC_CODE,
                              (case
                                when ACTUAL_LOC_CODE <> LOC_CODE then
                                 ACTUAL_LOC_CODE
                                else
                                 LOC_CODE
                              end)) = p_branch_code
                   and d.period like '%-' || substr(p_fin_year, 3, 2) || '-' ||
                       substr(p_fin_year, 8, 2)) loop
    
      w_collection.PERIOD          := idx.PERIOD;
      w_collection.BANK            := idx.BANK;
      w_collection.LOAN_TYPE       := idx.LOAN_TYPE;
      w_collection.LOAN_ACC        := idx.LOAN_ACC;
      w_collection.LOAN_CAT        := idx.LOAN_CAT;
      w_collection.LOC_CODE        := idx.LOC_CODE;
      w_collection.MEMO_NO         := idx.MEMO_NO;
      w_collection.PAY_DATE        := idx.PAY_DATE;
      w_collection.PAY_AMT         := idx.PAY_AMT;
      w_collection.ENTRY_USER      := idx.ENTRY_USER;
      w_collection.LOAN_PRODUCT    := idx.LOAN_PRODUCT;
      w_collection.BRANCH_CODE     := idx.BRANCH_CODE;
      w_collection.ACTUAL_LOC_CODE := idx.ACTUAL_LOC_CODE;
      pipe row(w_Collection);
    end loop;
  
    for idx in (select PERIOD,
                       BANK,
                       LOAN_TYPE,
                       LOAN_ACC,
                       LOAN_CAT,
                       LOC_CODE,
                       MEMO_NO,
                       PAY_DATE,
                       PAY_AMT,
                       ENTRY_USER,
                       ENTRY_DATE,
                       0 LOAN_PRODUCT,
                       BRANCH_CODE,
                       ACTUAL_LOC_CODE
                  from tmp_receipt@olddb d
                 where d.loan_acc = substr(p_loan_code, 2, 8)
                   and decode(ACTUAL_LOC_CODE,
                              '',
                              LOC_CODE,
                              (case
                                when ACTUAL_LOC_CODE <> LOC_CODE then
                                 ACTUAL_LOC_CODE
                                else
                                 LOC_CODE
                              end)) = p_branch_code
                   and d.period like '%-' || substr(p_fin_year, 3, 2) || '-' ||
                       substr(p_fin_year, 8, 2)) loop
    
      w_collection.PERIOD          := idx.PERIOD;
      w_collection.BANK            := idx.BANK;
      w_collection.LOAN_TYPE       := idx.LOAN_TYPE;
      w_collection.LOAN_ACC        := idx.LOAN_ACC;
      w_collection.LOAN_CAT        := idx.LOAN_CAT;
      w_collection.LOC_CODE        := idx.LOC_CODE;
      w_collection.MEMO_NO         := idx.MEMO_NO;
      w_collection.PAY_DATE        := idx.PAY_DATE;
      w_collection.PAY_AMT         := idx.PAY_AMT;
      w_collection.ENTRY_USER      := idx.ENTRY_USER;
      w_collection.LOAN_PRODUCT    := idx.LOAN_PRODUCT;
      w_collection.BRANCH_CODE     := idx.BRANCH_CODE;
      w_collection.ACTUAL_LOC_CODE := idx.ACTUAL_LOC_CODE;
      pipe row(w_Collection);
    end loop;
  end fn_Collection;

  function fn_get_personal_ledger_stmt(p_loc_code    in varchar2,
                                       p_loan_code   in varchar2,
                                       p_fin_year    in varchar2,
                                       p_report_type in varchar2)
    return V_Ledger
    pipelined is
    w_Ledger        Ledger;
    v_disburse_amt  number(18, 6) := 0;
    v_disburse_amt1 number(18, 6) := 0;
  begin
    select LOAN_CODE,
           LOAN_RESC,
           LEGAL_ACT,
           LOC_CODE,
           SANC_DATE,
           SANC_AMT,
           PRIN_INST,
           INT_INST,
           PRIN_INST + INT_INST,
           REPAY_DATE,
           INT_RATE,
           NAME1 || NAME2 Name,
           M_ADD1 || M_ADD2 || M_ADD3 Address,
           LOAN_PERIOD,
           PRL_OR_LPR_DATE,
           GS_PERIOD_MONTH,
           GS_INT_AMT,
           GS_INT_RATE,
           decode(REFIX_NO,
                  '',
                  '',
                  'Refix No:' || REFIX_NO || ', Start Date: ' ||
                  to_char(REFIX_START, 'DD/MM/YYYY') || ',Int. Rate: ' ||
                  REFIX_INT_RATE || ', Prin Inst:' || REFIX_PRIN_INST ||
                  ', Int Inst:' || REFIX_INT_INST)
      into w_Ledger.LOAN_CODE,
           w_Ledger.LOAN_RESC,
           w_Ledger.LEGAL_ACT,
           w_Ledger.LOC_CODE,
           w_Ledger.SANC_DATE,
           w_Ledger.SANC_AMT,
           w_Ledger.PRIN_INST,
           w_Ledger.INT_INST,
           w_Ledger.total_INST,
           w_Ledger.REPAY_DATE,
           w_Ledger.INT_RATE,
           w_Ledger.NAME,
           w_Ledger.ADDRESS,
           w_Ledger.LOAN_PERIOD,
           w_Ledger.PRL_OR_LPR_DATE,
           w_Ledger.gracePeriod,
           w_Ledger.int_amt_by_gov,
           w_Ledger.int_rate_by_gov,
           w_Ledger.Refix_description
      from loan_mas@govdb b
     where b.loc_code = p_loc_code
       and b.loan_code = p_loan_code;
  
    if p_report_type = 'F' then
    
      begin
        select 0,
               'BF',
               CUM_PRIN_BAL,
               CUM_INT_BAL,
               CUM_PRIN_INST_OV * (-1),
               CUM_INT_INST_OV * (-1),
               (CUM_PRIN_INST_OV + CUM_INT_INST_OV) * (-1) Total,
               CUM_DISB_AMT
          into w_Ledger.Serial,
               w_Ledger.month,
               w_Ledger.ADJ_PRIN_BAL,
               w_Ledger.ADJ_INT_BAL,
               w_Ledger.PRIN_INST_OV,
               w_Ledger.INT_INST_OV,
               w_Ledger.TOTAL,
               v_disburse_amt
        
          from yr_end_bal@govdb b
         where b.loan_code = p_loan_code
           and b.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
               SUBSTR(p_fin_year, 1, 4)
           and loc_code = p_loc_code;
      
        select sum(disb_amt)
          into v_disburse_amt1
          from disburse@govdb k
         where k.loc_code = p_loc_code
           and k.loan_code = p_loan_code;
      
        if v_disburse_amt1 > v_disburse_amt then
          w_Ledger.Disburse_AMT := v_disburse_amt1;
        else
          w_Ledger.Disburse_AMT := v_disburse_amt;
        end if;
      
      exception
        when others then
          w_Ledger.Serial       := 0;
          w_Ledger.month        := 'BF';
          w_Ledger.ADJ_PRIN_BAL := 0;
          w_Ledger.ADJ_INT_BAL  := 0;
          w_Ledger.PRIN_INST_OV := 0;
          w_Ledger.INT_INST_OV  := 0;
          w_Ledger.TOTAL        := 0;
        
      end;
    
      select CUR_PRIN_REAL,
             CUR_INT_REAL,
             CUR_LUMP_REAL,
             CUR_PEN_REAL,
             CUR_INT_CHARGE,
             CUR_PEN_CHARGED,
             CUR_IDCP_AMT,
             CUM_PRIN_INST_NO_OV * (-1),
             CUM_PRIN_INST_OV * (-1),
             CUM_INT_INST_NO_OV * (-1),
             CUM_INT_INST_OV * (-1),
             CUM_LUMP_INST * (-1),
             CUR_PRIN_DR,
             CUR_PRIN_CR,
             CUR_INT_DR,
             CUR_INT_CR,
             CUM_PRIN_BAL,
             CUM_INT_BAL,
             LN_CRITERIA
      
        into w_Ledger.CUR_PRIN_REAL,
             w_Ledger.CUR_INT_REAL,
             w_Ledger.CUR_LUMP_REAL,
             w_Ledger.CUR_PEN_REAL,
             w_Ledger.CUR_INT_CHARGE,
             w_Ledger.CUR_PEN_CHARGED,
             w_Ledger.CUR_IDCP_AMT,
             w_Ledger.CUM_PRIN_INST_NO_OV,
             w_Ledger.CUM_PRIN_INST_OV,
             w_Ledger.CUM_INT_INST_NO_OV,
             w_Ledger.CUM_INT_INST_OV,
             w_Ledger.CUM_LUMP_INST,
             w_Ledger.CUR_PRIN_DR,
             w_Ledger.CUR_PRIN_CR,
             w_Ledger.CUR_INT_DR,
             w_Ledger.CUR_INT_CR,
             w_Ledger.CUM_PRIN_BAL,
             w_Ledger.CUM_INT_BAL,
             w_Ledger.LN_CRITERIA
        from yr_end_bal@govdb b
       where b.loan_code = p_loan_code
         and b.fin_year = p_fin_year
         and loc_code = p_loc_code;
      pipe row(w_Ledger);
    
      for idx in (SELECT TRANS_ID,
                         r.BK_CODE,
                         r.PUR_CODE TRANS_TYPE,
                         r.REF_NO,
                         r.TRANS_DATE,
                         r.REAL_AMT, --r.,
                         SUBSTR(r.PERIOD, 1, 3) MONTH,
                         r.PRIN_REAL,
                         r.PRIN_DRCR,
                         r.ADJ_PRIN_BAL,
                         r.INT_CHARGED,
                         r.PEN_INT_AMT,
                         r.INT_DRCR,
                         r.INT_REAL,
                         r.ADJ_INT_BAL,
                         r.PRIN_INST_OV * -1 AS Prin_Inst_ov,
                         r.INT_INST_OV * -1 AS INT_INST_OV,
                         (NVL(r.PRIN_INST_OV, 0) + NVL(r.INT_INST_OV, 0)) * (-1) AS total,
                         y.PREV_CUM_PRIN_BAL,
                         y.PREV_CUM_PEN_INT_AMT,
                         y.PREV_CUM_INT_BAL,
                         y.PREV_CUM_PRIN_INST_OV * -1 AS prev_Prin_Inst_ov,
                         y.PREV_CUM_INT_INST_OV * -1 AS prev_INT_INST_OV,
                         (NVL(y.PREV_CUM_PRIN_INST_OV, 0) +
                         NVL(y.PREV_CUM_INT_INST_OV, 0)) * (-1) AS prev_total,
                         R.GOVT_POR_REAL_AMT,
                         R.CLIENT_POR_INT_REAL_AMT
                  
                    FROM TRANSACTION@GOVDB r, YR_END_BAL@GOVDB y
                   WHERE r.loan_code = y.LOAN_CODE
                     AND r.loc_code = y.Loc_code
                     AND y.FIN_YEAR = p_fin_year
                     AND r.FIN_YEAR = p_fin_year
                     AND r.loc_code = p_loc_code
                     AND r.loan_code = p_loan_code
                   ORDER BY r.TRANS_ID, r.TRANS_DATE) loop
        w_Ledger.Serial               := idx.trans_id;
        w_Ledger.BK_CODE              := idx.BK_CODE;
        w_Ledger.TRANS_TYPE           := idx.TRANS_TYPE;
        w_Ledger.REF_NO               := idx.REF_NO;
        w_Ledger.TRANS_DATE           := idx.TRANS_DATE;
        w_Ledger.REAL_AMT             := idx.REAL_AMT;
        w_Ledger.MONTH                := idx.MONTH;
        w_Ledger.PRIN_REAL            := idx.PRIN_REAL;
        w_Ledger.PRIN_DRCR            := idx.PRIN_DRCR;
        w_Ledger.ADJ_PRIN_BAL         := idx.ADJ_PRIN_BAL;
        w_Ledger.INT_CHARGED          := idx.INT_CHARGED;
        w_Ledger.PEN_INT_AMT          := idx.PEN_INT_AMT;
        w_Ledger.INT_DRCR             := idx.INT_DRCR;
        w_Ledger.INT_REAL             := idx.INT_REAL;
        w_Ledger.ADJ_INT_BAL          := idx.ADJ_INT_BAL;
        w_Ledger.PRIN_INST_OV         := idx.PRIN_INST_OV;
        w_Ledger.INT_INST_OV          := idx.INT_INST_OV;
        w_Ledger.TOTAL                := idx.TOTAL;
        w_Ledger.PREV_CUM_PRIN_BAL    := idx.PREV_CUM_PRIN_BAL;
        w_Ledger.PREV_CUM_PEN_INT_AMT := idx.PREV_CUM_PEN_INT_AMT;
        w_Ledger.PREV_CUM_INT_BAL     := idx.PREV_CUM_INT_BAL;
        w_Ledger.PREV_PRIN_INST_OV    := idx.PREV_PRIN_INST_OV;
        w_Ledger.PREV_INT_INST_OV     := idx.PREV_INT_INST_OV;
        w_Ledger.PREV_TOTAL           := idx.PREV_TOTAL;
        w_Ledger.GOV_POREAL_AMT       := idx.GOVT_POR_REAL_AMT;
        w_Ledger.CLIENT_POREAL_AMT    := idx.CLIENT_POR_INT_REAL_AMT;
        pipe row(w_Ledger);
      
      end loop;
    else
      begin
        select 0,
               'BF',
               CUM_PRIN_BAL,
               CUM_INT_BAL,
               CUM_PRIN_INST_OV * (-1),
               CUM_INT_INST_OV * (-1),
               (CUM_PRIN_INST_OV + CUM_INT_INST_OV) * (-1) Total,
               CUM_DISB_AMT
          into w_Ledger.Serial,
               w_Ledger.month,
               w_Ledger.ADJ_PRIN_BAL,
               w_Ledger.ADJ_INT_BAL,
               w_Ledger.PRIN_INST_OV,
               w_Ledger.INT_INST_OV,
               w_Ledger.TOTAL,
               v_disburse_amt
          from yr_end_bal@govdb b
         where b.loan_code = p_loan_code
           and b.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
               SUBSTR(p_fin_year, 1, 4)
           and loc_code = p_loc_code;
        select sum(disb_amt)
          into v_disburse_amt1
          from disburse@govdb k
         where k.loc_code = p_loc_code
           and k.loan_code = p_loan_code;
      
        if v_disburse_amt1 > v_disburse_amt then
          w_Ledger.Disburse_AMT := v_disburse_amt1;
        else
          w_Ledger.Disburse_AMT := v_disburse_amt;
        end if;
      
      exception
        when others then
          w_Ledger.Serial       := 0;
          w_Ledger.month        := 'BF';
          w_Ledger.ADJ_PRIN_BAL := 0;
          w_Ledger.ADJ_INT_BAL  := 0;
          w_Ledger.PRIN_INST_OV := 0;
          w_Ledger.INT_INST_OV  := 0;
          w_Ledger.TOTAL        := 0;
        
      end;
      select LN_CRITERIA
        into w_Ledger.LN_CRITERIA
        from tmp_rpt_bal@govdb b
       where b.loan_code = p_loan_code
         and b.fin_year = p_fin_year
         and loc_code = p_loc_code;
    
      select CUR_PRIN_REAL,
             CUR_INT_REAL,
             CUR_LUMP_REAL,
             CUR_PEN_REAL,
             CUR_INT_CHARGE,
             CUR_PEN_CHARGED,
             CUR_IDCP_AMT,
             CUM_PRIN_INST_NO_OV * (-1),
             CUM_PRIN_INST_OV * (-1),
             CUM_INT_INST_NO_OV * (-1),
             CUM_INT_INST_OV * (-1),
             CUM_LUMP_INST * (-1),
             CUR_PRIN_DR,
             CUR_PRIN_CR,
             CUR_INT_DR,
             CUR_INT_CR,
             CUM_PRIN_BAL,
             CUM_INT_BAL
        into w_Ledger.CUR_PRIN_REAL,
             w_Ledger.CUR_INT_REAL,
             w_Ledger.CUR_LUMP_REAL,
             w_Ledger.CUR_PEN_REAL,
             w_Ledger.CUR_INT_CHARGE,
             w_Ledger.CUR_PEN_CHARGED,
             w_Ledger.CUR_IDCP_AMT,
             w_Ledger.CUM_PRIN_INST_NO_OV,
             w_Ledger.CUM_PRIN_INST_OV,
             w_Ledger.CUM_INT_INST_NO_OV,
             w_Ledger.CUM_INT_INST_OV,
             w_Ledger.CUM_LUMP_INST,
             w_Ledger.CUR_PRIN_DR,
             w_Ledger.CUR_PRIN_CR,
             w_Ledger.CUR_INT_DR,
             w_Ledger.CUR_INT_CR,
             w_Ledger.CUM_PRIN_BAL,
             w_Ledger.CUM_INT_BAL
      
        from tmp_rpt_bal@govdb b
       where b.loan_code = p_loan_code
         and b.fin_year = p_fin_year
         and loc_code = p_loc_code;
    
      pipe row(w_Ledger);
    
      for idx in (SELECT TRANS_ID,
                         r.BK_CODE,
                         r.PUR_CODE TRANS_TYPE,
                         r.REF_NO,
                         r.TRANS_DATE,
                         r.REAL_AMT, --r.,
                         SUBSTR(r.PERIOD, 1, 3) MONTH,
                         r.PRIN_REAL,
                         r.PRIN_DRCR,
                         r.ADJ_PRIN_BAL,
                         r.INT_CHARGED,
                         r.PEN_INT_AMT,
                         r.INT_DRCR,
                         r.INT_REAL,
                         r.ADJ_INT_BAL,
                         r.PRIN_INST_OV * -1 AS Prin_Inst_ov,
                         r.INT_INST_OV * -1 AS INT_INST_OV,
                         (NVL(r.PRIN_INST_OV, 0) + NVL(r.INT_INST_OV, 0)) * (-1) AS total,
                         y.PREV_CUM_PRIN_BAL,
                         y.PREV_CUM_PEN_INT_AMT,
                         y.PREV_CUM_INT_BAL,
                         y.PREV_CUM_PRIN_INST_OV * -1 AS prev_Prin_Inst_ov,
                         y.PREV_CUM_INT_INST_OV * -1 AS prev_INT_INST_OV,
                         (NVL(y.PREV_CUM_PRIN_INST_OV, 0) +
                         NVL(y.PREV_CUM_INT_INST_OV, 0)) * (-1) AS prev_total,
                         nvl(R.GOVT_POR_REAL_AMT, 0) GOVT_POR_REAL_AMT,
                         nvl(R.CLIENT_POR_INT_REAL_AMT, 0) CLIENT_POR_INT_REAL_AMT
                  
                    FROM rpt_to_date@GOVDB r, tmp_rpt_bal@GOVDB y
                   WHERE r.loan_code = y.LOAN_CODE
                     AND r.loc_code = y.Loc_code
                     AND y.FIN_YEAR = p_fin_year
                     AND r.FIN_YEAR = p_fin_year
                     AND r.loc_code = p_loc_code
                     AND r.loan_code = p_loan_code
                   ORDER BY r.TRANS_ID, r.TRANS_DATE) loop
        w_Ledger.Serial               := idx.trans_id;
        w_Ledger.BK_CODE              := idx.BK_CODE;
        w_Ledger.TRANS_TYPE           := idx.TRANS_TYPE;
        w_Ledger.REF_NO               := idx.REF_NO;
        w_Ledger.TRANS_DATE           := idx.TRANS_DATE;
        w_Ledger.REAL_AMT             := idx.REAL_AMT;
        w_Ledger.MONTH                := idx.MONTH;
        w_Ledger.PRIN_REAL            := idx.PRIN_REAL;
        w_Ledger.PRIN_DRCR            := idx.PRIN_DRCR;
        w_Ledger.ADJ_PRIN_BAL         := idx.ADJ_PRIN_BAL;
        w_Ledger.INT_CHARGED          := idx.INT_CHARGED;
        w_Ledger.PEN_INT_AMT          := idx.PEN_INT_AMT;
        w_Ledger.INT_DRCR             := idx.INT_DRCR;
        w_Ledger.INT_REAL             := idx.INT_REAL;
        w_Ledger.ADJ_INT_BAL          := idx.ADJ_INT_BAL;
        w_Ledger.PRIN_INST_OV         := idx.PRIN_INST_OV;
        w_Ledger.INT_INST_OV          := idx.INT_INST_OV;
        w_Ledger.TOTAL                := idx.TOTAL;
        w_Ledger.PREV_CUM_PRIN_BAL    := idx.PREV_CUM_PRIN_BAL;
        w_Ledger.PREV_CUM_PEN_INT_AMT := idx.PREV_CUM_PEN_INT_AMT;
        w_Ledger.PREV_CUM_INT_BAL     := idx.PREV_CUM_INT_BAL;
        w_Ledger.PREV_PRIN_INST_OV    := idx.PREV_PRIN_INST_OV;
        w_Ledger.PREV_INT_INST_OV     := idx.PREV_INT_INST_OV;
        w_Ledger.PREV_TOTAL           := idx.PREV_TOTAL;
        w_Ledger.GOV_POREAL_AMT       := idx.GOVT_POR_REAL_AMT;
        w_Ledger.CLIENT_POREAL_AMT    := idx.CLIENT_POR_INT_REAL_AMT;
        pipe row(w_Ledger);
      
      end loop;
    end if;
  end fn_get_personal_ledger_stmt;
  function fn_get_personal_stmt_ocr(p_loc_code    in varchar2,
                                    p_loan_code   in varchar2,
                                    p_fin_year    in varchar2,
                                    p_report_type in varchar2)
    return V_Ledger
    pipelined is
    w_Ledger Ledger;
  
  begin
    select LOAN_CODE,
           LOAN_RESC,
           LEGAL_ACT,
           LOC_CODE,
           SANC_DATE,
           SANC_AMT,
           PRIN_INST,
           INT_INST,
           PRIN_INST + INT_INST,
           REPAY_DATE,
           INT_RATE,
           NAME1 || ' ' || NAME2 Name,
           M_ADD1 || M_ADD2 || M_ADD3 Address,
           LOAN_PERIOD,
           '' PRL_OR_LPR_DATE,
           0 GS_PERIOD_MONTH,
           0 GS_INT_AMT,
           0 GS_INT_RATE,
           decode(RS_NO, '', '', 'Reschedule No :' || RS_NO) RS_NO,
           decode(RS_START_DATE,
                  '',
                  '',
                  'Reschedule Start :' ||
                  to_char(RS_START_DATE, 'DD/MM/YYYY')) RS_START_DATE,
           decode(rs_EMI_AMT, '', '', 'Rescheduled EMI : ' || rs_EMI_AMT) rs_EMI_AMT,
           decode(REFIX_NO,
                  '',
                  '',
                  'Refix No:' || REFIX_NO || ', Start Date: ' ||
                  to_char(REFIX_START, 'DD/MM/YYYY') || ', Int. Rate:' ||
                  REFIX_INT_RATE || ', EMI:' || REFIX_EMI) Refix_detail
    
      into w_Ledger.LOAN_CODE,
           w_Ledger.LOAN_RESC,
           w_Ledger.LEGAL_ACT,
           w_Ledger.LOC_CODE,
           w_Ledger.SANC_DATE,
           w_Ledger.SANC_AMT,
           w_Ledger.PRIN_INST,
           w_Ledger.INT_INST,
           w_Ledger.total_INST,
           w_Ledger.REPAY_DATE,
           w_Ledger.INT_RATE,
           w_Ledger.NAME,
           w_Ledger.ADDRESS,
           w_Ledger.LOAN_PERIOD,
           w_Ledger.PRL_OR_LPR_DATE,
           w_Ledger.gracePeriod,
           w_Ledger.int_amt_by_gov,
           w_Ledger.int_rate_by_gov,
           w_Ledger.rs_no,
           w_Ledger.RS_Start,
           w_Ledger.RS_EMI,
           w_Ledger.Refix_description
      from loan_mas@ocrdb b
     where b.loc_code = p_loc_code
       and b.loan_code = p_loan_code;
  
    select sum(disb_amt)
      into w_Ledger.Disburse_AMT
      from disburse@ocrdb k
     where k.loc_code = p_loc_code
       and k.loan_code = p_loan_code;
  
    if p_report_type = 'F' then
    
      begin
        select 0,
               'BF',
               CUM_PRIN_BAL,
               CUM_INT_BAL,
               CUM_PRIN_INST_OV * (-1),
               cum_n_int_inst_ov * (-1),
               (CUM_PRIN_INST_OV + cum_n_int_inst_ov) * (-1) Total,
               PRIN_INST,
               INT_INST,
               PRIN_INST + INT_INST
          into w_Ledger.Serial,
               w_Ledger.month,
               w_Ledger.ADJ_PRIN_BAL,
               w_Ledger.ADJ_INT_BAL,
               w_Ledger.PRIN_INST_OV,
               w_Ledger.INT_INST_OV,
               w_Ledger.TOTAL,
               w_Ledger.PRIN_INST,
               w_Ledger.INT_INST,
               w_Ledger.total_INST
          from yr_end_bal@ocrdb b
         where b.loan_code = p_loan_code
           and b.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
               SUBSTR(p_fin_year, 1, 4)
           and loc_code = p_loc_code;
      
      exception
        when others then
          w_Ledger.Serial       := 0;
          w_Ledger.month        := 'BF';
          w_Ledger.ADJ_PRIN_BAL := 0;
          w_Ledger.ADJ_INT_BAL  := 0;
          w_Ledger.PRIN_INST_OV := 0;
          w_Ledger.INT_INST_OV  := 0;
          w_Ledger.TOTAL        := 0;
        
      end;
    
      select CUR_PRIN_REAL,
             CUR_INT_REAL,
             CUR_LUMP_REAL,
             CUR_PEN_REAL,
             CUR_INT_CHARGE,
             CUR_PEN_CHARGED,
             CUR_IDCP_AMT,
             CUM_PRIN_INST_NO_OV * (-1),
             CUM_PRIN_INST_OV * (-1),
             CUM_INT_INST_NO_OV * (-1),
             cum_n_int_inst_ov * (-1),
             CUM_LUMP_INST * (-1),
             CUR_PRIN_DR,
             CUR_PRIN_CR,
             CUR_INT_DR,
             CUR_INT_CR,
             CUM_PRIN_BAL,
             CUM_INT_BAL,
             LN_CRITERIA,
             PRIN_INST,
             INT_INST,
             PRIN_INST + INT_INST,
             REPAY_DATE
      
        into w_Ledger.CUR_PRIN_REAL,
             w_Ledger.CUR_INT_REAL,
             w_Ledger.CUR_LUMP_REAL,
             w_Ledger.CUR_PEN_REAL,
             w_Ledger.CUR_INT_CHARGE,
             w_Ledger.CUR_PEN_CHARGED,
             w_Ledger.CUR_IDCP_AMT,
             w_Ledger.CUM_PRIN_INST_NO_OV,
             w_Ledger.CUM_PRIN_INST_OV,
             w_Ledger.CUM_INT_INST_NO_OV,
             w_Ledger.cum_int_inst_ov,
             w_Ledger.CUM_LUMP_INST,
             w_Ledger.CUR_PRIN_DR,
             w_Ledger.CUR_PRIN_CR,
             w_Ledger.CUR_INT_DR,
             w_Ledger.CUR_INT_CR,
             w_Ledger.CUM_PRIN_BAL,
             w_Ledger.CUM_INT_BAL,
             w_Ledger.LN_CRITERIA,
             w_Ledger.PRIN_INST,
             w_Ledger.INT_INST,
             w_Ledger.total_INST,
             w_Ledger.REPAY_DATE
      
        from yr_end_bal@ocrdb b
       where b.loan_code = p_loan_code
         and b.fin_year = p_fin_year
         and loc_code = p_loc_code;
      pipe row(w_Ledger);
    
      for idx in (SELECT TRANS_ID,
                         r.BK_CODE,
                         r.PUR_CODE TRANS_TYPE,
                         r.REF_NO,
                         r.TRANS_DATE,
                         r.REAL_AMT, --r.,
                         SUBSTR(r.PERIOD, 1, 3) MONTH,
                         r.PRIN_REAL,
                         r.PRIN_DRCR,
                         r.ADJ_PRIN_BAL,
                         r.INT_CHARGED,
                         r.PEN_INT_AMT,
                         r.INT_DRCR,
                         r.INT_REAL,
                         r.ADJ_INT_BAL,
                         r.PRIN_INST_OV * -1 AS Prin_Inst_ov,
                         r.INT_INST_OV * -1 AS INT_INST_OV,
                         (NVL(r.PRIN_INST_OV, 0) + NVL(r.INT_INST_OV, 0)) * (-1) AS total,
                         y.PREV_CUM_PRIN_BAL,
                         y.PREV_CUM_PEN_INT_AMT,
                         y.PREV_CUM_INT_BAL,
                         y.PREV_CUM_PRIN_INST_OV * -1 AS prev_Prin_Inst_ov,
                         y.PREV_cum_int_inst_ov * -1 AS prev_INT_INST_OV,
                         (NVL(y.PREV_CUM_PRIN_INST_OV, 0) +
                         NVL(y.PREV_cum_int_inst_ov, 0)) * (-1) AS prev_total,
                         0 GOVT_POR_REAL_AMT,
                         0 CLIENT_POR_INT_REAL_AMT
                  
                    FROM TRANSACTION@ocrdb r, YR_END_BAL@ocrdb y
                   WHERE r.loan_code = y.LOAN_CODE
                     AND r.loc_code = y.Loc_code
                     AND y.FIN_YEAR = p_fin_year
                     AND r.FIN_YEAR = p_fin_year
                     AND r.loc_code = p_loc_code
                     AND r.loan_code = p_loan_code
                   ORDER BY r.TRANS_ID, r.TRANS_DATE) loop
        w_Ledger.Serial               := idx.trans_id;
        w_Ledger.BK_CODE              := idx.BK_CODE;
        w_Ledger.TRANS_TYPE           := idx.TRANS_TYPE;
        w_Ledger.REF_NO               := idx.REF_NO;
        w_Ledger.TRANS_DATE           := idx.TRANS_DATE;
        w_Ledger.REAL_AMT             := idx.REAL_AMT;
        w_Ledger.MONTH                := idx.MONTH;
        w_Ledger.PRIN_REAL            := idx.PRIN_REAL;
        w_Ledger.PRIN_DRCR            := idx.PRIN_DRCR;
        w_Ledger.ADJ_PRIN_BAL         := idx.ADJ_PRIN_BAL;
        w_Ledger.INT_CHARGED          := idx.INT_CHARGED;
        w_Ledger.PEN_INT_AMT          := idx.PEN_INT_AMT;
        w_Ledger.INT_DRCR             := idx.INT_DRCR;
        w_Ledger.INT_REAL             := idx.INT_REAL;
        w_Ledger.ADJ_INT_BAL          := idx.ADJ_INT_BAL;
        w_Ledger.PRIN_INST_OV         := idx.PRIN_INST_OV;
        w_Ledger.INT_INST_OV          := idx.INT_INST_OV;
        w_Ledger.TOTAL                := idx.TOTAL;
        w_Ledger.PREV_CUM_PRIN_BAL    := idx.PREV_CUM_PRIN_BAL;
        w_Ledger.PREV_CUM_PEN_INT_AMT := idx.PREV_CUM_PEN_INT_AMT;
        w_Ledger.PREV_CUM_INT_BAL     := idx.PREV_CUM_INT_BAL;
        w_Ledger.PREV_PRIN_INST_OV    := idx.PREV_PRIN_INST_OV;
        w_Ledger.PREV_INT_INST_OV     := idx.PREV_INT_INST_OV;
        w_Ledger.PREV_TOTAL           := idx.PREV_TOTAL;
        w_Ledger.GOV_POREAL_AMT       := idx.GOVT_POR_REAL_AMT;
        w_Ledger.CLIENT_POREAL_AMT    := idx.CLIENT_POR_INT_REAL_AMT;
        pipe row(w_Ledger);
      
      end loop;
    else
      begin
        select 0,
               'BF',
               CUM_PRIN_BAL,
               CUM_INT_BAL,
               CUM_PRIN_INST_OV * (-1),
               cum_n_int_inst_ov * (-1),
               (CUM_PRIN_INST_OV + cum_n_int_inst_ov) * (-1) Total,
               PRIN_INST,
               INT_INST,
               PRIN_INST + INT_INST
          into w_Ledger.Serial,
               w_Ledger.month,
               w_Ledger.ADJ_PRIN_BAL,
               w_Ledger.ADJ_INT_BAL,
               w_Ledger.PRIN_INST_OV,
               w_Ledger.INT_INST_OV,
               w_Ledger.TOTAL,
               w_Ledger.PRIN_INST,
               w_Ledger.INT_INST,
               w_Ledger.total_INST
          from yr_end_bal@ocrdb b
         where b.loan_code = p_loan_code
           and b.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
               SUBSTR(p_fin_year, 1, 4)
           and loc_code = p_loc_code;
      
      exception
        when others then
          w_Ledger.Serial       := 0;
          w_Ledger.month        := 'BF';
          w_Ledger.ADJ_PRIN_BAL := 0;
          w_Ledger.ADJ_INT_BAL  := 0;
          w_Ledger.PRIN_INST_OV := 0;
          w_Ledger.INT_INST_OV  := 0;
          w_Ledger.TOTAL        := 0;
        
      end;
      select LN_CRITERIA
        into w_Ledger.LN_CRITERIA
        from tmp_rpt_bal@ocrdb b
       where b.loan_code = p_loan_code
         and b.fin_year = p_fin_year
         and loc_code = p_loc_code;
    
      select CUR_PRIN_REAL,
             CUR_INT_REAL,
             CUR_LUMP_REAL,
             CUR_PEN_REAL,
             CUR_INT_CHARGE,
             CUR_PEN_CHARGED,
             CUR_IDCP_AMT,
             CUM_PRIN_INST_NO_OV * (-1),
             CUM_PRIN_INST_OV * (-1),
             CUM_INT_INST_NO_OV * (-1),
             cum_n_int_inst_ov * (-1),
             CUM_LUMP_INST * (-1),
             CUR_PRIN_DR,
             CUR_PRIN_CR,
             CUR_INT_DR,
             CUR_INT_CR,
             CUM_PRIN_BAL,
             CUM_INT_BAL,
             PRIN_INST,
             INT_INST,
             PRIN_INST + INT_INST,
             repay_date
        into w_Ledger.CUR_PRIN_REAL,
             w_Ledger.CUR_INT_REAL,
             w_Ledger.CUR_LUMP_REAL,
             w_Ledger.CUR_PEN_REAL,
             w_Ledger.CUR_INT_CHARGE,
             w_Ledger.CUR_PEN_CHARGED,
             w_Ledger.CUR_IDCP_AMT,
             w_Ledger.CUM_PRIN_INST_NO_OV,
             w_Ledger.CUM_PRIN_INST_OV,
             w_Ledger.CUM_INT_INST_NO_OV,
             w_Ledger.cum_int_inst_ov,
             w_Ledger.CUM_LUMP_INST,
             w_Ledger.CUR_PRIN_DR,
             w_Ledger.CUR_PRIN_CR,
             w_Ledger.CUR_INT_DR,
             w_Ledger.CUR_INT_CR,
             w_Ledger.CUM_PRIN_BAL,
             w_Ledger.CUM_INT_BAL,
             w_Ledger.PRIN_INST,
             w_Ledger.INT_INST,
             w_Ledger.total_INST,
             w_Ledger.REPAY_DATE
        from tmp_rpt_bal@ocrdb b
       where b.loan_code = p_loan_code
         and b.fin_year = p_fin_year
         and loc_code = p_loc_code;
    
      pipe row(w_Ledger);
    
      for idx in (SELECT TRANS_ID,
                         r.BK_CODE,
                         r.PUR_CODE TRANS_TYPE,
                         r.REF_NO,
                         r.TRANS_DATE,
                         r.REAL_AMT, --r.,
                         SUBSTR(r.PERIOD, 1, 3) MONTH,
                         r.PRIN_REAL,
                         r.PRIN_DRCR,
                         r.ADJ_PRIN_BAL,
                         r.INT_CHARGED,
                         r.PEN_INT_AMT,
                         r.INT_DRCR,
                         r.INT_REAL,
                         r.ADJ_INT_BAL,
                         r.PRIN_INST_OV * -1 AS Prin_Inst_ov,
                         r.INT_INST_OV * -1 AS INT_INST_OV,
                         (NVL(r.PRIN_INST_OV, 0) + NVL(r.INT_INST_OV, 0)) * (-1) AS total,
                         y.PREV_CUM_PRIN_BAL,
                         y.PREV_CUM_PEN_INT_AMT,
                         y.PREV_CUM_INT_BAL,
                         y.PREV_CUM_PRIN_INST_OV * -1 AS prev_Prin_Inst_ov,
                         y.PREV_cum_int_inst_ov * -1 AS prev_INT_INST_OV,
                         (NVL(y.PREV_CUM_PRIN_INST_OV, 0) +
                         NVL(y.PREV_cum_int_inst_ov, 0)) * (-1) AS prev_total,
                         0 GOVT_POR_REAL_AMT,
                         0 CLIENT_POR_INT_REAL_AMT
                  
                    FROM rpt_to_date@ocrdb r, tmp_rpt_bal@ocrdb y
                   WHERE r.loan_code = y.LOAN_CODE
                     AND r.loc_code = y.Loc_code
                     AND y.FIN_YEAR = p_fin_year
                     AND r.FIN_YEAR = p_fin_year
                     AND r.loc_code = p_loc_code
                     AND r.loan_code = p_loan_code
                   ORDER BY r.TRANS_ID, r.TRANS_DATE) loop
        w_Ledger.Serial               := idx.trans_id;
        w_Ledger.BK_CODE              := idx.BK_CODE;
        w_Ledger.TRANS_TYPE           := idx.TRANS_TYPE;
        w_Ledger.REF_NO               := idx.REF_NO;
        w_Ledger.TRANS_DATE           := idx.TRANS_DATE;
        w_Ledger.REAL_AMT             := idx.REAL_AMT;
        w_Ledger.MONTH                := idx.MONTH;
        w_Ledger.PRIN_REAL            := idx.PRIN_REAL;
        w_Ledger.PRIN_DRCR            := idx.PRIN_DRCR;
        w_Ledger.ADJ_PRIN_BAL         := idx.ADJ_PRIN_BAL;
        w_Ledger.INT_CHARGED          := idx.INT_CHARGED;
        w_Ledger.PEN_INT_AMT          := idx.PEN_INT_AMT;
        w_Ledger.INT_DRCR             := idx.INT_DRCR;
        w_Ledger.INT_REAL             := idx.INT_REAL;
        w_Ledger.ADJ_INT_BAL          := idx.ADJ_INT_BAL;
        w_Ledger.PRIN_INST_OV         := idx.PRIN_INST_OV;
        w_Ledger.INT_INST_OV          := idx.INT_INST_OV;
        w_Ledger.TOTAL                := idx.TOTAL;
        w_Ledger.PREV_CUM_PRIN_BAL    := idx.PREV_CUM_PRIN_BAL;
        w_Ledger.PREV_CUM_PEN_INT_AMT := idx.PREV_CUM_PEN_INT_AMT;
        w_Ledger.PREV_CUM_INT_BAL     := idx.PREV_CUM_INT_BAL;
        w_Ledger.PREV_PRIN_INST_OV    := idx.PREV_PRIN_INST_OV;
        w_Ledger.PREV_INT_INST_OV     := idx.PREV_INT_INST_OV;
        w_Ledger.PREV_TOTAL           := idx.PREV_TOTAL;
        w_Ledger.GOV_POREAL_AMT       := idx.GOVT_POR_REAL_AMT;
        w_Ledger.CLIENT_POREAL_AMT    := idx.CLIENT_POR_INT_REAL_AMT;
        pipe row(w_Ledger);
      
      end loop;
    end if;
  end fn_get_personal_stmt_ocr;
  function fn_get_personal_stmt_isf(p_loc_code    in varchar2,
                                    p_loan_code   in varchar2,
                                    p_fin_year    in varchar2,
                                    p_report_type in varchar2)
    return V_Ledger
    pipelined is
    w_Ledger Ledger;
  
  begin
    select LOAN_CODE,
           LOAN_RESC,
           LEGAL_ACT,
           LOC_CODE,
           SANC_DATE,
           SANC_AMT,
           PRIN_INST,
           INT_INST,
           PRIN_INST + INT_INST,
           REPAY_DATE,
           INT_RATE,
           NAME1 || ' ' || NAME2 Name,
           M_ADD1 || M_ADD2 || M_ADD3 Address,
           LOAN_PERIOD,
           '' PRL_OR_LPR_DATE,
           0 GS_PERIOD_MONTH,
           0 GS_INT_AMT,
           0 GS_INT_RATE,
           decode(RS_NO, '', '', 'Reschedule No :' || RS_NO) RS_NO,
           decode(RS_START_DATE,
                  '',
                  '',
                  'Reschedule Start :' ||
                  to_char(RS_START_DATE, 'DD/MM/YYYY')) RS_START_DATE,
           decode(rs_EMI_AMT, '', '', 'Rescheduled EMI : ' || rs_EMI_AMT) rs_EMI_AMT,
           decode(REFIX_NO,
                  '',
                  '',
                  'Refix No:' || REFIX_NO || ', Start Date: ' ||
                  to_char(REFIX_START, 'DD/MM/YYYY') || ', Int. Rate:' ||
                  REFIX_INT_RATE || ', EMI:' || REFIX_EMI) Refix_detail
    
      into w_Ledger.LOAN_CODE,
           w_Ledger.LOAN_RESC,
           w_Ledger.LEGAL_ACT,
           w_Ledger.LOC_CODE,
           w_Ledger.SANC_DATE,
           w_Ledger.SANC_AMT,
           w_Ledger.PRIN_INST,
           w_Ledger.INT_INST,
           w_Ledger.total_INST,
           w_Ledger.REPAY_DATE,
           w_Ledger.INT_RATE,
           w_Ledger.NAME,
           w_Ledger.ADDRESS,
           w_Ledger.LOAN_PERIOD,
           w_Ledger.PRL_OR_LPR_DATE,
           w_Ledger.gracePeriod,
           w_Ledger.int_amt_by_gov,
           w_Ledger.int_rate_by_gov,
           w_Ledger.rs_no,
           w_Ledger.RS_Start,
           w_Ledger.RS_EMI,
           w_Ledger.Refix_description
      from loan_mas@isfdb b
     where b.loc_code = p_loc_code
       and b.loan_code = p_loan_code;
  
    select sum(disb_amt)
      into w_Ledger.Disburse_AMT
      from disburse@isfdb k
     where k.loc_code = p_loc_code
       and k.loan_code = p_loan_code;
  
    if p_report_type = 'F' then
    
      begin
        select 0,
               'BF',
               CUM_PRIN_BAL,
               CUM_INT_BAL,
               CUM_PRIN_INST_OV * (-1),
               cum_n_int_inst_ov * (-1),
               (CUM_PRIN_INST_OV + cum_n_int_inst_ov) * (-1) Total
        
          into w_Ledger.Serial,
               w_Ledger.month,
               w_Ledger.ADJ_PRIN_BAL,
               w_Ledger.ADJ_INT_BAL,
               w_Ledger.PRIN_INST_OV,
               w_Ledger.INT_INST_OV,
               w_Ledger.TOTAL
          from yr_end_bal@isfdb b
         where b.loan_code = p_loan_code
           and b.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
               SUBSTR(p_fin_year, 1, 4)
           and loc_code = p_loc_code;
      
      exception
        when others then
          w_Ledger.Serial       := 0;
          w_Ledger.month        := 'BF';
          w_Ledger.ADJ_PRIN_BAL := 0;
          w_Ledger.ADJ_INT_BAL  := 0;
          w_Ledger.PRIN_INST_OV := 0;
          w_Ledger.INT_INST_OV  := 0;
          w_Ledger.TOTAL        := 0;
        
      end;
    
      select CUR_PRIN_REAL,
             CUR_INT_REAL,
             CUR_LUMP_REAL,
             CUR_PEN_REAL,
             CUR_INT_CHARGE,
             CUR_PEN_CHARGED,
             CUR_IDCP_AMT,
             CUM_PRIN_INST_NO_OV * (-1),
             CUM_PRIN_INST_OV * (-1),
             CUM_INT_INST_NO_OV * (-1),
             cum_n_int_inst_ov * (-1),
             CUM_LUMP_INST * (-1),
             CUR_PRIN_DR,
             CUR_PRIN_CR,
             CUR_INT_DR,
             CUR_INT_CR,
             CUM_PRIN_BAL,
             CUM_INT_BAL,
             LN_CRITERIA,
             PRIN_INST,
             INT_INST,
             PRIN_INST + INT_INST,
             REPAY_DATE
      
        into w_Ledger.CUR_PRIN_REAL,
             w_Ledger.CUR_INT_REAL,
             w_Ledger.CUR_LUMP_REAL,
             w_Ledger.CUR_PEN_REAL,
             w_Ledger.CUR_INT_CHARGE,
             w_Ledger.CUR_PEN_CHARGED,
             w_Ledger.CUR_IDCP_AMT,
             w_Ledger.CUM_PRIN_INST_NO_OV,
             w_Ledger.CUM_PRIN_INST_OV,
             w_Ledger.CUM_INT_INST_NO_OV,
             w_Ledger.cum_int_inst_ov,
             w_Ledger.CUM_LUMP_INST,
             w_Ledger.CUR_PRIN_DR,
             w_Ledger.CUR_PRIN_CR,
             w_Ledger.CUR_INT_DR,
             w_Ledger.CUR_INT_CR,
             w_Ledger.CUM_PRIN_BAL,
             w_Ledger.CUM_INT_BAL,
             w_Ledger.LN_CRITERIA,
             w_Ledger.PRIN_INST,
             w_Ledger.INT_INST,
             w_Ledger.total_INST,
             w_Ledger.REPAY_DATE
      
        from yr_end_bal@isfdb b
       where b.loan_code = p_loan_code
         and b.fin_year = p_fin_year
         and loc_code = p_loc_code;
      pipe row(w_Ledger);
    
      for idx in (SELECT TRANS_ID,
                         r.BK_CODE,
                         r.PUR_CODE TRANS_TYPE,
                         r.REF_NO,
                         r.TRANS_DATE,
                         r.REAL_AMT, --r.,
                         SUBSTR(r.PERIOD, 1, 3) MONTH,
                         r.PRIN_REAL,
                         r.PRIN_DRCR,
                         r.ADJ_PRIN_BAL,
                         r.INT_CHARGED,
                         r.PEN_INT_AMT,
                         r.INT_DRCR,
                         r.INT_REAL,
                         r.ADJ_INT_BAL,
                         r.PRIN_INST_OV * -1 AS Prin_Inst_ov,
                         r.INT_INST_OV * -1 AS INT_INST_OV,
                         (NVL(r.PRIN_INST_OV, 0) + NVL(r.INT_INST_OV, 0)) * (-1) AS total,
                         y.PREV_CUM_PRIN_BAL,
                         y.PREV_CUM_PEN_INT_AMT,
                         y.PREV_CUM_INT_BAL,
                         y.PREV_CUM_PRIN_INST_OV * -1 AS prev_Prin_Inst_ov,
                         y.PREV_cum_int_inst_ov * -1 AS prev_INT_INST_OV,
                         (NVL(y.PREV_CUM_PRIN_INST_OV, 0) +
                         NVL(y.PREV_cum_int_inst_ov, 0)) * (-1) AS prev_total,
                         0 GOVT_POR_REAL_AMT,
                         0 CLIENT_POR_INT_REAL_AMT
                  
                    FROM TRANSACTION@isfdb r, YR_END_BAL@isfdb y
                   WHERE r.loan_code = y.LOAN_CODE
                     AND r.loc_code = y.Loc_code
                     AND y.FIN_YEAR = p_fin_year
                     AND r.FIN_YEAR = p_fin_year
                     AND r.loc_code = p_loc_code
                     AND r.loan_code = p_loan_code
                   ORDER BY r.TRANS_ID, r.TRANS_DATE) loop
        w_Ledger.Serial               := idx.trans_id;
        w_Ledger.BK_CODE              := idx.BK_CODE;
        w_Ledger.TRANS_TYPE           := idx.TRANS_TYPE;
        w_Ledger.REF_NO               := idx.REF_NO;
        w_Ledger.TRANS_DATE           := idx.TRANS_DATE;
        w_Ledger.REAL_AMT             := idx.REAL_AMT;
        w_Ledger.MONTH                := idx.MONTH;
        w_Ledger.PRIN_REAL            := idx.PRIN_REAL;
        w_Ledger.PRIN_DRCR            := idx.PRIN_DRCR;
        w_Ledger.ADJ_PRIN_BAL         := idx.ADJ_PRIN_BAL;
        w_Ledger.INT_CHARGED          := idx.INT_CHARGED;
        w_Ledger.PEN_INT_AMT          := idx.PEN_INT_AMT;
        w_Ledger.INT_DRCR             := idx.INT_DRCR;
        w_Ledger.INT_REAL             := idx.INT_REAL;
        w_Ledger.ADJ_INT_BAL          := idx.ADJ_INT_BAL;
        w_Ledger.PRIN_INST_OV         := idx.PRIN_INST_OV;
        w_Ledger.INT_INST_OV          := idx.INT_INST_OV;
        w_Ledger.TOTAL                := idx.TOTAL;
        w_Ledger.PREV_CUM_PRIN_BAL    := idx.PREV_CUM_PRIN_BAL;
        w_Ledger.PREV_CUM_PEN_INT_AMT := idx.PREV_CUM_PEN_INT_AMT;
        w_Ledger.PREV_CUM_INT_BAL     := idx.PREV_CUM_INT_BAL;
        w_Ledger.PREV_PRIN_INST_OV    := idx.PREV_PRIN_INST_OV;
        w_Ledger.PREV_INT_INST_OV     := idx.PREV_INT_INST_OV;
        w_Ledger.PREV_TOTAL           := idx.PREV_TOTAL;
        w_Ledger.GOV_POREAL_AMT       := idx.GOVT_POR_REAL_AMT;
        w_Ledger.CLIENT_POREAL_AMT    := idx.CLIENT_POR_INT_REAL_AMT;
        pipe row(w_Ledger);
      
      end loop;
    else
      begin
        select 0,
               'BF',
               CUM_PRIN_BAL,
               CUM_INT_BAL,
               CUM_PRIN_INST_OV * (-1),
               cum_n_int_inst_ov * (-1),
               (CUM_PRIN_INST_OV + cum_n_int_inst_ov) * (-1) Total,
               PRIN_INST,
               INT_INST,
               PRIN_INST + INT_INST
          into w_Ledger.Serial,
               w_Ledger.month,
               w_Ledger.ADJ_PRIN_BAL,
               w_Ledger.ADJ_INT_BAL,
               w_Ledger.PRIN_INST_OV,
               w_Ledger.INT_INST_OV,
               w_Ledger.TOTAL,
               w_Ledger.PRIN_INST,
               w_Ledger.INT_INST,
               w_Ledger.total_INST
          from yr_end_bal@isfdb b
         where b.loan_code = p_loan_code
           and b.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
               SUBSTR(p_fin_year, 1, 4)
           and loc_code = p_loc_code;
      
      exception
        when others then
          w_Ledger.Serial       := 0;
          w_Ledger.month        := 'BF';
          w_Ledger.ADJ_PRIN_BAL := 0;
          w_Ledger.ADJ_INT_BAL  := 0;
          w_Ledger.PRIN_INST_OV := 0;
          w_Ledger.INT_INST_OV  := 0;
          w_Ledger.TOTAL        := 0;
        
      end;
      select LN_CRITERIA
        into w_Ledger.LN_CRITERIA
        from tmp_rpt_bal@isfdb b
       where b.loan_code = p_loan_code
         and b.fin_year = p_fin_year
         and loc_code = p_loc_code;
    
      select CUR_PRIN_REAL,
             CUR_INT_REAL,
             CUR_LUMP_REAL,
             CUR_PEN_REAL,
             CUR_INT_CHARGE,
             CUR_PEN_CHARGED,
             CUR_IDCP_AMT,
             CUM_PRIN_INST_NO_OV * (-1),
             CUM_PRIN_INST_OV * (-1),
             CUM_INT_INST_NO_OV * (-1),
             cum_n_int_inst_ov * (-1),
             CUM_LUMP_INST * (-1),
             CUR_PRIN_DR,
             CUR_PRIN_CR,
             CUR_INT_DR,
             CUR_INT_CR,
             CUM_PRIN_BAL,
             CUM_INT_BAL,
             PRIN_INST,
             INT_INST,
             PRIN_INST + INT_INST,
             repay_date
        into w_Ledger.CUR_PRIN_REAL,
             w_Ledger.CUR_INT_REAL,
             w_Ledger.CUR_LUMP_REAL,
             w_Ledger.CUR_PEN_REAL,
             w_Ledger.CUR_INT_CHARGE,
             w_Ledger.CUR_PEN_CHARGED,
             w_Ledger.CUR_IDCP_AMT,
             w_Ledger.CUM_PRIN_INST_NO_OV,
             w_Ledger.CUM_PRIN_INST_OV,
             w_Ledger.CUM_INT_INST_NO_OV,
             w_Ledger.cum_int_inst_ov,
             w_Ledger.CUM_LUMP_INST,
             w_Ledger.CUR_PRIN_DR,
             w_Ledger.CUR_PRIN_CR,
             w_Ledger.CUR_INT_DR,
             w_Ledger.CUR_INT_CR,
             w_Ledger.CUM_PRIN_BAL,
             w_Ledger.CUM_INT_BAL,
             w_Ledger.PRIN_INST,
             w_Ledger.INT_INST,
             w_Ledger.total_INST,
             w_Ledger.REPAY_DATE
        from tmp_rpt_bal@isfdb b
       where b.loan_code = p_loan_code
         and b.fin_year = p_fin_year
         and loc_code = p_loc_code;
    
      pipe row(w_Ledger);
    
      for idx in (SELECT TRANS_ID,
                         r.BK_CODE,
                         r.PUR_CODE TRANS_TYPE,
                         r.REF_NO,
                         r.TRANS_DATE,
                         r.REAL_AMT, --r.,
                         SUBSTR(r.PERIOD, 1, 3) MONTH,
                         r.PRIN_REAL,
                         r.PRIN_DRCR,
                         r.ADJ_PRIN_BAL,
                         r.INT_CHARGED,
                         r.PEN_INT_AMT,
                         r.INT_DRCR,
                         r.INT_REAL,
                         r.ADJ_INT_BAL,
                         r.PRIN_INST_OV * -1 AS Prin_Inst_ov,
                         r.INT_INST_OV * -1 AS INT_INST_OV,
                         (NVL(r.PRIN_INST_OV, 0) + NVL(r.INT_INST_OV, 0)) * (-1) AS total,
                         y.PREV_CUM_PRIN_BAL,
                         y.PREV_CUM_PEN_INT_AMT,
                         y.PREV_CUM_INT_BAL,
                         y.PREV_CUM_PRIN_INST_OV * -1 AS prev_Prin_Inst_ov,
                         y.PREV_cum_int_inst_ov * -1 AS prev_INT_INST_OV,
                         (NVL(y.PREV_CUM_PRIN_INST_OV, 0) +
                         NVL(y.PREV_cum_int_inst_ov, 0)) * (-1) AS prev_total,
                         0 GOVT_POR_REAL_AMT,
                         0 CLIENT_POR_INT_REAL_AMT
                  
                    FROM rpt_to_date@isfdb r, tmp_rpt_bal@isfdb y
                   WHERE r.loan_code = y.LOAN_CODE
                     AND r.loc_code = y.Loc_code
                     AND y.FIN_YEAR = p_fin_year
                     AND r.FIN_YEAR = p_fin_year
                     AND r.loc_code = p_loc_code
                     AND r.loan_code = p_loan_code
                   ORDER BY r.TRANS_ID, r.TRANS_DATE) loop
        w_Ledger.Serial               := idx.trans_id;
        w_Ledger.BK_CODE              := idx.BK_CODE;
        w_Ledger.TRANS_TYPE           := idx.TRANS_TYPE;
        w_Ledger.REF_NO               := idx.REF_NO;
        w_Ledger.TRANS_DATE           := idx.TRANS_DATE;
        w_Ledger.REAL_AMT             := idx.REAL_AMT;
        w_Ledger.MONTH                := idx.MONTH;
        w_Ledger.PRIN_REAL            := idx.PRIN_REAL;
        w_Ledger.PRIN_DRCR            := idx.PRIN_DRCR;
        w_Ledger.ADJ_PRIN_BAL         := idx.ADJ_PRIN_BAL;
        w_Ledger.INT_CHARGED          := idx.INT_CHARGED;
        w_Ledger.PEN_INT_AMT          := idx.PEN_INT_AMT;
        w_Ledger.INT_DRCR             := idx.INT_DRCR;
        w_Ledger.INT_REAL             := idx.INT_REAL;
        w_Ledger.ADJ_INT_BAL          := idx.ADJ_INT_BAL;
        w_Ledger.PRIN_INST_OV         := idx.PRIN_INST_OV;
        w_Ledger.INT_INST_OV          := idx.INT_INST_OV;
        w_Ledger.TOTAL                := idx.TOTAL;
        w_Ledger.PREV_CUM_PRIN_BAL    := idx.PREV_CUM_PRIN_BAL;
        w_Ledger.PREV_CUM_PEN_INT_AMT := idx.PREV_CUM_PEN_INT_AMT;
        w_Ledger.PREV_CUM_INT_BAL     := idx.PREV_CUM_INT_BAL;
        w_Ledger.PREV_PRIN_INST_OV    := idx.PREV_PRIN_INST_OV;
        w_Ledger.PREV_INT_INST_OV     := idx.PREV_INT_INST_OV;
        w_Ledger.PREV_TOTAL           := idx.PREV_TOTAL;
        w_Ledger.GOV_POREAL_AMT       := idx.GOVT_POR_REAL_AMT;
        w_Ledger.CLIENT_POREAL_AMT    := idx.CLIENT_POR_INT_REAL_AMT;
        pipe row(w_Ledger);
      
      end loop;
    end if;
  end fn_get_personal_stmt_isf;

  function fn_get_personal_stmt_emi(p_loc_code    in varchar2,
                                    p_loan_code   in varchar2,
                                    p_fin_year    in varchar2,
                                    p_report_type in varchar2)
    return V_Ledger
    pipelined is
    w_Ledger Ledger;
  
  begin
    select LOAN_CODE,
           LOAN_RESC,
           LEGAL_ACT,
           LOC_CODE,
           SANC_DATE,
           SANC_AMT,
           PRIN_INST,
           INT_INST,
           PRIN_INST + INT_INST,
           REPAY_DATE,
           INT_RATE,
           NAME1 || ' ' || NAME2 Name,
           M_ADD1 || M_ADD2 || M_ADD3 Address,
           LOAN_PERIOD,
           '' PRL_OR_LPR_DATE,
           0 GS_PERIOD_MONTH,
           0 GS_INT_AMT,
           0 GS_INT_RATE,
           decode(RS_NO, '', '', 'Reschedule No :' || RS_NO) RS_NO,
           decode(RS_START_DATE,
                  '',
                  '',
                  'Reschedule Start :' ||
                  to_char(RS_START_DATE, 'DD/MM/YYYY')) RS_START_DATE,
           decode(rs_EMI_AMT, '', '', 'Rescheduled EMI : ' || rs_EMI_AMT) rs_EMI_AMT,
           decode(REFIX_NO,
                  '',
                  '',
                  'Refix No:' || REFIX_NO || ', Start Date: ' ||
                  to_char(REFIX_START, 'DD/MM/YYYY') || ', Int. Rate:' ||
                  REFIX_INT_RATE || ', EMI:' || REFIX_EMI) Refix_detail
    
      into w_Ledger.LOAN_CODE,
           w_Ledger.LOAN_RESC,
           w_Ledger.LEGAL_ACT,
           w_Ledger.LOC_CODE,
           w_Ledger.SANC_DATE,
           w_Ledger.SANC_AMT,
           w_Ledger.PRIN_INST,
           w_Ledger.INT_INST,
           w_Ledger.total_INST,
           w_Ledger.REPAY_DATE,
           w_Ledger.INT_RATE,
           w_Ledger.NAME,
           w_Ledger.ADDRESS,
           w_Ledger.LOAN_PERIOD,
           w_Ledger.PRL_OR_LPR_DATE,
           w_Ledger.gracePeriod,
           w_Ledger.int_amt_by_gov,
           w_Ledger.int_rate_by_gov,
           w_Ledger.rs_no,
           w_Ledger.RS_Start,
           w_Ledger.RS_EMI,
           w_Ledger.Refix_description
      from loan_mas@emidb b
     where b.loc_code = p_loc_code
       and b.loan_code = p_loan_code;
  
    select sum(disb_amt)
      into w_Ledger.Disburse_AMT
      from disburse@emidb k
     where k.loc_code = p_loc_code
       and k.loan_code = p_loan_code;
  
    if p_report_type = 'F' then
    
      begin
        select 0,
               'BF',
               CUM_PRIN_BAL,
               CUM_INT_BAL,
               CUM_PRIN_INST_OV * (-1),
               cum_n_int_inst_ov * (-1),
               (CUM_PRIN_INST_OV + cum_n_int_inst_ov) * (-1) Total
        
          into w_Ledger.Serial,
               w_Ledger.month,
               w_Ledger.ADJ_PRIN_BAL,
               w_Ledger.ADJ_INT_BAL,
               w_Ledger.PRIN_INST_OV,
               w_Ledger.INT_INST_OV,
               w_Ledger.TOTAL
        
          from yr_end_bal@emidb b
         where b.loan_code = p_loan_code
           and b.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
               SUBSTR(p_fin_year, 1, 4)
           and loc_code = p_loc_code;
      
      exception
        when others then
          w_Ledger.Serial       := 0;
          w_Ledger.month        := 'BF';
          w_Ledger.ADJ_PRIN_BAL := 0;
          w_Ledger.ADJ_INT_BAL  := 0;
          w_Ledger.PRIN_INST_OV := 0;
          w_Ledger.INT_INST_OV  := 0;
          w_Ledger.TOTAL        := 0;
        
      end;
    
      select CUR_PRIN_REAL,
             CUR_INT_REAL,
             CUR_LUMP_REAL,
             CUR_PEN_REAL,
             CUR_INT_CHARGE,
             CUR_PEN_CHARGED,
             CUR_IDCP_AMT,
             CUM_PRIN_INST_NO_OV * (-1),
             CUM_PRIN_INST_OV * (-1),
             CUM_INT_INST_NO_OV * (-1),
             cum_n_int_inst_ov * (-1),
             CUM_LUMP_INST * (-1),
             CUR_PRIN_DR,
             CUR_PRIN_CR,
             CUR_INT_DR,
             CUR_INT_CR,
             CUM_PRIN_BAL,
             CUM_INT_BAL,
             LN_CRITERIA,
             PRIN_INST,
             INT_INST,
             PRIN_INST + INT_INST,
             REPAY_DATE
      
        into w_Ledger.CUR_PRIN_REAL,
             w_Ledger.CUR_INT_REAL,
             w_Ledger.CUR_LUMP_REAL,
             w_Ledger.CUR_PEN_REAL,
             w_Ledger.CUR_INT_CHARGE,
             w_Ledger.CUR_PEN_CHARGED,
             w_Ledger.CUR_IDCP_AMT,
             w_Ledger.CUM_PRIN_INST_NO_OV,
             w_Ledger.CUM_PRIN_INST_OV,
             w_Ledger.CUM_INT_INST_NO_OV,
             w_Ledger.cum_int_inst_ov,
             w_Ledger.CUM_LUMP_INST,
             w_Ledger.CUR_PRIN_DR,
             w_Ledger.CUR_PRIN_CR,
             w_Ledger.CUR_INT_DR,
             w_Ledger.CUR_INT_CR,
             w_Ledger.CUM_PRIN_BAL,
             w_Ledger.CUM_INT_BAL,
             w_Ledger.LN_CRITERIA,
             w_Ledger.PRIN_INST,
             w_Ledger.INT_INST,
             w_Ledger.total_INST,
             w_Ledger.REPAY_DATE
      
        from yr_end_bal@emidb b
       where b.loan_code = p_loan_code
         and b.fin_year = p_fin_year
         and loc_code = p_loc_code;
      pipe row(w_Ledger);
    
      for idx in (SELECT TRANS_ID,
                         r.BK_CODE,
                         r.PUR_CODE TRANS_TYPE,
                         r.REF_NO,
                         r.TRANS_DATE,
                         r.REAL_AMT, --r.,
                         SUBSTR(r.PERIOD, 1, 3) MONTH,
                         r.PRIN_REAL,
                         r.PRIN_DRCR,
                         r.ADJ_PRIN_BAL,
                         r.INT_CHARGED,
                         r.PEN_INT_AMT,
                         r.INT_DRCR,
                         r.INT_REAL,
                         r.ADJ_INT_BAL,
                         r.PRIN_INST_OV * -1 AS Prin_Inst_ov,
                         r.INT_INST_OV * -1 AS INT_INST_OV,
                         (NVL(r.PRIN_INST_OV, 0) + NVL(r.INT_INST_OV, 0)) * (-1) AS total,
                         y.PREV_CUM_PRIN_BAL,
                         y.PREV_CUM_PEN_INT_AMT,
                         y.PREV_CUM_INT_BAL,
                         y.PREV_CUM_PRIN_INST_OV * -1 AS prev_Prin_Inst_ov,
                         y.PREV_cum_int_inst_ov * -1 AS prev_INT_INST_OV,
                         (NVL(y.PREV_CUM_PRIN_INST_OV, 0) +
                         NVL(y.PREV_cum_int_inst_ov, 0)) * (-1) AS prev_total,
                         0 GOVT_POR_REAL_AMT,
                         0 CLIENT_POR_INT_REAL_AMT
                  
                    FROM TRANSACTION@emidb r, YR_END_BAL@emidb y
                   WHERE r.loan_code = y.LOAN_CODE
                     AND r.loc_code = y.Loc_code
                     AND y.FIN_YEAR = p_fin_year
                     AND r.FIN_YEAR = p_fin_year
                     AND r.loc_code = p_loc_code
                     AND r.loan_code = p_loan_code
                   ORDER BY r.TRANS_ID, r.TRANS_DATE) loop
        w_Ledger.Serial               := idx.trans_id;
        w_Ledger.BK_CODE              := idx.BK_CODE;
        w_Ledger.TRANS_TYPE           := idx.TRANS_TYPE;
        w_Ledger.REF_NO               := idx.REF_NO;
        w_Ledger.TRANS_DATE           := idx.TRANS_DATE;
        w_Ledger.REAL_AMT             := idx.REAL_AMT;
        w_Ledger.MONTH                := idx.MONTH;
        w_Ledger.PRIN_REAL            := idx.PRIN_REAL;
        w_Ledger.PRIN_DRCR            := idx.PRIN_DRCR;
        w_Ledger.ADJ_PRIN_BAL         := idx.ADJ_PRIN_BAL;
        w_Ledger.INT_CHARGED          := idx.INT_CHARGED;
        w_Ledger.PEN_INT_AMT          := idx.PEN_INT_AMT;
        w_Ledger.INT_DRCR             := idx.INT_DRCR;
        w_Ledger.INT_REAL             := idx.INT_REAL;
        w_Ledger.ADJ_INT_BAL          := idx.ADJ_INT_BAL;
        w_Ledger.PRIN_INST_OV         := idx.PRIN_INST_OV;
        w_Ledger.INT_INST_OV          := idx.INT_INST_OV;
        w_Ledger.TOTAL                := idx.TOTAL;
        w_Ledger.PREV_CUM_PRIN_BAL    := idx.PREV_CUM_PRIN_BAL;
        w_Ledger.PREV_CUM_PEN_INT_AMT := idx.PREV_CUM_PEN_INT_AMT;
        w_Ledger.PREV_CUM_INT_BAL     := idx.PREV_CUM_INT_BAL;
        w_Ledger.PREV_PRIN_INST_OV    := idx.PREV_PRIN_INST_OV;
        w_Ledger.PREV_INT_INST_OV     := idx.PREV_INT_INST_OV;
        w_Ledger.PREV_TOTAL           := idx.PREV_TOTAL;
        w_Ledger.GOV_POREAL_AMT       := idx.GOVT_POR_REAL_AMT;
        w_Ledger.CLIENT_POREAL_AMT    := idx.CLIENT_POR_INT_REAL_AMT;
        pipe row(w_Ledger);
      
      end loop;
    else
      begin
        select 0,
               'BF',
               CUM_PRIN_BAL,
               CUM_INT_BAL,
               CUM_PRIN_INST_OV * (-1),
               cum_n_int_inst_ov * (-1),
               (CUM_PRIN_INST_OV + cum_n_int_inst_ov) * (-1) Total
        
          into w_Ledger.Serial,
               w_Ledger.month,
               w_Ledger.ADJ_PRIN_BAL,
               w_Ledger.ADJ_INT_BAL,
               w_Ledger.PRIN_INST_OV,
               w_Ledger.INT_INST_OV,
               w_Ledger.TOTAL
        
          from yr_end_bal@emidb b
         where b.loan_code = p_loan_code
           and b.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
               SUBSTR(p_fin_year, 1, 4)
           and loc_code = p_loc_code;
      
      exception
        when others then
          w_Ledger.Serial       := 0;
          w_Ledger.month        := 'BF';
          w_Ledger.ADJ_PRIN_BAL := 0;
          w_Ledger.ADJ_INT_BAL  := 0;
          w_Ledger.PRIN_INST_OV := 0;
          w_Ledger.INT_INST_OV  := 0;
          w_Ledger.TOTAL        := 0;
        
      end;
      select LN_CRITERIA
        into w_Ledger.LN_CRITERIA
        from tmp_rpt_bal@emidb b
       where b.loan_code = p_loan_code
         and b.fin_year = p_fin_year
         and loc_code = p_loc_code;
    
      select CUR_PRIN_REAL,
             CUR_INT_REAL,
             CUR_LUMP_REAL,
             CUR_PEN_REAL,
             CUR_INT_CHARGE,
             CUR_PEN_CHARGED,
             CUR_IDCP_AMT,
             CUM_PRIN_INST_NO_OV * (-1),
             CUM_PRIN_INST_OV * (-1),
             CUM_INT_INST_NO_OV * (-1),
             cum_n_int_inst_ov * (-1),
             CUM_LUMP_INST * (-1),
             CUR_PRIN_DR,
             CUR_PRIN_CR,
             CUR_INT_DR,
             CUR_INT_CR,
             CUM_PRIN_BAL,
             CUM_INT_BAL,
             PRIN_INST,
             INT_INST,
             PRIN_INST + INT_INST,
             repay_date
        into w_Ledger.CUR_PRIN_REAL,
             w_Ledger.CUR_INT_REAL,
             w_Ledger.CUR_LUMP_REAL,
             w_Ledger.CUR_PEN_REAL,
             w_Ledger.CUR_INT_CHARGE,
             w_Ledger.CUR_PEN_CHARGED,
             w_Ledger.CUR_IDCP_AMT,
             w_Ledger.CUM_PRIN_INST_NO_OV,
             w_Ledger.CUM_PRIN_INST_OV,
             w_Ledger.CUM_INT_INST_NO_OV,
             w_Ledger.cum_int_inst_ov,
             w_Ledger.CUM_LUMP_INST,
             w_Ledger.CUR_PRIN_DR,
             w_Ledger.CUR_PRIN_CR,
             w_Ledger.CUR_INT_DR,
             w_Ledger.CUR_INT_CR,
             w_Ledger.CUM_PRIN_BAL,
             w_Ledger.CUM_INT_BAL,
             w_Ledger.PRIN_INST,
             w_Ledger.INT_INST,
             w_Ledger.total_INST,
             w_Ledger.REPAY_DATE
        from tmp_rpt_bal@emidb b
       where b.loan_code = p_loan_code
         and b.fin_year = p_fin_year
         and loc_code = p_loc_code;
    
      pipe row(w_Ledger);
    
      for idx in (SELECT TRANS_ID,
                         r.BK_CODE,
                         r.PUR_CODE TRANS_TYPE,
                         r.REF_NO,
                         r.TRANS_DATE,
                         r.REAL_AMT, --r.,
                         SUBSTR(r.PERIOD, 1, 3) MONTH,
                         r.PRIN_REAL,
                         r.PRIN_DRCR,
                         r.ADJ_PRIN_BAL,
                         r.INT_CHARGED,
                         r.PEN_INT_AMT,
                         r.INT_DRCR,
                         r.INT_REAL,
                         r.ADJ_INT_BAL,
                         r.PRIN_INST_OV * -1 AS Prin_Inst_ov,
                         r.INT_INST_OV * -1 AS INT_INST_OV,
                         (NVL(r.PRIN_INST_OV, 0) + NVL(r.INT_INST_OV, 0)) * (-1) AS total,
                         y.PREV_CUM_PRIN_BAL,
                         y.PREV_CUM_PEN_INT_AMT,
                         y.PREV_CUM_INT_BAL,
                         y.PREV_CUM_PRIN_INST_OV * -1 AS prev_Prin_Inst_ov,
                         y.PREV_cum_int_inst_ov * -1 AS prev_INT_INST_OV,
                         (NVL(y.PREV_CUM_PRIN_INST_OV, 0) +
                         NVL(y.PREV_cum_int_inst_ov, 0)) * (-1) AS prev_total,
                         0 GOVT_POR_REAL_AMT,
                         0 CLIENT_POR_INT_REAL_AMT
                  
                    FROM rpt_to_date@emidb r, tmp_rpt_bal@emidb y
                   WHERE r.loan_code = y.LOAN_CODE
                     AND r.loc_code = y.Loc_code
                     AND y.FIN_YEAR = p_fin_year
                     AND r.FIN_YEAR = p_fin_year
                     AND r.loc_code = p_loc_code
                     AND r.loan_code = p_loan_code
                   ORDER BY r.TRANS_ID, r.TRANS_DATE) loop
        w_Ledger.Serial               := idx.trans_id;
        w_Ledger.BK_CODE              := idx.BK_CODE;
        w_Ledger.TRANS_TYPE           := idx.TRANS_TYPE;
        w_Ledger.REF_NO               := idx.REF_NO;
        w_Ledger.TRANS_DATE           := idx.TRANS_DATE;
        w_Ledger.REAL_AMT             := idx.REAL_AMT;
        w_Ledger.MONTH                := idx.MONTH;
        w_Ledger.PRIN_REAL            := idx.PRIN_REAL;
        w_Ledger.PRIN_DRCR            := idx.PRIN_DRCR;
        w_Ledger.ADJ_PRIN_BAL         := idx.ADJ_PRIN_BAL;
        w_Ledger.INT_CHARGED          := idx.INT_CHARGED;
        w_Ledger.PEN_INT_AMT          := idx.PEN_INT_AMT;
        w_Ledger.INT_DRCR             := idx.INT_DRCR;
        w_Ledger.INT_REAL             := idx.INT_REAL;
        w_Ledger.ADJ_INT_BAL          := idx.ADJ_INT_BAL;
        w_Ledger.PRIN_INST_OV         := idx.PRIN_INST_OV;
        w_Ledger.INT_INST_OV          := idx.INT_INST_OV;
        w_Ledger.TOTAL                := idx.TOTAL;
        w_Ledger.PREV_CUM_PRIN_BAL    := idx.PREV_CUM_PRIN_BAL;
        w_Ledger.PREV_CUM_PEN_INT_AMT := idx.PREV_CUM_PEN_INT_AMT;
        w_Ledger.PREV_CUM_INT_BAL     := idx.PREV_CUM_INT_BAL;
        w_Ledger.PREV_PRIN_INST_OV    := idx.PREV_PRIN_INST_OV;
        w_Ledger.PREV_INT_INST_OV     := idx.PREV_INT_INST_OV;
        w_Ledger.PREV_TOTAL           := idx.PREV_TOTAL;
        w_Ledger.GOV_POREAL_AMT       := idx.GOVT_POR_REAL_AMT;
        w_Ledger.CLIENT_POREAL_AMT    := idx.CLIENT_POR_INT_REAL_AMT;
        pipe row(w_Ledger);
      
      end loop;
    end if;
  end fn_get_personal_stmt_emi;
  function fn_get_personal_stmt1_10(p_loc_code    in varchar2,
                                    p_loan_code   in varchar2,
                                    p_fin_year    in varchar2,
                                    p_report_type in varchar2)
    return V_Ledger
    pipelined is
    w_Ledger Ledger;
  
  begin
    select LOAN_CODE,
           LOAN_RESC,
           LEGAL_ACT,
           LOC_CODE,
           SANC_DATE,
           SANC_AMT,
           PRIN_INST,
           INT_INST,
           PRIN_INST + INT_INST,
           REPAY_DATE,
           INT_RATE,
           NAME1 || ' ' || NAME2 Name,
           M_ADD1 || M_ADD2 || M_ADD3 Address,
           LOAN_PERIOD,
           '' PRL_OR_LPR_DATE,
           0 GS_PERIOD_MONTH,
           0 GS_INT_AMT,
           0 GS_INT_RATE,
           '' RS_NO,
           '' RS_START_DATE,
           '' rs_EMI_AMT,
           ''
    
      into w_Ledger.LOAN_CODE,
           w_Ledger.LOAN_RESC,
           w_Ledger.LEGAL_ACT,
           w_Ledger.LOC_CODE,
           w_Ledger.SANC_DATE,
           w_Ledger.SANC_AMT,
           w_Ledger.PRIN_INST,
           w_Ledger.INT_INST,
           w_Ledger.total_INST,
           w_Ledger.REPAY_DATE,
           w_Ledger.INT_RATE,
           w_Ledger.NAME,
           w_Ledger.ADDRESS,
           w_Ledger.LOAN_PERIOD,
           w_Ledger.PRL_OR_LPR_DATE,
           w_Ledger.gracePeriod,
           w_Ledger.int_amt_by_gov,
           w_Ledger.int_rate_by_gov,
           w_Ledger.rs_no,
           w_Ledger.RS_Start,
           w_Ledger.RS_EMI,
           w_Ledger.Refix_description
      from loan_mas@BHBFC1_10 b
     where b.loc_code = p_loc_code
       and b.loan_code = p_loan_code;
  
    select sum(disb_amt)
      into w_Ledger.Disburse_AMT
      from disburse@BHBFC1_10 k
     where k.loc_code = p_loc_code
       and k.loan_code = p_loan_code;
  
    if p_report_type = 'F' then
    
      begin
        select 0,
               'BF',
               CUM_PRIN_BAL,
               CUM_INT_BAL,
               CUM_PRIN_INST_OV * (-1),
               CUM_INT_INST_OV * (-1),
               (CUM_PRIN_INST_OV + CUM_INT_INST_OV) * (-1) Total,
               CUM_DISB_AMT,
               PRIN_INST,
               INT_INST,
               PRIN_INST + INT_INST
        
          into w_Ledger.Serial,
               w_Ledger.month,
               w_Ledger.ADJ_PRIN_BAL,
               w_Ledger.ADJ_INT_BAL,
               w_Ledger.PRIN_INST_OV,
               w_Ledger.INT_INST_OV,
               w_Ledger.TOTAL,
               w_Ledger.Disburse_AMT,
               w_Ledger.PRIN_INST,
               w_Ledger.INT_INST,
               w_Ledger.total_INST
          from yr_end_bal@BHBFC1_10 b
         where b.loan_code = p_loan_code
           and b.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
               SUBSTR(p_fin_year, 1, 4)
           and loc_code = p_loc_code;
      
      exception
        when others then
          w_Ledger.Serial       := 0;
          w_Ledger.month        := 'BF';
          w_Ledger.ADJ_PRIN_BAL := 0;
          w_Ledger.ADJ_INT_BAL  := 0;
          w_Ledger.PRIN_INST_OV := 0;
          w_Ledger.INT_INST_OV  := 0;
          w_Ledger.TOTAL        := 0;
        
      end;
    
      select CUR_PRIN_REAL,
             CUR_INT_REAL,
             CUR_LUMP_REAL,
             CUR_PEN_REAL,
             CUR_INT_CHARGE,
             CUR_PEN_CHARGED,
             CUR_IDCP_AMT,
             CUM_PRIN_INST_NO_OV * (-1),
             CUM_PRIN_INST_OV * (-1),
             CUM_INT_INST_NO_OV * (-1),
             CUM_INT_INST_OV * (-1),
             CUM_LUMP_INST * (-1),
             CUR_PRIN_DR,
             CUR_PRIN_CR,
             CUR_INT_DR,
             CUR_INT_CR,
             CUM_PRIN_BAL,
             CUM_INT_BAL,
             LN_CRITERIA
      
        into w_Ledger.CUR_PRIN_REAL,
             w_Ledger.CUR_INT_REAL,
             w_Ledger.CUR_LUMP_REAL,
             w_Ledger.CUR_PEN_REAL,
             w_Ledger.CUR_INT_CHARGE,
             w_Ledger.CUR_PEN_CHARGED,
             w_Ledger.CUR_IDCP_AMT,
             w_Ledger.CUM_PRIN_INST_NO_OV,
             w_Ledger.CUM_PRIN_INST_OV,
             w_Ledger.CUM_INT_INST_NO_OV,
             w_Ledger.CUM_INT_INST_OV,
             w_Ledger.CUM_LUMP_INST,
             w_Ledger.CUR_PRIN_DR,
             w_Ledger.CUR_PRIN_CR,
             w_Ledger.CUR_INT_DR,
             w_Ledger.CUR_INT_CR,
             w_Ledger.CUM_PRIN_BAL,
             w_Ledger.CUM_INT_BAL,
             w_Ledger.LN_CRITERIA
        from yr_end_bal@BHBFC1_10 b
       where b.loan_code = p_loan_code
         and b.fin_year = p_fin_year
         and loc_code = p_loc_code;
      pipe row(w_Ledger);
    
      for idx in (SELECT TRANS_ID,
                         r.BK_CODE,
                         r.PUR_CODE TRANS_TYPE,
                         r.REF_NO,
                         r.TRANS_DATE,
                         r.REAL_AMT, --r.,
                         SUBSTR(r.PERIOD, 1, 3) MONTH,
                         r.PRIN_REAL,
                         r.PRIN_DRCR,
                         r.ADJ_PRIN_BAL,
                         r.INT_CHARGED,
                         r.PEN_INT_AMT,
                         r.INT_DRCR,
                         r.INT_REAL,
                         r.ADJ_INT_BAL,
                         r.PRIN_INST_OV * -1 AS Prin_Inst_ov,
                         r.INT_INST_OV * -1 AS INT_INST_OV,
                         (NVL(r.PRIN_INST_OV, 0) + NVL(r.INT_INST_OV, 0)) * (-1) AS total,
                         y.PREV_CUM_PRIN_BAL,
                         y.PREV_CUM_PEN_INT_AMT,
                         y.PREV_CUM_INT_BAL,
                         y.PREV_CUM_PRIN_INST_OV * -1 AS prev_Prin_Inst_ov,
                         y.PREV_CUM_INT_INST_OV * -1 AS prev_INT_INST_OV,
                         (NVL(y.PREV_CUM_PRIN_INST_OV, 0) +
                         NVL(y.PREV_CUM_INT_INST_OV, 0)) * (-1) AS prev_total,
                         0 GOVT_POR_REAL_AMT,
                         0 CLIENT_POR_INT_REAL_AMT
                  
                    FROM TRANSACTION@BHBFC1_10 r, YR_END_BAL@BHBFC1_10 y
                   WHERE r.loan_code = y.LOAN_CODE
                     AND r.loc_code = y.Loc_code
                     AND y.FIN_YEAR = p_fin_year
                     AND r.FIN_YEAR = p_fin_year
                     AND r.loc_code = p_loc_code
                     AND r.loan_code = p_loan_code
                   ORDER BY r.TRANS_ID, r.TRANS_DATE) loop
        w_Ledger.Serial               := idx.trans_id;
        w_Ledger.BK_CODE              := idx.BK_CODE;
        w_Ledger.TRANS_TYPE           := idx.TRANS_TYPE;
        w_Ledger.REF_NO               := idx.REF_NO;
        w_Ledger.TRANS_DATE           := idx.TRANS_DATE;
        w_Ledger.REAL_AMT             := idx.REAL_AMT;
        w_Ledger.MONTH                := idx.MONTH;
        w_Ledger.PRIN_REAL            := idx.PRIN_REAL;
        w_Ledger.PRIN_DRCR            := idx.PRIN_DRCR;
        w_Ledger.ADJ_PRIN_BAL         := idx.ADJ_PRIN_BAL;
        w_Ledger.INT_CHARGED          := idx.INT_CHARGED;
        w_Ledger.PEN_INT_AMT          := idx.PEN_INT_AMT;
        w_Ledger.INT_DRCR             := idx.INT_DRCR;
        w_Ledger.INT_REAL             := idx.INT_REAL;
        w_Ledger.ADJ_INT_BAL          := idx.ADJ_INT_BAL;
        w_Ledger.PRIN_INST_OV         := idx.PRIN_INST_OV;
        w_Ledger.INT_INST_OV          := idx.INT_INST_OV;
        w_Ledger.TOTAL                := idx.TOTAL;
        w_Ledger.PREV_CUM_PRIN_BAL    := idx.PREV_CUM_PRIN_BAL;
        w_Ledger.PREV_CUM_PEN_INT_AMT := idx.PREV_CUM_PEN_INT_AMT;
        w_Ledger.PREV_CUM_INT_BAL     := idx.PREV_CUM_INT_BAL;
        w_Ledger.PREV_PRIN_INST_OV    := idx.PREV_PRIN_INST_OV;
        w_Ledger.PREV_INT_INST_OV     := idx.PREV_INT_INST_OV;
        w_Ledger.PREV_TOTAL           := idx.PREV_TOTAL;
        w_Ledger.GOV_POREAL_AMT       := idx.GOVT_POR_REAL_AMT;
        w_Ledger.CLIENT_POREAL_AMT    := idx.CLIENT_POR_INT_REAL_AMT;
        pipe row(w_Ledger);
      
      end loop;
    else
      begin
        select 0,
               'BF',
               CUM_PRIN_BAL,
               CUM_INT_BAL,
               CUM_PRIN_INST_OV * (-1),
               CUM_INT_INST_OV * (-1),
               (CUM_PRIN_INST_OV + CUM_INT_INST_OV) * (-1) Total,
               CUM_DISB_AMT,
               PRIN_INST,
               INT_INST,
               PRIN_INST + INT_INST
          into w_Ledger.Serial,
               w_Ledger.month,
               w_Ledger.ADJ_PRIN_BAL,
               w_Ledger.ADJ_INT_BAL,
               w_Ledger.PRIN_INST_OV,
               w_Ledger.INT_INST_OV,
               w_Ledger.TOTAL,
               w_Ledger.Disburse_AMT,
               w_Ledger.PRIN_INST,
               w_Ledger.INT_INST,
               w_Ledger.total_INST
          from yr_end_bal@BHBFC1_10 b
         where b.loan_code = p_loan_code
           and b.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
               SUBSTR(p_fin_year, 1, 4)
           and loc_code = p_loc_code;
      
      exception
        when others then
          w_Ledger.Serial       := 0;
          w_Ledger.month        := 'BF';
          w_Ledger.ADJ_PRIN_BAL := 0;
          w_Ledger.ADJ_INT_BAL  := 0;
          w_Ledger.PRIN_INST_OV := 0;
          w_Ledger.INT_INST_OV  := 0;
          w_Ledger.TOTAL        := 0;
        
      end;
      select LN_CRITERIA
        into w_Ledger.LN_CRITERIA
        from tmp_rpt_bal@BHBFC1_10 b
       where b.loan_code = p_loan_code
         and b.fin_year = p_fin_year
         and loc_code = p_loc_code;
    
      select CUR_PRIN_REAL,
             CUR_INT_REAL,
             CUR_LUMP_REAL,
             CUR_PEN_REAL,
             CUR_INT_CHARGE,
             CUR_PEN_CHARGED,
             CUR_IDCP_AMT,
             CUM_PRIN_INST_NO_OV * (-1),
             CUM_PRIN_INST_OV * (-1),
             CUM_INT_INST_NO_OV * (-1),
             CUM_INT_INST_OV * (-1),
             CUM_LUMP_INST * (-1),
             CUR_PRIN_DR,
             CUR_PRIN_CR,
             CUR_INT_DR,
             CUR_INT_CR,
             CUM_PRIN_BAL,
             CUM_INT_BAL
        into w_Ledger.CUR_PRIN_REAL,
             w_Ledger.CUR_INT_REAL,
             w_Ledger.CUR_LUMP_REAL,
             w_Ledger.CUR_PEN_REAL,
             w_Ledger.CUR_INT_CHARGE,
             w_Ledger.CUR_PEN_CHARGED,
             w_Ledger.CUR_IDCP_AMT,
             w_Ledger.CUM_PRIN_INST_NO_OV,
             w_Ledger.CUM_PRIN_INST_OV,
             w_Ledger.CUM_INT_INST_NO_OV,
             w_Ledger.CUM_INT_INST_OV,
             w_Ledger.CUM_LUMP_INST,
             w_Ledger.CUR_PRIN_DR,
             w_Ledger.CUR_PRIN_CR,
             w_Ledger.CUR_INT_DR,
             w_Ledger.CUR_INT_CR,
             w_Ledger.CUM_PRIN_BAL,
             w_Ledger.CUM_INT_BAL
      
        from tmp_rpt_bal@BHBFC1_10 b
       where b.loan_code = p_loan_code
         and b.fin_year = p_fin_year
         and loc_code = p_loc_code;
    
      pipe row(w_Ledger);
    
      for idx in (SELECT TRANS_ID,
                         r.BK_CODE,
                         r.PUR_CODE TRANS_TYPE,
                         r.REF_NO,
                         r.TRANS_DATE,
                         r.REAL_AMT, --r.,
                         SUBSTR(r.PERIOD, 1, 3) MONTH,
                         r.PRIN_REAL,
                         r.PRIN_DRCR,
                         r.ADJ_PRIN_BAL,
                         r.INT_CHARGED,
                         r.PEN_INT_AMT,
                         r.INT_DRCR,
                         r.INT_REAL,
                         r.ADJ_INT_BAL,
                         r.PRIN_INST_OV * -1 AS Prin_Inst_ov,
                         r.INT_INST_OV * -1 AS INT_INST_OV,
                         (NVL(r.PRIN_INST_OV, 0) + NVL(r.INT_INST_OV, 0)) * (-1) AS total,
                         y.PREV_CUM_PRIN_BAL,
                         y.PREV_CUM_PEN_INT_AMT,
                         y.PREV_CUM_INT_BAL,
                         y.PREV_CUM_PRIN_INST_OV * -1 AS prev_Prin_Inst_ov,
                         y.PREV_CUM_INT_INST_OV * -1 AS prev_INT_INST_OV,
                         (NVL(y.PREV_CUM_PRIN_INST_OV, 0) +
                         NVL(y.PREV_CUM_INT_INST_OV, 0)) * (-1) AS prev_total,
                         0 GOVT_POR_REAL_AMT,
                         0 CLIENT_POR_INT_REAL_AMT
                  
                    FROM rpt_to_date@BHBFC1_10 r, tmp_rpt_bal@BHBFC1_10 y
                   WHERE r.loan_code = y.LOAN_CODE
                     AND r.loc_code = y.Loc_code
                     AND y.FIN_YEAR = p_fin_year
                     AND r.FIN_YEAR = p_fin_year
                     AND r.loc_code = p_loc_code
                     AND r.loan_code = p_loan_code
                   ORDER BY r.TRANS_ID, r.TRANS_DATE) loop
        w_Ledger.Serial               := idx.trans_id;
        w_Ledger.BK_CODE              := idx.BK_CODE;
        w_Ledger.TRANS_TYPE           := idx.TRANS_TYPE;
        w_Ledger.REF_NO               := idx.REF_NO;
        w_Ledger.TRANS_DATE           := idx.TRANS_DATE;
        w_Ledger.REAL_AMT             := idx.REAL_AMT;
        w_Ledger.MONTH                := idx.MONTH;
        w_Ledger.PRIN_REAL            := idx.PRIN_REAL;
        w_Ledger.PRIN_DRCR            := idx.PRIN_DRCR;
        w_Ledger.ADJ_PRIN_BAL         := idx.ADJ_PRIN_BAL;
        w_Ledger.INT_CHARGED          := idx.INT_CHARGED;
        w_Ledger.PEN_INT_AMT          := idx.PEN_INT_AMT;
        w_Ledger.INT_DRCR             := idx.INT_DRCR;
        w_Ledger.INT_REAL             := idx.INT_REAL;
        w_Ledger.ADJ_INT_BAL          := idx.ADJ_INT_BAL;
        w_Ledger.PRIN_INST_OV         := idx.PRIN_INST_OV;
        w_Ledger.INT_INST_OV          := idx.INT_INST_OV;
        w_Ledger.TOTAL                := idx.TOTAL;
        w_Ledger.PREV_CUM_PRIN_BAL    := idx.PREV_CUM_PRIN_BAL;
        w_Ledger.PREV_CUM_PEN_INT_AMT := idx.PREV_CUM_PEN_INT_AMT;
        w_Ledger.PREV_CUM_INT_BAL     := idx.PREV_CUM_INT_BAL;
        w_Ledger.PREV_PRIN_INST_OV    := idx.PREV_PRIN_INST_OV;
        w_Ledger.PREV_INT_INST_OV     := idx.PREV_INT_INST_OV;
        w_Ledger.PREV_TOTAL           := idx.PREV_TOTAL;
        w_Ledger.GOV_POREAL_AMT       := idx.GOVT_POR_REAL_AMT;
        w_Ledger.CLIENT_POREAL_AMT    := idx.CLIENT_POR_INT_REAL_AMT;
        pipe row(w_Ledger);
      
      end loop;
    end if;
  end fn_get_personal_stmt1_10;
  function fn_get_personal_stmt(p_loc_code    in varchar2,
                                p_loan_code   in varchar2,
                                p_fin_year    in varchar2,
                                p_report_type in varchar2) return V_Ledger
    pipelined is
    w_Ledger Ledger;
  
  begin
    select LOAN_CODE,
           LOAN_RESC,
           LEGAL_ACT,
           LOC_CODE,
           SANC_DATE,
           SANC_AMT,
           PRIN_INST,
           INT_INST,
           PRIN_INST + INT_INST,
           REPAY_DATE,
           INT_RATE,
           NAME1 || ' ' || NAME2 Name,
           M_ADD1 || M_ADD2 || M_ADD3 Address,
           LOAN_PERIOD,
           '' PRL_OR_LPR_DATE,
           0 GS_PERIOD_MONTH,
           0 GS_INT_AMT,
           0 GS_INT_RATE,
           '' RS_NO,
           '' RS_START_DATE,
           '' rs_EMI_AMT,
           decode(REFIX_NO,
                  '',
                  '',
                  'Refix No:' || REFIX_NO || ', Start Date: ' ||
                  to_char(REFIX_START, 'DD/MM/YYYY') || ',Int. Rate: ' ||
                  REFIX_INT_RATE || ', Prin Inst:' || REFIX_PRIN_INST ||
                  ', Int Inst:' || REFIX_INT_INST)
    
      into w_Ledger.LOAN_CODE,
           w_Ledger.LOAN_RESC,
           w_Ledger.LEGAL_ACT,
           w_Ledger.LOC_CODE,
           w_Ledger.SANC_DATE,
           w_Ledger.SANC_AMT,
           w_Ledger.PRIN_INST,
           w_Ledger.INT_INST,
           w_Ledger.total_INST,
           w_Ledger.REPAY_DATE,
           w_Ledger.INT_RATE,
           w_Ledger.NAME,
           w_Ledger.ADDRESS,
           w_Ledger.LOAN_PERIOD,
           w_Ledger.PRL_OR_LPR_DATE,
           w_Ledger.gracePeriod,
           w_Ledger.int_amt_by_gov,
           w_Ledger.int_rate_by_gov,
           w_Ledger.rs_no,
           w_Ledger.RS_Start,
           w_Ledger.RS_EMI,
           w_Ledger.Refix_description
      from loan_mas@olddb b
     where b.loc_code = p_loc_code
       and b.loan_code = p_loan_code;
  
    select sum(disb_amt)
      into w_Ledger.Disburse_AMT
      from disburse@olddb k
     where k.loc_code = p_loc_code
       and k.loan_code = p_loan_code;
  
    if p_report_type = 'F' then
    
      begin
        select 0,
               'BF',
               CUM_PRIN_BAL,
               CUM_INT_BAL,
               CUM_PRIN_INST_OV * (-1),
               CUM_INT_INST_OV * (-1),
               (CUM_PRIN_INST_OV + CUM_INT_INST_OV) * (-1) Total,
               CUM_DISB_AMT,
               PRIN_INST,
               INT_INST,
               PRIN_INST + INT_INST
        
          into w_Ledger.Serial,
               w_Ledger.month,
               w_Ledger.ADJ_PRIN_BAL,
               w_Ledger.ADJ_INT_BAL,
               w_Ledger.PRIN_INST_OV,
               w_Ledger.INT_INST_OV,
               w_Ledger.TOTAL,
               w_Ledger.Disburse_AMT,
               w_Ledger.PRIN_INST,
               w_Ledger.INT_INST,
               w_Ledger.total_INST
          from yr_end_bal@olddb b
         where b.loan_code = p_loan_code
           and b.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
               SUBSTR(p_fin_year, 1, 4)
           and loc_code = p_loc_code;
      
      exception
        when others then
          w_Ledger.Serial       := 0;
          w_Ledger.month        := 'BF';
          w_Ledger.ADJ_PRIN_BAL := 0;
          w_Ledger.ADJ_INT_BAL  := 0;
          w_Ledger.PRIN_INST_OV := 0;
          w_Ledger.INT_INST_OV  := 0;
          w_Ledger.TOTAL        := 0;
        
      end;
    
      select CUR_PRIN_REAL,
             CUR_INT_REAL,
             CUR_LUMP_REAL,
             CUR_PEN_REAL,
             CUR_INT_CHARGE,
             CUR_PEN_CHARGED,
             CUR_IDCP_AMT,
             CUM_PRIN_INST_NO_OV * (-1),
             CUM_PRIN_INST_OV * (-1),
             CUM_INT_INST_NO_OV * (-1),
             CUM_INT_INST_OV * (-1),
             CUM_LUMP_INST * (-1),
             CUR_PRIN_DR,
             CUR_PRIN_CR,
             CUR_INT_DR,
             CUR_INT_CR,
             CUM_PRIN_BAL,
             CUM_INT_BAL,
             LN_CRITERIA
      
        into w_Ledger.CUR_PRIN_REAL,
             w_Ledger.CUR_INT_REAL,
             w_Ledger.CUR_LUMP_REAL,
             w_Ledger.CUR_PEN_REAL,
             w_Ledger.CUR_INT_CHARGE,
             w_Ledger.CUR_PEN_CHARGED,
             w_Ledger.CUR_IDCP_AMT,
             w_Ledger.CUM_PRIN_INST_NO_OV,
             w_Ledger.CUM_PRIN_INST_OV,
             w_Ledger.CUM_INT_INST_NO_OV,
             w_Ledger.CUM_INT_INST_OV,
             w_Ledger.CUM_LUMP_INST,
             w_Ledger.CUR_PRIN_DR,
             w_Ledger.CUR_PRIN_CR,
             w_Ledger.CUR_INT_DR,
             w_Ledger.CUR_INT_CR,
             w_Ledger.CUM_PRIN_BAL,
             w_Ledger.CUM_INT_BAL,
             w_Ledger.LN_CRITERIA
        from yr_end_bal@olddb b
       where b.loan_code = p_loan_code
         and b.fin_year = p_fin_year
         and loc_code = p_loc_code;
      pipe row(w_Ledger);
    
      for idx in (SELECT TRANS_ID,
                         r.BK_CODE,
                         r.PUR_CODE TRANS_TYPE,
                         r.REF_NO,
                         r.TRANS_DATE,
                         r.REAL_AMT, --r.,
                         SUBSTR(r.PERIOD, 1, 3) MONTH,
                         r.PRIN_REAL,
                         r.PRIN_DRCR,
                         r.ADJ_PRIN_BAL,
                         r.INT_CHARGED,
                         r.PEN_INT_AMT,
                         r.INT_DRCR,
                         r.INT_REAL,
                         r.ADJ_INT_BAL,
                         r.PRIN_INST_OV * -1 AS Prin_Inst_ov,
                         r.INT_INST_OV * -1 AS INT_INST_OV,
                         (NVL(r.PRIN_INST_OV, 0) + NVL(r.INT_INST_OV, 0)) * (-1) AS total,
                         y.PREV_CUM_PRIN_BAL,
                         y.PREV_CUM_PEN_INT_AMT,
                         y.PREV_CUM_INT_BAL,
                         y.PREV_CUM_PRIN_INST_OV * -1 AS prev_Prin_Inst_ov,
                         y.PREV_CUM_INT_INST_OV * -1 AS prev_INT_INST_OV,
                         (NVL(y.PREV_CUM_PRIN_INST_OV, 0) +
                         NVL(y.PREV_CUM_INT_INST_OV, 0)) * (-1) AS prev_total,
                         0 GOVT_POR_REAL_AMT,
                         0 CLIENT_POR_INT_REAL_AMT
                  
                    FROM TRANSACTION@olddb r, YR_END_BAL@olddb y
                   WHERE r.loan_code = y.LOAN_CODE
                     AND r.loc_code = y.Loc_code
                     AND y.FIN_YEAR = p_fin_year
                     AND r.FIN_YEAR = p_fin_year
                     AND r.loc_code = p_loc_code
                     AND r.loan_code = p_loan_code
                   ORDER BY r.TRANS_ID, r.TRANS_DATE) loop
        w_Ledger.Serial               := idx.trans_id;
        w_Ledger.BK_CODE              := idx.BK_CODE;
        w_Ledger.TRANS_TYPE           := idx.TRANS_TYPE;
        w_Ledger.REF_NO               := idx.REF_NO;
        w_Ledger.TRANS_DATE           := idx.TRANS_DATE;
        w_Ledger.REAL_AMT             := idx.REAL_AMT;
        w_Ledger.MONTH                := idx.MONTH;
        w_Ledger.PRIN_REAL            := idx.PRIN_REAL;
        w_Ledger.PRIN_DRCR            := idx.PRIN_DRCR;
        w_Ledger.ADJ_PRIN_BAL         := idx.ADJ_PRIN_BAL;
        w_Ledger.INT_CHARGED          := idx.INT_CHARGED;
        w_Ledger.PEN_INT_AMT          := idx.PEN_INT_AMT;
        w_Ledger.INT_DRCR             := idx.INT_DRCR;
        w_Ledger.INT_REAL             := idx.INT_REAL;
        w_Ledger.ADJ_INT_BAL          := idx.ADJ_INT_BAL;
        w_Ledger.PRIN_INST_OV         := idx.PRIN_INST_OV;
        w_Ledger.INT_INST_OV          := idx.INT_INST_OV;
        w_Ledger.TOTAL                := idx.TOTAL;
        w_Ledger.PREV_CUM_PRIN_BAL    := idx.PREV_CUM_PRIN_BAL;
        w_Ledger.PREV_CUM_PEN_INT_AMT := idx.PREV_CUM_PEN_INT_AMT;
        w_Ledger.PREV_CUM_INT_BAL     := idx.PREV_CUM_INT_BAL;
        w_Ledger.PREV_PRIN_INST_OV    := idx.PREV_PRIN_INST_OV;
        w_Ledger.PREV_INT_INST_OV     := idx.PREV_INT_INST_OV;
        w_Ledger.PREV_TOTAL           := idx.PREV_TOTAL;
        w_Ledger.GOV_POREAL_AMT       := idx.GOVT_POR_REAL_AMT;
        w_Ledger.CLIENT_POREAL_AMT    := idx.CLIENT_POR_INT_REAL_AMT;
        pipe row(w_Ledger);
      
      end loop;
    else
      begin
        select 0,
               'BF',
               CUM_PRIN_BAL,
               CUM_INT_BAL,
               CUM_PRIN_INST_OV * (-1),
               CUM_INT_INST_OV * (-1),
               (CUM_PRIN_INST_OV + CUM_INT_INST_OV) * (-1) Total,
               CUM_DISB_AMT,
               PRIN_INST,
               INT_INST,
               PRIN_INST + INT_INST
          into w_Ledger.Serial,
               w_Ledger.month,
               w_Ledger.ADJ_PRIN_BAL,
               w_Ledger.ADJ_INT_BAL,
               w_Ledger.PRIN_INST_OV,
               w_Ledger.INT_INST_OV,
               w_Ledger.TOTAL,
               w_Ledger.Disburse_AMT,
               w_Ledger.PRIN_INST,
               w_Ledger.INT_INST,
               w_Ledger.total_INST
          from yr_end_bal@olddb b
         where b.loan_code = p_loan_code
           and b.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
               SUBSTR(p_fin_year, 1, 4)
           and loc_code = p_loc_code;
      
      exception
        when others then
          w_Ledger.Serial       := 0;
          w_Ledger.month        := 'BF';
          w_Ledger.ADJ_PRIN_BAL := 0;
          w_Ledger.ADJ_INT_BAL  := 0;
          w_Ledger.PRIN_INST_OV := 0;
          w_Ledger.INT_INST_OV  := 0;
          w_Ledger.TOTAL        := 0;
        
      end;
      select LN_CRITERIA
        into w_Ledger.LN_CRITERIA
        from tmp_rpt_bal@olddb b
       where b.loan_code = p_loan_code
         and b.fin_year = p_fin_year
         and loc_code = p_loc_code;
    
      select CUR_PRIN_REAL,
             CUR_INT_REAL,
             CUR_LUMP_REAL,
             CUR_PEN_REAL,
             CUR_INT_CHARGE,
             CUR_PEN_CHARGED,
             CUR_IDCP_AMT,
             CUM_PRIN_INST_NO_OV * (-1),
             CUM_PRIN_INST_OV * (-1),
             CUM_INT_INST_NO_OV * (-1),
             CUM_INT_INST_OV * (-1),
             CUM_LUMP_INST * (-1),
             CUR_PRIN_DR,
             CUR_PRIN_CR,
             CUR_INT_DR,
             CUR_INT_CR,
             CUM_PRIN_BAL,
             CUM_INT_BAL
        into w_Ledger.CUR_PRIN_REAL,
             w_Ledger.CUR_INT_REAL,
             w_Ledger.CUR_LUMP_REAL,
             w_Ledger.CUR_PEN_REAL,
             w_Ledger.CUR_INT_CHARGE,
             w_Ledger.CUR_PEN_CHARGED,
             w_Ledger.CUR_IDCP_AMT,
             w_Ledger.CUM_PRIN_INST_NO_OV,
             w_Ledger.CUM_PRIN_INST_OV,
             w_Ledger.CUM_INT_INST_NO_OV,
             w_Ledger.CUM_INT_INST_OV,
             w_Ledger.CUM_LUMP_INST,
             w_Ledger.CUR_PRIN_DR,
             w_Ledger.CUR_PRIN_CR,
             w_Ledger.CUR_INT_DR,
             w_Ledger.CUR_INT_CR,
             w_Ledger.CUM_PRIN_BAL,
             w_Ledger.CUM_INT_BAL
      
        from tmp_rpt_bal@olddb b
       where b.loan_code = p_loan_code
         and b.fin_year = p_fin_year
         and loc_code = p_loc_code;
    
      pipe row(w_Ledger);
    
      for idx in (SELECT TRANS_ID,
                         r.BK_CODE,
                         r.PUR_CODE TRANS_TYPE,
                         r.REF_NO,
                         r.TRANS_DATE,
                         r.REAL_AMT, --r.,
                         SUBSTR(r.PERIOD, 1, 3) MONTH,
                         r.PRIN_REAL,
                         r.PRIN_DRCR,
                         r.ADJ_PRIN_BAL,
                         r.INT_CHARGED,
                         r.PEN_INT_AMT,
                         r.INT_DRCR,
                         r.INT_REAL,
                         r.ADJ_INT_BAL,
                         r.PRIN_INST_OV * -1 AS Prin_Inst_ov,
                         r.INT_INST_OV * -1 AS INT_INST_OV,
                         (NVL(r.PRIN_INST_OV, 0) + NVL(r.INT_INST_OV, 0)) * (-1) AS total,
                         y.PREV_CUM_PRIN_BAL,
                         y.PREV_CUM_PEN_INT_AMT,
                         y.PREV_CUM_INT_BAL,
                         y.PREV_CUM_PRIN_INST_OV * -1 AS prev_Prin_Inst_ov,
                         y.PREV_CUM_INT_INST_OV * -1 AS prev_INT_INST_OV,
                         (NVL(y.PREV_CUM_PRIN_INST_OV, 0) +
                         NVL(y.PREV_CUM_INT_INST_OV, 0)) * (-1) AS prev_total,
                         0 GOVT_POR_REAL_AMT,
                         0 CLIENT_POR_INT_REAL_AMT
                  
                    FROM rpt_to_date@olddb r, tmp_rpt_bal@olddb y
                   WHERE r.loan_code = y.LOAN_CODE
                     AND r.loc_code = y.Loc_code
                     AND y.FIN_YEAR = p_fin_year
                     AND r.FIN_YEAR = p_fin_year
                     AND r.loc_code = p_loc_code
                     AND r.loan_code = p_loan_code
                   ORDER BY r.TRANS_ID, r.TRANS_DATE) loop
        w_Ledger.Serial               := idx.trans_id;
        w_Ledger.BK_CODE              := idx.BK_CODE;
        w_Ledger.TRANS_TYPE           := idx.TRANS_TYPE;
        w_Ledger.REF_NO               := idx.REF_NO;
        w_Ledger.TRANS_DATE           := idx.TRANS_DATE;
        w_Ledger.REAL_AMT             := idx.REAL_AMT;
        w_Ledger.MONTH                := idx.MONTH;
        w_Ledger.PRIN_REAL            := idx.PRIN_REAL;
        w_Ledger.PRIN_DRCR            := idx.PRIN_DRCR;
        w_Ledger.ADJ_PRIN_BAL         := idx.ADJ_PRIN_BAL;
        w_Ledger.INT_CHARGED          := idx.INT_CHARGED;
        w_Ledger.PEN_INT_AMT          := idx.PEN_INT_AMT;
        w_Ledger.INT_DRCR             := idx.INT_DRCR;
        w_Ledger.INT_REAL             := idx.INT_REAL;
        w_Ledger.ADJ_INT_BAL          := idx.ADJ_INT_BAL;
        w_Ledger.PRIN_INST_OV         := idx.PRIN_INST_OV;
        w_Ledger.INT_INST_OV          := idx.INT_INST_OV;
        w_Ledger.TOTAL                := idx.TOTAL;
        w_Ledger.PREV_CUM_PRIN_BAL    := idx.PREV_CUM_PRIN_BAL;
        w_Ledger.PREV_CUM_PEN_INT_AMT := idx.PREV_CUM_PEN_INT_AMT;
        w_Ledger.PREV_CUM_INT_BAL     := idx.PREV_CUM_INT_BAL;
        w_Ledger.PREV_PRIN_INST_OV    := idx.PREV_PRIN_INST_OV;
        w_Ledger.PREV_INT_INST_OV     := idx.PREV_INT_INST_OV;
        w_Ledger.PREV_TOTAL           := idx.PREV_TOTAL;
        w_Ledger.GOV_POREAL_AMT       := idx.GOVT_POR_REAL_AMT;
        w_Ledger.CLIENT_POREAL_AMT    := idx.CLIENT_POR_INT_REAL_AMT;
        pipe row(w_Ledger);
      
      end loop;
    end if;
  end fn_get_personal_stmt;

  function fn_get_loan_ledger(p_branch_code in varchar2,
                              p_loan_type   in varchar2,
                              p_fin_year    in varchar2,
                              p_report_type in varchar2) return V_LoanLedger
    pipelined is
    w_LoanLedger LoanLedger;
    V_TRANSL     NUMBER := 1;
  begin
    ----------------------BF Correction ---------------------------
    w_LoanLedger.particuars      := 'B.F.';
    w_LoanLedger.particular_code := 1;
    for idx in (SELECT sum(PRINCIPAL_CR) PRINCIPAL_CR,
                       sum(PRINCIPAL_DR) PRINCIPAL_DR,
                       sum(NORMAL_CR) NORMAL_CR,
                       sum(NORMAL_DR) NORMAL_DR,
                       sum(LUMP_CR) LUMP_CR,
                       sum(LUMP_DR) LUMP_DR,
                       sum(IDIP_CR) IDIP_CR,
                       sum(IDIP_DR) IDIP_DR
                  FROM (select case SIGN(yr.cum_prin_bal)
                                 when -1 then
                                  yr.cum_prin_bal
                                 else
                                  0
                               end principal_cr,
                               case SIGN(yr.cum_prin_bal)
                                 when 1 then
                                  yr.cum_prin_bal
                                 else
                                  0
                               end principal_dr,
                               
                               case SIGN(yr.cum_N_int_amt)
                                 when -1 then
                                  yr.cum_N_int_amt
                                 else
                                  0
                               end Normal_cr,
                               
                               case SIGN(yr.cum_N_int_amt)
                                 when 1 then
                                  yr.cum_N_int_amt
                                 else
                                  0
                               end Normal_dr,
                               
                               case SIGN(yr.cum_LUMP_inst)
                                 when -1 then
                                  yr.cum_LUMP_inst
                                 else
                                  0
                               end lump_cr,
                               
                               case SIGN(yr.cum_LUMP_inst)
                                 when 1 then
                                  yr.cum_LUMP_inst
                                 else
                                  0
                               end lump_dr,
                               case SIGN(yr.Cum_Pen_Int_amt)
                                 when -1 then
                                  yr.Cum_Pen_Int_amt
                                 else
                                  0
                               end IDIP_cr,
                               
                               case SIGN(yr.Cum_Pen_Int_amt)
                                 when 1 then
                                  yr.Cum_Pen_Int_amt
                                 else
                                  0
                               end IDIP_dr
                        
                          from yr_end_bal@govdb yr, loan_mas@govdb
                         WHERE loan_mas.loc_code = p_branch_code
                           and loan_mas.loc_code = yr.loc_code
                           and loan_mas.loan_type = p_loan_type
                           and loan_mas.loan_code = yr.loan_code
                              --  and loan_mas.loan_active = 'Y'
                           and yr.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
                               SUBSTR(p_fin_year, 1, 4))) loop
    
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'PRINCIPAL';
      w_LoanLedger.Principal_dr  := IDX.PRINCIPAL_DR;
      w_LoanLedger.Principal_cr  := -1 * IDX.PRINCIPAL_CR;
      w_LoanLedger.Principal_Bal := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
      w_LoanLedger.Interest_dr   := 0;
      w_LoanLedger.Interest_cr   := 0;
      w_LoanLedger.Interest_Bal  := 0;
      w_LoanLedger.Total_bal     := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
      pipe row(w_LoanLedger);
    
      V_TRANSL                   := V_TRANSL + 1;
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'NORMAL';
      w_LoanLedger.Principal_dr  := 0;
      w_LoanLedger.Principal_cr  := 0;
      w_LoanLedger.Principal_Bal := 0;
      w_LoanLedger.Interest_dr   := idx.normal_dr;
      w_LoanLedger.Interest_cr   := -1 * idx.normal_cr;
      w_LoanLedger.Interest_Bal  := idx.normal_dr + idx.normal_cr;
      w_LoanLedger.Total_bal     := idx.normal_dr + idx.normal_cr;
      pipe row(w_LoanLedger);
    
      V_TRANSL                   := V_TRANSL + 1;
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'LUMP';
      w_LoanLedger.Principal_dr  := 0;
      w_LoanLedger.Principal_cr  := 0;
      w_LoanLedger.Principal_Bal := 0;
      w_LoanLedger.Interest_dr   := idx.lump_dr;
      w_LoanLedger.Interest_cr   := -1 * idx.lump_cr;
      w_LoanLedger.Interest_Bal  := idx.lump_dr + idx.lump_cr;
      w_LoanLedger.Total_bal     := idx.lump_dr + idx.lump_cr;
      pipe row(w_LoanLedger);
    
      V_TRANSL                   := V_TRANSL + 1;
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'IDIP';
      w_LoanLedger.Principal_dr  := 0;
      w_LoanLedger.Principal_cr  := 0;
      w_LoanLedger.Principal_Bal := 0;
      w_LoanLedger.Interest_dr   := idx.idip_dr;
      w_LoanLedger.Interest_cr   := -1 * idx.idip_cr;
      w_LoanLedger.Interest_Bal  := idx.idip_dr + idx.idip_cr;
      w_LoanLedger.Total_bal     := idx.idip_dr + idx.idip_cr;
      pipe row(w_LoanLedger);
    end loop;
    ------------------------------Disburse---------------------------------------
  
    if p_report_type = 'F' then
    
      w_LoanLedger.particuars      := 'DISBURSE';
      w_LoanLedger.particular_code := 2;
      SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
        into w_LoanLedger.Principal_dr,
             w_LoanLedger.Principal_Bal,
             w_LoanLedger.Total_bal
        FROM transaction@govdb r, loan_mas@govdb
       WHERE loan_mas.loc_code = p_branch_code
         and loan_mas.loc_code = r.loc_code
         and loan_mas.loan_type = p_loan_type
         and loan_mas.loan_code = r.loan_code
            -- and loan_mas.loan_active = 'Y'
         and r.fin_year = p_fin_year
         and r.trans_type = 'D';
    
      V_TRANSL                  := V_TRANSL + 1;
      w_LoanLedger.Serial       := V_TRANSL;
      w_LoanLedger.code         := 'DISBURSE';
      w_LoanLedger.Principal_cr := 0;
      w_LoanLedger.Interest_dr  := 0;
      w_LoanLedger.Interest_cr  := 0;
      w_LoanLedger.Interest_Bal := 0;
      pipe row(w_LoanLedger);
    
      w_LoanLedger.particuars      := 'VOUCHER';
      w_LoanLedger.particular_code := 3;
      for id1 in (SELECT r.trans_type,
                         pur_code,
                         decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                         sum(nvl(r.prin_cr, 0)) as prin_cr,
                         (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                         sum(nvl(r.int_dr, 0)) as int_dr,
                         sum(nvl(r.int_cr, 0)) as int_cr,
                         (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal,
                         sum(nvl(r.prin_real, 0)) as memo_pricipal,
                         sum(nvl(r.int_real, 0)) as memo_NI,
                         sum(nvl(r.lump_real, 0)) as memo_LI,
                         sum(nvl(r.pen_real, 0)) as memo_PI
                  
                    FROM transaction@govdb r, loan_mas@govdb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and loan_mas.loan_code = r.loan_code
                        --  and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'V'
                   group by r.trans_type, r.pur_code
                   order by trans_type desc) loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := id1.pur_code;
        w_LoanLedger.Principal_dr  := id1.prin_dr;
        w_LoanLedger.Principal_cr  := id1.prin_cr;
        w_LoanLedger.Principal_Bal := id1.prin_bal;
        w_LoanLedger.Interest_dr   := id1.int_dr;
        w_LoanLedger.Interest_cr   := id1.int_cr;
        w_LoanLedger.Interest_Bal  := id1.int_bal;
        w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
        pipe row(w_LoanLedger);
      
      end loop;
    
      w_LoanLedger.particuars      := 'MEMO';
      w_LoanLedger.particular_code := 4;
      for idx in (SELECT sum(nvl(r.prin_real, 0)) as memo_pricipal,
                         sum(nvl(r.int_real, 0)) as memo_NI,
                         sum(nvl(r.lump_real, 0)) as memo_LI,
                         sum(nvl(r.pen_real, 0)) as memo_PI,
                         sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                         sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                    FROM transaction@govdb r, loan_mas@govdb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and loan_mas.loan_code = r.loan_code
                        --and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'M') loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PRINCIPAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := idx.memo_pricipal;
        w_LoanLedger.Principal_Bal := -1 * idx.memo_pricipal;
      
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        w_LoanLedger.Total_bal    := -1 * idx.memo_pricipal;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.client_por_int_real_amt;
        w_LoanLedger.Interest_Bal  := -1 * idx.client_por_int_real_amt;
        w_LoanLedger.Total_bal     := -1 * idx.client_por_int_real_amt;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_PI;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_PI;
        w_LoanLedger.Total_bal     := -1 * idx.memo_PI;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'LI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_li;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
        w_LoanLedger.Total_bal     := -1 * idx.memo_li;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'GS';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
        w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
        w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
      
        pipe row(w_LoanLedger);
      
      end loop;
      w_LoanLedger.particuars      := 'INTEREST CHARGED';
      w_LoanLedger.particular_code := 5;
      for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                         sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                         sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                    from yr_end_bal@govdb, loan_mas@govdb
                   where yr_end_bal.loc_code = p_branch_code
                     and yr_end_bal.loc_code = loan_mas.loc_code
                     and substr(yr_end_bal.loan_code, 1, 1) = p_loan_type
                     and yr_end_bal.loan_code = loan_mas.loan_code
                     and yr_end_bal.fin_year = p_fin_year) loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NORMAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_normal;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
        w_LoanLedger.Total_bal     := idx.int_charg_normal;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'IDCP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
        w_LoanLedger.Total_bal     := idx.int_charg_idcp;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_pi;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
        w_LoanLedger.Total_bal     := idx.int_charg_pi;
        pipe row(w_LoanLedger);
      
      end loop;
    else
    
      w_LoanLedger.particuars      := 'DISBURSE';
      w_LoanLedger.particular_code := 2;
      SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
        into w_LoanLedger.Principal_dr,
             w_LoanLedger.Principal_Bal,
             w_LoanLedger.Total_bal
        FROM rpt_to_date@govdb r, loan_mas@govdb
       WHERE loan_mas.loc_code = p_branch_code
         and loan_mas.loc_code = r.loc_code
         and loan_mas.loan_type = p_loan_type
         and loan_mas.loan_code = r.loan_code
            --  and loan_mas.loan_active = 'Y'
         and r.fin_year = p_fin_year
         and r.trans_type = 'D';
    
      V_TRANSL                  := V_TRANSL + 1;
      w_LoanLedger.Serial       := V_TRANSL;
      w_LoanLedger.code         := 'DISBURSE';
      w_LoanLedger.Principal_cr := 0;
      w_LoanLedger.Interest_dr  := 0;
      w_LoanLedger.Interest_cr  := 0;
      w_LoanLedger.Interest_Bal := 0;
      pipe row(w_LoanLedger);
    
      w_LoanLedger.particuars      := 'VOUCHER';
      w_LoanLedger.particular_code := 3;
      for id1 in (SELECT r.trans_type,
                         pur_code,
                         decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                         sum(nvl(r.prin_cr, 0)) as prin_cr,
                         (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                         sum(nvl(r.int_dr, 0)) as int_dr,
                         sum(nvl(r.int_cr, 0)) as int_cr,
                         (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal,
                         sum(nvl(r.prin_real, 0)) as memo_pricipal,
                         sum(nvl(r.int_real, 0)) as memo_NI,
                         sum(nvl(r.lump_real, 0)) as memo_LI,
                         sum(nvl(r.pen_real, 0)) as memo_PI
                  
                    FROM rpt_to_date@govdb r, loan_mas@govdb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and loan_mas.loan_code = r.loan_code
                        --  and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'V'
                   group by r.trans_type, r.pur_code
                   order by trans_type desc) loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := id1.pur_code;
        w_LoanLedger.Principal_dr  := id1.prin_dr;
        w_LoanLedger.Principal_cr  := id1.prin_cr;
        w_LoanLedger.Principal_Bal := id1.prin_bal;
        w_LoanLedger.Interest_dr   := id1.int_dr;
        w_LoanLedger.Interest_cr   := id1.int_cr;
        w_LoanLedger.Interest_Bal  := id1.int_bal;
        w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
        pipe row(w_LoanLedger);
      
      end loop;
    
      w_LoanLedger.particuars      := 'MEMO';
      w_LoanLedger.particular_code := 4;
      for idx in (SELECT sum(nvl(r.prin_real, 0)) as memo_pricipal,
                         sum(nvl(r.int_real, 0)) as memo_NI,
                         sum(nvl(r.lump_real, 0)) as memo_LI,
                         sum(nvl(r.pen_real, 0)) as memo_PI,
                         sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                         sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                    FROM rpt_to_date@govdb r, loan_mas@govdb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and loan_mas.loan_code = r.loan_code
                        --  and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'M') loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PRINCIPAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := idx.memo_pricipal;
        w_LoanLedger.Principal_Bal := -1 * idx.memo_pricipal;
      
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        w_LoanLedger.Total_bal    := -1 * idx.memo_pricipal;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.client_por_int_real_amt;
        w_LoanLedger.Interest_Bal  := -1 * idx.client_por_int_real_amt;
        w_LoanLedger.Total_bal     := -1 * idx.client_por_int_real_amt;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'LI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_li;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
        w_LoanLedger.Total_bal     := -1 * idx.memo_li;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_pi;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_pi;
        w_LoanLedger.Total_bal     := -1 * idx.memo_pi;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'GS';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
        w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
        w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
      
        pipe row(w_LoanLedger);
      
      end loop;
      w_LoanLedger.particuars      := 'INTEREST CHARGED';
      w_LoanLedger.particular_code := 5;
      for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                         sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                         sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                    from tmp_rpt_bal@govdb yr_end_bal, loan_mas@govdb
                   where yr_end_bal.loc_code = p_branch_code
                     and yr_end_bal.loc_code = loan_mas.loc_code
                     and substr(yr_end_bal.loan_code, 1, 1) = p_loan_type
                     and yr_end_bal.loan_code = loan_mas.loan_code
                     and yr_end_bal.fin_year = p_fin_year) loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NORMAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_normal;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
        w_LoanLedger.Total_bal     := idx.int_charg_normal;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'IDCP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
        w_LoanLedger.Total_bal     := idx.int_charg_idcp;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_pi;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
        w_LoanLedger.Total_bal     := idx.int_charg_pi;
        pipe row(w_LoanLedger);
      end loop;
    end if;
  end fn_get_loan_ledger;
  function fn_get_loan_ledger_old(p_branch_code in varchar2,
                                  p_loan_type   in varchar2,
                                  p_fin_year    in varchar2,
                                  p_report_type in varchar2)
    return V_LoanLedger
    pipelined is
    w_LoanLedger LoanLedger;
    V_TRANSL     NUMBER := 1;
  begin
    ----------------------BF Correction ---------------------------
    w_LoanLedger.particuars      := 'B.F.';
    w_LoanLedger.particular_code := 1;
    for idx in (SELECT sum(PRINCIPAL_CR) PRINCIPAL_CR,
                       sum(PRINCIPAL_DR) PRINCIPAL_DR,
                       sum(NORMAL_CR) NORMAL_CR,
                       sum(NORMAL_DR) NORMAL_DR,
                       sum(LUMP_CR) LUMP_CR,
                       sum(LUMP_DR) LUMP_DR,
                       sum(IDIP_CR) IDIP_CR,
                       sum(IDIP_DR) IDIP_DR
                  FROM (select case SIGN(yr.cum_prin_bal)
                                 when -1 then
                                  yr.cum_prin_bal
                                 else
                                  0
                               end principal_cr,
                               case SIGN(yr.cum_prin_bal)
                                 when 1 then
                                  yr.cum_prin_bal
                                 else
                                  0
                               end principal_dr,
                               
                               case SIGN(yr.cum_N_int_amt)
                                 when -1 then
                                  yr.cum_N_int_amt
                                 else
                                  0
                               end Normal_cr,
                               
                               case SIGN(yr.cum_N_int_amt)
                                 when 1 then
                                  yr.cum_N_int_amt
                                 else
                                  0
                               end Normal_dr,
                               
                               case SIGN(yr.cum_LUMP_inst)
                                 when -1 then
                                  yr.cum_LUMP_inst
                                 else
                                  0
                               end lump_cr,
                               
                               case SIGN(yr.cum_LUMP_inst)
                                 when 1 then
                                  yr.cum_LUMP_inst
                                 else
                                  0
                               end lump_dr,
                               case SIGN(yr.Cum_Pen_Int_amt)
                                 when -1 then
                                  yr.Cum_Pen_Int_amt
                                 else
                                  0
                               end IDIP_cr,
                               
                               case SIGN(yr.Cum_Pen_Int_amt)
                                 when 1 then
                                  yr.Cum_Pen_Int_amt
                                 else
                                  0
                               end IDIP_dr
                        
                          from yr_end_bal@olddb yr, loan_mas@olddb
                         WHERE loan_mas.loc_code = p_branch_code
                           and loan_mas.loc_code = yr.loc_code
                           and loan_mas.loan_type = p_loan_type
                           and loan_mas.loan_code = yr.loan_code
                              --  and loan_mas.loan_active = 'Y'
                           and yr.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
                               SUBSTR(p_fin_year, 1, 4))) loop
    
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'PRINCIPAL';
      w_LoanLedger.Principal_dr  := IDX.PRINCIPAL_DR;
      w_LoanLedger.Principal_cr  := IDX.PRINCIPAL_CR;
      w_LoanLedger.Principal_Bal := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
      w_LoanLedger.Interest_dr   := 0;
      w_LoanLedger.Interest_cr   := 0;
      w_LoanLedger.Interest_Bal  := 0;
      w_LoanLedger.Total_bal     := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
      pipe row(w_LoanLedger);
    
      V_TRANSL                   := V_TRANSL + 1;
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'NORMAL';
      w_LoanLedger.Principal_dr  := 0;
      w_LoanLedger.Principal_cr  := 0;
      w_LoanLedger.Principal_Bal := 0;
      w_LoanLedger.Interest_dr   := idx.normal_dr;
      w_LoanLedger.Interest_cr   := -1 * idx.normal_cr;
      w_LoanLedger.Interest_Bal  := idx.normal_dr + idx.normal_cr;
      w_LoanLedger.Total_bal     := idx.normal_dr + idx.normal_cr;
      pipe row(w_LoanLedger);
    
      V_TRANSL                   := V_TRANSL + 1;
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'LUMP';
      w_LoanLedger.Principal_dr  := 0;
      w_LoanLedger.Principal_cr  := 0;
      w_LoanLedger.Principal_Bal := 0;
      w_LoanLedger.Interest_dr   := idx.lump_dr;
      w_LoanLedger.Interest_cr   := -1 * idx.lump_cr;
      w_LoanLedger.Interest_Bal  := idx.lump_dr + idx.lump_cr;
      w_LoanLedger.Total_bal     := idx.lump_dr + idx.lump_cr;
      pipe row(w_LoanLedger);
    
      V_TRANSL                   := V_TRANSL + 1;
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'IDIP';
      w_LoanLedger.Principal_dr  := 0;
      w_LoanLedger.Principal_cr  := 0;
      w_LoanLedger.Principal_Bal := 0;
      w_LoanLedger.Interest_dr   := idx.idip_dr;
      w_LoanLedger.Interest_cr   := -1 * idx.idip_cr;
      w_LoanLedger.Interest_Bal  := idx.idip_dr + idx.idip_cr;
      w_LoanLedger.Total_bal     := idx.idip_dr + idx.idip_cr;
      pipe row(w_LoanLedger);
    end loop;
    ------------------------------Disburse---------------------------------------
  
    if p_report_type = 'F' then
    
      w_LoanLedger.particuars      := 'DISBURSE';
      w_LoanLedger.particular_code := 2;
      SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
        into w_LoanLedger.Principal_dr,
             w_LoanLedger.Principal_Bal,
             w_LoanLedger.Total_bal
        FROM transaction@olddb r, loan_mas@olddb
       WHERE loan_mas.loc_code = p_branch_code
         and loan_mas.loc_code = r.loc_code
         and loan_mas.loan_type = p_loan_type
         and loan_mas.loan_code = r.loan_code
            -- and loan_mas.loan_active = 'Y'
         and r.fin_year = p_fin_year
         and r.trans_type = 'D';
    
      V_TRANSL                  := V_TRANSL + 1;
      w_LoanLedger.Serial       := V_TRANSL;
      w_LoanLedger.code         := 'DISBURSE';
      w_LoanLedger.Principal_cr := 0;
      w_LoanLedger.Interest_dr  := 0;
      w_LoanLedger.Interest_cr  := 0;
      w_LoanLedger.Interest_Bal := 0;
      pipe row(w_LoanLedger);
    
      w_LoanLedger.particuars      := 'VOUCHER';
      w_LoanLedger.particular_code := 3;
      for id1 in (SELECT r.trans_type,
                         pur_code,
                         decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                         sum(nvl(r.prin_cr, 0)) as prin_cr,
                         (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                         sum(nvl(r.int_dr, 0)) as int_dr,
                         sum(nvl(r.int_cr, 0)) as int_cr,
                         (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal,
                         sum(nvl(r.prin_real, 0)) as memo_pricipal,
                         sum(nvl(r.int_real, 0)) as memo_NI,
                         sum(nvl(r.lump_real, 0)) as memo_LI,
                         sum(nvl(r.pen_real, 0)) as memo_PI
                  
                    FROM transaction@olddb r, loan_mas@olddb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and loan_mas.loan_code = r.loan_code
                        --and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'V'
                   group by r.trans_type, r.pur_code
                   order by trans_type desc) loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := id1.pur_code;
        w_LoanLedger.Principal_dr  := id1.prin_dr;
        w_LoanLedger.Principal_cr  := id1.prin_cr;
        w_LoanLedger.Principal_Bal := id1.prin_bal;
        w_LoanLedger.Interest_dr   := id1.int_dr;
        w_LoanLedger.Interest_cr   := id1.int_cr;
        w_LoanLedger.Interest_Bal  := id1.int_bal;
        w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
        pipe row(w_LoanLedger);
      
      end loop;
    
      w_LoanLedger.particuars      := 'MEMO';
      w_LoanLedger.particular_code := 4;
      for idx in (SELECT sum(nvl(r.prin_real, 0)) as memo_pricipal,
                         sum(nvl(r.int_real, 0)) as memo_NI,
                         sum(nvl(r.lump_real, 0)) as memo_LI,
                         sum(nvl(r.pen_real, 0)) as memo_PI
                  --   sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                  -- sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                    FROM transaction@olddb r, loan_mas@olddb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and loan_mas.loan_code = r.loan_code
                        --  and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'M') loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PRINCIPAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := idx.memo_pricipal;
        w_LoanLedger.Principal_Bal := -1 * idx.memo_pricipal;
      
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        w_LoanLedger.Total_bal    := -1 * idx.memo_pricipal;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_NI;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_NI;
        w_LoanLedger.Total_bal     := -1 * idx.memo_NI;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'LI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_li;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
        w_LoanLedger.Total_bal     := -1 * idx.memo_li;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_PI;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_PI;
        w_LoanLedger.Total_bal     := -1 * idx.memo_PI;
        pipe row(w_LoanLedger);
      
      /*
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  V_TRANSL                   := V_TRANSL + 1;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Serial        := V_TRANSL;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.code          := 'GS';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_dr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_cr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_Bal := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_dr   := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  pipe row(w_LoanLedger);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                */
      end loop;
      w_LoanLedger.particuars      := 'INTEREST CHARGED';
      w_LoanLedger.particular_code := 5;
      for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                         sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                         sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                    from yr_end_bal@olddb, loan_mas@olddb
                   where yr_end_bal.loc_code = p_branch_code
                     and yr_end_bal.loc_code = loan_mas.loc_code
                     and substr(yr_end_bal.loan_code, 1, 1) = p_loan_type
                     and yr_end_bal.loan_code = loan_mas.loan_code
                     and yr_end_bal.fin_year = p_fin_year) loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NORMAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_normal;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
        w_LoanLedger.Total_bal     := idx.int_charg_normal;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'IDCP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
        w_LoanLedger.Total_bal     := idx.int_charg_idcp;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_pi;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
        w_LoanLedger.Total_bal     := idx.int_charg_pi;
        pipe row(w_LoanLedger);
      
      end loop;
    else
    
      w_LoanLedger.particuars      := 'DISBURSE';
      w_LoanLedger.particular_code := 2;
      SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
        into w_LoanLedger.Principal_dr,
             w_LoanLedger.Principal_Bal,
             w_LoanLedger.Total_bal
        FROM rpt_to_date@olddb r, loan_mas@olddb
       WHERE loan_mas.loc_code = p_branch_code
         and loan_mas.loc_code = r.loc_code
         and loan_mas.loan_type = p_loan_type
         and loan_mas.loan_code = r.loan_code
            -- and loan_mas.loan_active = 'Y'
         and r.fin_year = p_fin_year
         and r.trans_type = 'D';
    
      V_TRANSL                  := V_TRANSL + 1;
      w_LoanLedger.Serial       := V_TRANSL;
      w_LoanLedger.code         := 'DISBURSE';
      w_LoanLedger.Principal_cr := 0;
      w_LoanLedger.Interest_dr  := 0;
      w_LoanLedger.Interest_cr  := 0;
      w_LoanLedger.Interest_Bal := 0;
      pipe row(w_LoanLedger);
    
      w_LoanLedger.particuars      := 'VOUCHER';
      w_LoanLedger.particular_code := 3;
      for id1 in (SELECT r.trans_type,
                         pur_code,
                         decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                         sum(nvl(r.prin_cr, 0)) as prin_cr,
                         (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                         sum(nvl(r.int_dr, 0)) as int_dr,
                         sum(nvl(r.int_cr, 0)) as int_cr,
                         (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal,
                         sum(nvl(r.prin_real, 0)) as memo_pricipal,
                         sum(nvl(r.int_real, 0)) as memo_NI,
                         sum(nvl(r.lump_real, 0)) as memo_LI,
                         sum(nvl(r.pen_real, 0)) as memo_PI
                  
                    FROM rpt_to_date@olddb r, loan_mas@olddb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and loan_mas.loan_code = r.loan_code
                        --  and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'V'
                   group by r.trans_type, r.pur_code
                   order by trans_type desc) loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := id1.pur_code;
        w_LoanLedger.Principal_dr  := id1.prin_dr;
        w_LoanLedger.Principal_cr  := id1.prin_cr;
        w_LoanLedger.Principal_Bal := id1.prin_bal;
        w_LoanLedger.Interest_dr   := id1.int_dr;
        w_LoanLedger.Interest_cr   := id1.int_cr;
        w_LoanLedger.Interest_Bal  := id1.int_bal;
        w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
        pipe row(w_LoanLedger);
      
      end loop;
    
      w_LoanLedger.particuars      := 'MEMO';
      w_LoanLedger.particular_code := 4;
      for idx in (SELECT sum(nvl(r.prin_real, 0)) as memo_pricipal,
                         sum(nvl(r.int_real, 0)) as memo_NI,
                         sum(nvl(r.lump_real, 0)) as memo_LI,
                         sum(nvl(r.pen_real, 0)) as memo_PI
                  --  sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                  -- sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                    FROM rpt_to_date@olddb r, loan_mas@olddb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and loan_mas.loan_code = r.loan_code
                        -- and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'M') loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PRINCIPAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := idx.memo_pricipal;
        w_LoanLedger.Principal_Bal := -1 * idx.memo_pricipal;
      
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        w_LoanLedger.Total_bal    := -1 * idx.memo_pricipal;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_NI;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_NI;
        w_LoanLedger.Total_bal     := -1 * idx.memo_NI;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'LI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_li;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
        w_LoanLedger.Total_bal     := -1 * idx.memo_li;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_pi;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_pi;
        w_LoanLedger.Total_bal     := -1 * idx.memo_pi;
        pipe row(w_LoanLedger);
      
      /*   V_TRANSL                   := V_TRANSL + 1;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Serial        := V_TRANSL;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.code          := 'GS';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_dr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_cr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_Bal := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_dr   := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  pipe row(w_LoanLedger);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                */
      end loop;
      w_LoanLedger.particuars      := 'INTEREST CHARGED';
      w_LoanLedger.particular_code := 5;
      for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                         sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                         sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                    from tmp_rpt_bal@olddb yr_end_bal, loan_mas@olddb
                   where yr_end_bal.loc_code = p_branch_code
                     and yr_end_bal.loc_code = loan_mas.loc_code
                     and substr(yr_end_bal.loan_code, 1, 1) = p_loan_type
                     and yr_end_bal.loan_code = loan_mas.loan_code
                     and yr_end_bal.fin_year = p_fin_year) loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NORMAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_normal;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
        w_LoanLedger.Total_bal     := idx.int_charg_normal;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'IDCP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
        w_LoanLedger.Total_bal     := idx.int_charg_idcp;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_pi;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
        w_LoanLedger.Total_bal     := idx.int_charg_pi;
        pipe row(w_LoanLedger);
      end loop;
    end if;
  end fn_get_loan_ledger_old;
  function fn_get_loan_ledger_isf(p_branch_code in varchar2,
                                  p_product     in varchar2,
                                  p_loan_type   in varchar2,
                                  p_fin_year    in varchar2,
                                  p_report_type in varchar2)
    return V_LoanLedger
    pipelined is
    w_LoanLedger LoanLedger;
    V_TRANSL     NUMBER := 1;
  begin
    ----------------------BF Correction ---------------------------
    w_LoanLedger.particuars      := 'B.F.';
    w_LoanLedger.particular_code := 1;
    for idx in (SELECT sum(PRINCIPAL_CR) PRINCIPAL_CR,
                       sum(PRINCIPAL_DR) PRINCIPAL_DR,
                       sum(NORMAL_CR) NORMAL_CR,
                       sum(NORMAL_DR) NORMAL_DR,
                       sum(LUMP_CR) LUMP_CR,
                       sum(LUMP_DR) LUMP_DR,
                       sum(IDIP_CR) IDIP_CR,
                       sum(IDIP_DR) IDIP_DR
                  FROM (select case SIGN(yr.cum_prin_bal)
                                 when -1 then
                                  yr.cum_prin_bal
                                 else
                                  0
                               end principal_cr,
                               case SIGN(yr.cum_prin_bal)
                                 when 1 then
                                  yr.cum_prin_bal
                                 else
                                  0
                               end principal_dr,
                               
                               case SIGN(yr.cum_int_bal)
                                 when -1 then
                                  yr.cum_int_bal
                                 else
                                  0
                               end Normal_cr,
                               
                               case SIGN(yr.cum_int_bal)
                                 when 1 then
                                  yr.cum_int_bal
                                 else
                                  0
                               end Normal_dr,
                               
                               case SIGN(yr.cum_LUMP_inst)
                                 when -1 then
                                  yr.cum_LUMP_inst
                                 else
                                  0
                               end lump_cr,
                               
                               case SIGN(yr.cum_LUMP_inst)
                                 when 1 then
                                  yr.cum_LUMP_inst
                                 else
                                  0
                               end lump_dr,
                               case SIGN(yr.Cum_Pen_Int_amt)
                                 when -1 then
                                  yr.Cum_Pen_Int_amt
                                 else
                                  0
                               end IDIP_cr,
                               
                               case SIGN(yr.Cum_Pen_Int_amt)
                                 when 1 then
                                  yr.Cum_Pen_Int_amt
                                 else
                                  0
                               end IDIP_dr
                        
                          from yr_end_bal@isfdb yr, loan_mas@isfdb
                         WHERE loan_mas.loc_code = p_branch_code
                           and loan_mas.loc_code = yr.loc_code
                           and loan_mas.loan_type = p_loan_type
                           and loan_mas.LOAN_PRODUCT = p_product
                           and loan_mas.loan_code = yr.loan_code
                              -- and loan_mas.loan_active = 'Y'
                           and yr.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
                               SUBSTR(p_fin_year, 1, 4))) loop
    
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'PRINCIPAL';
      w_LoanLedger.Principal_dr  := IDX.PRINCIPAL_DR;
      w_LoanLedger.Principal_cr  := IDX.PRINCIPAL_CR;
      w_LoanLedger.Principal_Bal := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
      w_LoanLedger.Interest_dr   := 0;
      w_LoanLedger.Interest_cr   := 0;
      w_LoanLedger.Interest_Bal  := 0;
      w_LoanLedger.Total_bal     := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
      pipe row(w_LoanLedger);
    
      V_TRANSL                   := V_TRANSL + 1;
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'NORMAL';
      w_LoanLedger.Principal_dr  := 0;
      w_LoanLedger.Principal_cr  := 0;
      w_LoanLedger.Principal_Bal := 0;
      w_LoanLedger.Interest_dr   := idx.normal_dr;
      w_LoanLedger.Interest_cr   := -1 * idx.normal_cr;
      w_LoanLedger.Interest_Bal  := idx.normal_dr + idx.normal_cr;
      w_LoanLedger.Total_bal     := idx.normal_dr + idx.normal_cr;
      pipe row(w_LoanLedger);
    
      V_TRANSL                   := V_TRANSL + 1;
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'LUMP';
      w_LoanLedger.Principal_dr  := 0;
      w_LoanLedger.Principal_cr  := 0;
      w_LoanLedger.Principal_Bal := 0;
      w_LoanLedger.Interest_dr   := idx.lump_dr;
      w_LoanLedger.Interest_cr   := -1 * idx.lump_cr;
      w_LoanLedger.Interest_Bal  := idx.lump_dr + idx.lump_cr;
      w_LoanLedger.Total_bal     := idx.lump_dr + idx.lump_cr;
      pipe row(w_LoanLedger);
    
      V_TRANSL                   := V_TRANSL + 1;
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'IDIP';
      w_LoanLedger.Principal_dr  := 0;
      w_LoanLedger.Principal_cr  := 0;
      w_LoanLedger.Principal_Bal := 0;
      w_LoanLedger.Interest_dr   := idx.idip_dr;
      w_LoanLedger.Interest_cr   := -1 * idx.idip_cr;
      w_LoanLedger.Interest_Bal  := idx.idip_dr + idx.idip_cr;
      w_LoanLedger.Total_bal     := idx.idip_dr + idx.idip_cr;
      pipe row(w_LoanLedger);
    end loop;
    ------------------------------Disburse---------------------------------------
  
    if p_report_type = 'F' then
    
      w_LoanLedger.particuars      := 'DISBURSE';
      w_LoanLedger.particular_code := 2;
      SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
        into w_LoanLedger.Principal_dr,
             w_LoanLedger.Principal_Bal,
             w_LoanLedger.Total_bal
        FROM transaction@isfdb r, loan_mas@isfdb
       WHERE loan_mas.loc_code = p_branch_code
         and loan_mas.loc_code = r.loc_code
         and loan_mas.LOAN_PRODUCT = p_product
         and loan_mas.loan_type = p_loan_type
         and loan_mas.loan_code = r.loan_code
            --  and loan_mas.loan_active = 'Y'
         and r.fin_year = p_fin_year
         and r.trans_type = 'D';
    
      V_TRANSL                  := V_TRANSL + 1;
      w_LoanLedger.Serial       := V_TRANSL;
      w_LoanLedger.code         := 'DISBURSE';
      w_LoanLedger.Principal_cr := 0;
      w_LoanLedger.Interest_dr  := 0;
      w_LoanLedger.Interest_cr  := 0;
      w_LoanLedger.Interest_Bal := 0;
      pipe row(w_LoanLedger);
    
      w_LoanLedger.particuars      := 'VOUCHER';
      w_LoanLedger.particular_code := 3;
      for id1 in (SELECT r.trans_type,
                         pur_code,
                         decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                         sum(nvl(r.prin_cr, 0)) as prin_cr,
                         (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                         sum(nvl(r.int_dr, 0)) as int_dr,
                         sum(nvl(r.int_cr, 0)) as int_cr,
                         (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal,
                         sum(nvl(r.real_amt, 0)) as memo_pricipal,
                         sum(nvl(r.int_real, 0)) as memo_NI,
                         sum(nvl(r.lump_real, 0)) as memo_LI,
                         sum(nvl(r.pen_real, 0)) as memo_PI
                  
                    FROM transaction@isfdb r, loan_mas@isfdb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and loan_mas.loan_code = r.loan_code
                     and loan_mas.LOAN_PRODUCT = p_product
                        -- and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'V'
                   group by r.trans_type, r.pur_code
                   order by trans_type desc) loop
      
        if id1.pur_code = 'MV' then
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := -1 *
                                        (id1.memo_pricipal - id1.memo_NI);
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := -1 *
                                        (id1.memo_pricipal - id1.memo_NI);
          w_LoanLedger.Interest_dr   := -1 * id1.memo_NI;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := -1 * id1.memo_NI;
          w_LoanLedger.Total_bal     := -1 * (id1.memo_pricipal);
          pipe row(w_LoanLedger);
        
        else
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := id1.prin_dr;
          w_LoanLedger.Principal_cr  := id1.prin_cr;
          w_LoanLedger.Principal_Bal := id1.prin_bal;
          w_LoanLedger.Interest_dr   := id1.int_dr;
          w_LoanLedger.Interest_cr   := id1.int_cr;
          w_LoanLedger.Interest_Bal  := id1.int_bal;
          w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
          pipe row(w_LoanLedger);
        
        end if;
      
      end loop;
    
      w_LoanLedger.particuars      := 'MEMO';
      w_LoanLedger.particular_code := 4;
      for idx in (SELECT sum(nvl(r.real_amt, 0)) as memo_pricipal,
                         sum(nvl(r.int_real, 0)) as memo_NI,
                         sum(nvl(r.lump_real, 0)) as memo_LI,
                         sum(nvl(r.pen_real, 0)) as memo_PI
                  --   sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                  -- sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                    FROM transaction@isfdb r, loan_mas@isfdb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and loan_mas.loan_code = r.loan_code
                     and loan_mas.LOAN_PRODUCT = p_product
                        --  and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'M') loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PRINCIPAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := (idx.memo_pricipal - idx.memo_NI);
        w_LoanLedger.Principal_Bal := -1 *
                                      (idx.memo_pricipal - idx.memo_NI);
      
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        w_LoanLedger.Total_bal    := -1 * (idx.memo_pricipal - idx.memo_NI);
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_NI;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_NI;
        w_LoanLedger.Total_bal     := -1 * idx.memo_NI;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'LI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_li;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
        w_LoanLedger.Total_bal     := -1 * idx.memo_li;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_PI;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_PI;
        w_LoanLedger.Total_bal     := -1 * idx.memo_PI;
        pipe row(w_LoanLedger);
      
      /*
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  V_TRANSL                   := V_TRANSL + 1;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Serial        := V_TRANSL;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.code          := 'GS';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_dr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_cr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_Bal := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_dr   := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  pipe row(w_LoanLedger);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                */
      end loop;
      w_LoanLedger.particuars      := 'INTEREST CHARGED';
      w_LoanLedger.particular_code := 5;
      for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                         sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                         sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                    from yr_end_bal@isfdb, loan_mas@isfdb
                   where yr_end_bal.loc_code = p_branch_code
                     and yr_end_bal.loc_code = loan_mas.loc_code
                     and loan_mas.LOAN_PRODUCT = p_product
                     and substr(yr_end_bal.loan_code, 1, 1) = p_loan_type
                     and yr_end_bal.loan_code = loan_mas.loan_code
                     and yr_end_bal.fin_year = p_fin_year) loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NORMAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_normal;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
        w_LoanLedger.Total_bal     := idx.int_charg_normal;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'IDCP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
        w_LoanLedger.Total_bal     := idx.int_charg_idcp;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_pi;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
        w_LoanLedger.Total_bal     := idx.int_charg_pi;
        pipe row(w_LoanLedger);
      
      end loop;
    else
    
      w_LoanLedger.particuars      := 'DISBURSE';
      w_LoanLedger.particular_code := 2;
      SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
        into w_LoanLedger.Principal_dr,
             w_LoanLedger.Principal_Bal,
             w_LoanLedger.Total_bal
        FROM rpt_to_date@isfdb r, loan_mas@isfdb
       WHERE loan_mas.loc_code = p_branch_code
         and loan_mas.loc_code = r.loc_code
         and loan_mas.LOAN_PRODUCT = p_product
         and loan_mas.loan_type = p_loan_type
         and loan_mas.loan_code = r.loan_code
            --  and loan_mas.loan_active = 'Y'
         and r.fin_year = p_fin_year
         and r.trans_type = 'D';
    
      V_TRANSL                  := V_TRANSL + 1;
      w_LoanLedger.Serial       := V_TRANSL;
      w_LoanLedger.code         := 'DISBURSE';
      w_LoanLedger.Principal_cr := 0;
      w_LoanLedger.Interest_dr  := 0;
      w_LoanLedger.Interest_cr  := 0;
      w_LoanLedger.Interest_Bal := 0;
      pipe row(w_LoanLedger);
    
      w_LoanLedger.particuars      := 'VOUCHER';
      w_LoanLedger.particular_code := 3;
      for id1 in (SELECT r.trans_type,
                         pur_code,
                         decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                         sum(nvl(r.prin_cr, 0)) as prin_cr,
                         (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                         sum(nvl(r.int_dr, 0)) as int_dr,
                         sum(nvl(r.int_cr, 0)) as int_cr,
                         (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal,
                         sum(nvl(r.real_amt, 0)) as memo_pricipal,
                         sum(nvl(r.int_real, 0)) as memo_NI,
                         sum(nvl(r.lump_real, 0)) as memo_LI,
                         sum(nvl(r.pen_real, 0)) as memo_PI
                  
                    FROM rpt_to_date@isfdb r, loan_mas@isfdb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and loan_mas.LOAN_PRODUCT = p_product
                     and loan_mas.loan_code = r.loan_code
                        -- and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'V'
                   group by r.trans_type, r.pur_code
                   order by trans_type desc) loop
      
        if id1.pur_code = 'MV' then
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := -1 *
                                        (id1.memo_pricipal - id1.memo_NI);
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := -1 *
                                        (id1.memo_pricipal - id1.memo_NI);
          w_LoanLedger.Interest_dr   := -1 * id1.memo_NI;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := -1 * id1.memo_NI;
          w_LoanLedger.Total_bal     := -1 * (id1.memo_pricipal);
          pipe row(w_LoanLedger);
        
        else
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := id1.prin_dr;
          w_LoanLedger.Principal_cr  := id1.prin_cr;
          w_LoanLedger.Principal_Bal := id1.prin_bal;
          w_LoanLedger.Interest_dr   := id1.int_dr;
          w_LoanLedger.Interest_cr   := id1.int_cr;
          w_LoanLedger.Interest_Bal  := id1.int_bal;
          w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
          pipe row(w_LoanLedger);
        
        end if;
      
      end loop;
    
      w_LoanLedger.particuars      := 'MEMO';
      w_LoanLedger.particular_code := 4;
      for idx in (SELECT
                  
                   sum(nvl(r.real_amt, 0)) as memo_pricipal,
                   sum(nvl(r.int_real, 0)) as memo_NI,
                   sum(nvl(r.lump_real, 0)) as memo_LI,
                   sum(nvl(r.pen_real, 0)) as memo_PI
                  --  sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                  -- sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                    FROM rpt_to_date@isfdb r, loan_mas@isfdb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and loan_mas.LOAN_PRODUCT = p_product
                     and loan_mas.loan_code = r.loan_code
                        --   and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'M') loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PRINCIPAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := (idx.memo_pricipal - idx.memo_NI);
        w_LoanLedger.Principal_Bal := -1 *
                                      (idx.memo_pricipal - idx.memo_NI);
      
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        w_LoanLedger.Total_bal    := -1 * (idx.memo_pricipal - idx.memo_NI);
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_NI;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_NI;
        w_LoanLedger.Total_bal     := -1 * idx.memo_NI;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'LI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_li;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
        w_LoanLedger.Total_bal     := -1 * idx.memo_li;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_pi;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_pi;
        w_LoanLedger.Total_bal     := -1 * idx.memo_pi;
        pipe row(w_LoanLedger);
      
      /*   V_TRANSL                   := V_TRANSL + 1;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Serial        := V_TRANSL;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.code          := 'GS';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_dr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_cr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_Bal := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_dr   := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  pipe row(w_LoanLedger);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                */
      end loop;
      w_LoanLedger.particuars      := 'INTEREST CHARGED';
      w_LoanLedger.particular_code := 5;
      for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                         sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                         sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                    from tmp_rpt_bal@isfdb yr_end_bal, loan_mas@isfdb
                   where yr_end_bal.loc_code = p_branch_code
                     and yr_end_bal.loc_code = loan_mas.loc_code
                     and loan_mas.LOAN_PRODUCT = p_product
                     and substr(yr_end_bal.loan_code, 1, 1) = p_loan_type
                     and yr_end_bal.loan_code = loan_mas.loan_code
                     and yr_end_bal.fin_year = p_fin_year) loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NORMAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_normal;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
        w_LoanLedger.Total_bal     := idx.int_charg_normal;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'IDCP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
        w_LoanLedger.Total_bal     := idx.int_charg_idcp;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_pi;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
        w_LoanLedger.Total_bal     := idx.int_charg_pi;
        pipe row(w_LoanLedger);
      end loop;
    end if;
  end fn_get_loan_ledger_isf;

  function fn_get_loan_ledger_ocr(p_branch_code in varchar2,
                                  p_product     in varchar2,
                                  p_loan_type   in varchar2,
                                  p_fin_year    in varchar2,
                                  p_report_type in varchar2)
    return V_LoanLedger
    pipelined is
    w_LoanLedger LoanLedger;
    V_TRANSL     NUMBER := 1;
  begin
    ----------------------BF Correction ---------------------------
    w_LoanLedger.particuars      := 'B.F.';
    w_LoanLedger.particular_code := 1;
    for idx in (SELECT sum(PRINCIPAL_CR) PRINCIPAL_CR,
                       sum(PRINCIPAL_DR) PRINCIPAL_DR,
                       sum(NORMAL_CR) NORMAL_CR,
                       sum(NORMAL_DR) NORMAL_DR,
                       sum(LUMP_CR) LUMP_CR,
                       sum(LUMP_DR) LUMP_DR,
                       sum(IDIP_CR) IDIP_CR,
                       sum(IDIP_DR) IDIP_DR
                  FROM (select case SIGN(yr.cum_prin_bal)
                                 when -1 then
                                  yr.cum_prin_bal
                                 else
                                  0
                               end principal_cr,
                               case SIGN(yr.cum_prin_bal)
                                 when 1 then
                                  yr.cum_prin_bal
                                 else
                                  0
                               end principal_dr,
                               
                               case SIGN(yr.cum_int_bal)
                                 when -1 then
                                  yr.cum_int_bal
                                 else
                                  0
                               end Normal_cr,
                               
                               case SIGN(yr.cum_int_bal)
                                 when 1 then
                                  yr.cum_int_bal
                                 else
                                  0
                               end Normal_dr,
                               
                               case SIGN(yr.cum_LUMP_inst)
                                 when -1 then
                                  yr.cum_LUMP_inst
                                 else
                                  0
                               end lump_cr,
                               
                               case SIGN(yr.cum_LUMP_inst)
                                 when 1 then
                                  yr.cum_LUMP_inst
                                 else
                                  0
                               end lump_dr,
                               case SIGN(yr.Cum_Pen_Int_amt)
                                 when -1 then
                                  yr.Cum_Pen_Int_amt
                                 else
                                  0
                               end IDIP_cr,
                               
                               case SIGN(yr.Cum_Pen_Int_amt)
                                 when 1 then
                                  yr.Cum_Pen_Int_amt
                                 else
                                  0
                               end IDIP_dr
                        
                          from yr_end_bal@ocrdb yr, loan_mas@ocrdb
                         WHERE loan_mas.loc_code = p_branch_code
                           and loan_mas.loc_code = yr.loc_code
                           and loan_mas.loan_type = p_loan_type
                           and loan_mas.LOAN_PRODUCT = p_product
                           and loan_mas.loan_code = yr.loan_code
                              --  and loan_mas.loan_active = 'Y'
                           and yr.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
                               SUBSTR(p_fin_year, 1, 4))) loop
    
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'PRINCIPAL';
      w_LoanLedger.Principal_dr  := IDX.PRINCIPAL_DR;
      w_LoanLedger.Principal_cr  := IDX.PRINCIPAL_CR;
      w_LoanLedger.Principal_Bal := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
      w_LoanLedger.Interest_dr   := 0;
      w_LoanLedger.Interest_cr   := 0;
      w_LoanLedger.Interest_Bal  := 0;
      w_LoanLedger.Total_bal     := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
      pipe row(w_LoanLedger);
    
      V_TRANSL                   := V_TRANSL + 1;
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'NORMAL';
      w_LoanLedger.Principal_dr  := 0;
      w_LoanLedger.Principal_cr  := 0;
      w_LoanLedger.Principal_Bal := 0;
      w_LoanLedger.Interest_dr   := idx.normal_dr;
      w_LoanLedger.Interest_cr   := -1 * idx.normal_cr;
      w_LoanLedger.Interest_Bal  := idx.normal_dr + idx.normal_cr;
      w_LoanLedger.Total_bal     := idx.normal_dr + idx.normal_cr;
      pipe row(w_LoanLedger);
    
      V_TRANSL                   := V_TRANSL + 1;
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'LUMP';
      w_LoanLedger.Principal_dr  := 0;
      w_LoanLedger.Principal_cr  := 0;
      w_LoanLedger.Principal_Bal := 0;
      w_LoanLedger.Interest_dr   := idx.lump_dr;
      w_LoanLedger.Interest_cr   := -1 * idx.lump_cr;
      w_LoanLedger.Interest_Bal  := idx.lump_dr + idx.lump_cr;
      w_LoanLedger.Total_bal     := idx.lump_dr + idx.lump_cr;
      pipe row(w_LoanLedger);
    
      V_TRANSL                   := V_TRANSL + 1;
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'IDIP';
      w_LoanLedger.Principal_dr  := 0;
      w_LoanLedger.Principal_cr  := 0;
      w_LoanLedger.Principal_Bal := 0;
      w_LoanLedger.Interest_dr   := idx.idip_dr;
      w_LoanLedger.Interest_cr   := -1 * idx.idip_cr;
      w_LoanLedger.Interest_Bal  := idx.idip_dr + idx.idip_cr;
      w_LoanLedger.Total_bal     := idx.idip_dr + idx.idip_cr;
      pipe row(w_LoanLedger);
    end loop;
    ------------------------------Disburse---------------------------------------
  
    if p_report_type = 'F' then
    
      w_LoanLedger.particuars      := 'DISBURSE';
      w_LoanLedger.particular_code := 2;
      SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
        into w_LoanLedger.Principal_dr,
             w_LoanLedger.Principal_Bal,
             w_LoanLedger.Total_bal
        FROM transaction@ocrdb r, loan_mas@ocrdb
       WHERE loan_mas.loc_code = p_branch_code
         and loan_mas.loc_code = r.loc_code
         and loan_mas.LOAN_PRODUCT = p_product
         and loan_mas.loan_type = p_loan_type
         and loan_mas.loan_code = r.loan_code
         and loan_mas.loan_active = 'Y'
         and r.fin_year = p_fin_year
         and r.trans_type = 'D';
    
      V_TRANSL                  := V_TRANSL + 1;
      w_LoanLedger.Serial       := V_TRANSL;
      w_LoanLedger.code         := 'DISBURSE';
      w_LoanLedger.Principal_cr := 0;
      w_LoanLedger.Interest_dr  := 0;
      w_LoanLedger.Interest_cr  := 0;
      w_LoanLedger.Interest_Bal := 0;
      pipe row(w_LoanLedger);
    
      w_LoanLedger.particuars      := 'VOUCHER';
      w_LoanLedger.particular_code := 3;
      for id1 in (SELECT r.trans_type,
                         pur_code,
                         decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                         sum(nvl(r.prin_cr, 0)) as prin_cr,
                         (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                         sum(nvl(r.int_dr, 0)) as int_dr,
                         sum(nvl(r.int_cr, 0)) as int_cr,
                         (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal,
                         sum(nvl(r.real_amt, 0)) as memo_pricipal,
                         sum(nvl(r.int_real, 0)) as memo_NI,
                         sum(nvl(r.lump_real, 0)) as memo_LI,
                         sum(nvl(r.pen_real, 0)) as memo_PI
                    FROM transaction@ocrdb r, loan_mas@ocrdb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and loan_mas.loan_code = r.loan_code
                     and loan_mas.LOAN_PRODUCT = p_product
                        --  and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'V'
                   group by r.trans_type, r.pur_code
                   order by trans_type desc) loop
        if id1.pur_code = 'MV' then
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := -1 *
                                        (id1.memo_pricipal - id1.memo_NI);
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := -1 *
                                        (id1.memo_pricipal - id1.memo_NI);
          w_LoanLedger.Interest_dr   := -1 * id1.memo_NI;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := -1 * id1.memo_NI;
          w_LoanLedger.Total_bal     := -1 * (id1.memo_pricipal);
          pipe row(w_LoanLedger);
        
        else
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := id1.prin_dr;
          w_LoanLedger.Principal_cr  := id1.prin_cr;
          w_LoanLedger.Principal_Bal := id1.prin_bal;
          w_LoanLedger.Interest_dr   := id1.int_dr;
          w_LoanLedger.Interest_cr   := id1.int_cr;
          w_LoanLedger.Interest_Bal  := id1.int_bal;
          w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
          pipe row(w_LoanLedger);
        
        end if;
      
      end loop;
    
      w_LoanLedger.particuars      := 'MEMO';
      w_LoanLedger.particular_code := 4;
      for idx in (SELECT sum(nvl(r.real_amt, 0)) as memo_pricipal,
                         sum(nvl(r.int_real, 0)) as memo_NI,
                         sum(nvl(r.lump_real, 0)) as memo_LI,
                         sum(nvl(r.pen_real, 0)) as memo_PI
                  --   sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                  -- sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                    FROM transaction@ocrdb r, loan_mas@ocrdb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and loan_mas.loan_code = r.loan_code
                     and loan_mas.LOAN_PRODUCT = p_product
                        -- and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'M') loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PRINCIPAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := (idx.memo_pricipal - idx.memo_NI);
        w_LoanLedger.Principal_Bal := -1 *
                                      (idx.memo_pricipal - idx.memo_NI);
      
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        w_LoanLedger.Total_bal    := -1 * (idx.memo_pricipal - idx.memo_NI);
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_NI;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_NI;
        w_LoanLedger.Total_bal     := -1 * idx.memo_NI;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'LI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_li;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
        w_LoanLedger.Total_bal     := -1 * idx.memo_li;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_PI;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_PI;
        w_LoanLedger.Total_bal     := -1 * idx.memo_PI;
        pipe row(w_LoanLedger);
      
      /*
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  V_TRANSL                   := V_TRANSL + 1;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Serial        := V_TRANSL;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.code          := 'GS';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_dr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_cr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_Bal := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_dr   := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  pipe row(w_LoanLedger);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                */
      end loop;
      w_LoanLedger.particuars      := 'INTEREST CHARGED';
      w_LoanLedger.particular_code := 5;
      for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                         sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                         sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                    from yr_end_bal@ocrdb, loan_mas@ocrdb
                   where yr_end_bal.loc_code = p_branch_code
                     and yr_end_bal.loc_code = loan_mas.loc_code
                     and loan_mas.LOAN_PRODUCT = p_product
                     and substr(yr_end_bal.loan_code, 1, 1) = p_loan_type
                     and yr_end_bal.loan_code = loan_mas.loan_code
                     and yr_end_bal.fin_year = p_fin_year) loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NORMAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_normal;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
        w_LoanLedger.Total_bal     := idx.int_charg_normal;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'IDCP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
        w_LoanLedger.Total_bal     := idx.int_charg_idcp;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_pi;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
        w_LoanLedger.Total_bal     := idx.int_charg_pi;
        pipe row(w_LoanLedger);
      
      end loop;
    else
    
      w_LoanLedger.particuars      := 'DISBURSE';
      w_LoanLedger.particular_code := 2;
      SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
        into w_LoanLedger.Principal_dr,
             w_LoanLedger.Principal_Bal,
             w_LoanLedger.Total_bal
        FROM rpt_to_date@ocrdb r, loan_mas@ocrdb
       WHERE loan_mas.loc_code = p_branch_code
         and loan_mas.loc_code = r.loc_code
         and loan_mas.LOAN_PRODUCT = p_product
         and loan_mas.loan_type = p_loan_type
         and loan_mas.loan_code = r.loan_code
            --and loan_mas.loan_active = 'Y'
         and r.fin_year = p_fin_year
         and r.trans_type = 'D';
    
      V_TRANSL                  := V_TRANSL + 1;
      w_LoanLedger.Serial       := V_TRANSL;
      w_LoanLedger.code         := 'DISBURSE';
      w_LoanLedger.Principal_cr := 0;
      w_LoanLedger.Interest_dr  := 0;
      w_LoanLedger.Interest_cr  := 0;
      w_LoanLedger.Interest_Bal := 0;
      pipe row(w_LoanLedger);
    
      w_LoanLedger.particuars      := 'VOUCHER';
      w_LoanLedger.particular_code := 3;
      for id1 in (SELECT r.trans_type,
                         pur_code,
                         decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                         sum(nvl(r.prin_cr, 0)) as prin_cr,
                         (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                         sum(nvl(r.int_dr, 0)) as int_dr,
                         sum(nvl(r.int_cr, 0)) as int_cr,
                         (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal,
                         sum(nvl(r.real_amt, 0)) as memo_pricipal,
                         sum(nvl(r.int_real, 0)) as memo_NI,
                         sum(nvl(r.lump_real, 0)) as memo_LI,
                         sum(nvl(r.pen_real, 0)) as memo_PI
                    FROM rpt_to_date@ocrdb r, loan_mas@ocrdb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and loan_mas.LOAN_PRODUCT = p_product
                     and loan_mas.loan_code = r.loan_code
                        --  and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'V'
                   group by r.trans_type, r.pur_code
                   order by trans_type desc) loop
      
        if id1.pur_code = 'MV' then
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := -1 *
                                        (id1.memo_pricipal - id1.memo_NI);
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := -1 *
                                        (id1.memo_pricipal - id1.memo_NI);
          w_LoanLedger.Interest_dr   := -1 * id1.memo_NI;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := -1 * id1.memo_NI;
          w_LoanLedger.Total_bal     := -1 * (id1.memo_pricipal);
          pipe row(w_LoanLedger);
        
        else
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := id1.prin_dr;
          w_LoanLedger.Principal_cr  := id1.prin_cr;
          w_LoanLedger.Principal_Bal := id1.prin_bal;
          w_LoanLedger.Interest_dr   := id1.int_dr;
          w_LoanLedger.Interest_cr   := id1.int_cr;
          w_LoanLedger.Interest_Bal  := id1.int_bal;
          w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
          pipe row(w_LoanLedger);
        
        end if;
      
      end loop;
    
      w_LoanLedger.particuars      := 'MEMO';
      w_LoanLedger.particular_code := 4;
      for idx in (SELECT
                  
                   sum(nvl(r.real_amt, 0)) as memo_pricipal,
                   sum(nvl(r.int_real, 0)) as memo_NI,
                   sum(nvl(r.lump_real, 0)) as memo_LI,
                   sum(nvl(r.pen_real, 0)) as memo_PI
                  --  sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                  -- sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                    FROM rpt_to_date@ocrdb r, loan_mas@ocrdb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and loan_mas.LOAN_PRODUCT = p_product
                     and loan_mas.loan_code = r.loan_code
                        --   and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'M') loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PRINCIPAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := (idx.memo_pricipal - idx.memo_NI);
        w_LoanLedger.Principal_Bal := -1 *
                                      (idx.memo_pricipal - idx.memo_NI);
      
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        w_LoanLedger.Total_bal    := -1 * (idx.memo_pricipal - idx.memo_NI);
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_NI;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_NI;
        w_LoanLedger.Total_bal     := -1 * idx.memo_NI;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'LI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_li;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
        w_LoanLedger.Total_bal     := -1 * idx.memo_li;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_pi;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_pi;
        w_LoanLedger.Total_bal     := -1 * idx.memo_pi;
        pipe row(w_LoanLedger);
      
      /*   V_TRANSL                   := V_TRANSL + 1;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Serial        := V_TRANSL;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.code          := 'GS';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_dr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_cr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_Bal := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_dr   := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  pipe row(w_LoanLedger);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                */
      end loop;
      w_LoanLedger.particuars      := 'INTEREST CHARGED';
      w_LoanLedger.particular_code := 5;
      for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                         sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                         sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                    from tmp_rpt_bal@ocrdb yr_end_bal, loan_mas@ocrdb
                   where yr_end_bal.loc_code = p_branch_code
                     and yr_end_bal.loc_code = loan_mas.loc_code
                     and loan_mas.LOAN_PRODUCT = p_product
                     and substr(yr_end_bal.loan_code, 1, 1) = p_loan_type
                     and yr_end_bal.loan_code = loan_mas.loan_code
                     and yr_end_bal.fin_year = p_fin_year) loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NORMAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_normal;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
        w_LoanLedger.Total_bal     := idx.int_charg_normal;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'IDCP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
        w_LoanLedger.Total_bal     := idx.int_charg_idcp;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_pi;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
        w_LoanLedger.Total_bal     := idx.int_charg_pi;
        pipe row(w_LoanLedger);
      end loop;
    end if;
  end fn_get_loan_ledger_ocr;

  function fn_get_Shot_loan_stmt(p_branch_code    in varchar2,
                                 p_loan_code      in varchar2,
                                 p_fin_year       in varchar2,
                                 p_report_type    in varchar2,
                                 p_product_mature in varchar2)
    return V_LoanLedger
    pipelined is
    w_LoanLedger LoanLedger;
    V_TRANSL     NUMBER := 1;
  begin
    ----------------------BF Correction ---------------------------
    if p_product_mature = 'EMI' then
      w_LoanLedger.particuars      := 'B.F.';
      w_LoanLedger.particular_code := 1;
      for idx in (SELECT sum(PRINCIPAL_CR) PRINCIPAL_CR,
                         sum(PRINCIPAL_DR) PRINCIPAL_DR,
                         sum(NORMAL_CR) NORMAL_CR,
                         sum(NORMAL_DR) NORMAL_DR,
                         sum(LUMP_CR) LUMP_CR,
                         sum(LUMP_DR) LUMP_DR,
                         sum(IDIP_CR) IDIP_CR,
                         sum(IDIP_DR) IDIP_DR
                    FROM (select case SIGN(yr.cum_prin_bal)
                                   when -1 then
                                    yr.cum_prin_bal
                                   else
                                    0
                                 end principal_cr,
                                 case SIGN(yr.cum_prin_bal)
                                   when 1 then
                                    yr.cum_prin_bal
                                   else
                                    0
                                 end principal_dr,
                                 
                                 case SIGN(yr.cum_int_bal)
                                   when -1 then
                                    yr.cum_int_bal
                                   else
                                    0
                                 end Normal_cr,
                                 
                                 case SIGN(yr.cum_int_bal)
                                   when 1 then
                                    yr.cum_int_bal
                                   else
                                    0
                                 end Normal_dr,
                                 
                                 case SIGN(yr.cum_LUMP_inst)
                                   when -1 then
                                    yr.cum_LUMP_inst
                                   else
                                    0
                                 end lump_cr,
                                 
                                 case SIGN(yr.cum_LUMP_inst)
                                   when 1 then
                                    yr.cum_LUMP_inst
                                   else
                                    0
                                 end lump_dr,
                                 case SIGN(yr.Cum_Pen_Int_amt)
                                   when -1 then
                                    yr.Cum_Pen_Int_amt
                                   else
                                    0
                                 end IDIP_cr,
                                 
                                 case SIGN(yr.Cum_Pen_Int_amt)
                                   when 1 then
                                    yr.Cum_Pen_Int_amt
                                   else
                                    0
                                 end IDIP_dr
                          
                            from yr_end_bal@emidb yr, loan_mas@emidb
                           WHERE loan_mas.loc_code = p_branch_code
                             and loan_mas.loc_code = yr.loc_code
                             and loan_mas.loan_code = p_loan_code
                             and loan_mas.loan_code = yr.loan_code
                             and loan_mas.loan_active = 'Y'
                             and yr.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
                                 SUBSTR(p_fin_year, 1, 4))) loop
      
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PRINCIPAL';
        w_LoanLedger.Principal_dr  := IDX.PRINCIPAL_DR;
        w_LoanLedger.Principal_cr  := IDX.PRINCIPAL_CR;
        w_LoanLedger.Principal_Bal := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := 0;
        w_LoanLedger.Total_bal     := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NORMAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.normal_dr;
        w_LoanLedger.Interest_cr   := -1 * idx.normal_cr;
        w_LoanLedger.Interest_Bal  := idx.normal_dr + idx.normal_cr;
        w_LoanLedger.Total_bal     := idx.normal_dr + idx.normal_cr;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'LUMP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.lump_dr;
        w_LoanLedger.Interest_cr   := -1 * idx.lump_cr;
        w_LoanLedger.Interest_Bal  := idx.lump_dr + idx.lump_cr;
        w_LoanLedger.Total_bal     := idx.lump_dr + idx.lump_cr;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'IDIP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.idip_dr;
        w_LoanLedger.Interest_cr   := -1 * idx.idip_cr;
        w_LoanLedger.Interest_Bal  := idx.idip_dr + idx.idip_cr;
        w_LoanLedger.Total_bal     := idx.idip_dr + idx.idip_cr;
        pipe row(w_LoanLedger);
      end loop;
      ------------------------------Disburse---------------------------------------
    
      if p_report_type = 'F' then
      
        w_LoanLedger.particuars      := 'DISBURSE';
        w_LoanLedger.particular_code := 2;
        SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
          into w_LoanLedger.Principal_dr,
               w_LoanLedger.Principal_Bal,
               w_LoanLedger.Total_bal
          FROM transaction@emidb r, loan_mas@emidb
         WHERE loan_mas.loc_code = p_branch_code
           and loan_mas.loc_code = r.loc_code
           and loan_mas.loan_code = p_loan_code
           and loan_mas.loan_code = r.loan_code
           and loan_mas.loan_active = 'Y'
           and r.fin_year = p_fin_year
           and r.trans_type = 'D';
      
        V_TRANSL                  := V_TRANSL + 1;
        w_LoanLedger.Serial       := V_TRANSL;
        w_LoanLedger.code         := 'DISBURSE';
        w_LoanLedger.Principal_cr := 0;
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        pipe row(w_LoanLedger);
      
        w_LoanLedger.particuars      := 'VOUCHER';
        w_LoanLedger.particular_code := 3;
        for id1 in (SELECT r.trans_type,
                           pur_code,
                           decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                           sum(nvl(r.prin_cr, 0)) as prin_cr,
                           (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                           sum(nvl(r.int_dr, 0)) as int_dr,
                           sum(nvl(r.int_cr, 0)) as int_cr,
                           (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal
                    
                      FROM transaction@emidb r, loan_mas@emidb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'V'
                     group by r.trans_type, r.pur_code
                     order by trans_type desc) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := id1.prin_dr;
          w_LoanLedger.Principal_cr  := id1.prin_cr;
          w_LoanLedger.Principal_Bal := id1.prin_bal;
          w_LoanLedger.Interest_dr   := id1.int_dr;
          w_LoanLedger.Interest_cr   := id1.int_cr;
          w_LoanLedger.Interest_Bal  := id1.int_bal;
          w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
          pipe row(w_LoanLedger);
        
        end loop;
      
        w_LoanLedger.particuars      := 'MEMO';
        w_LoanLedger.particular_code := 4;
        for idx in (SELECT sum(nvl(r.real_amt, 0)) as memo_pricipal,
                           sum(nvl(r.int_real, 0)) as memo_NI,
                           sum(nvl(r.lump_real, 0)) as memo_LI,
                           sum(nvl(r.pen_real, 0)) as memo_PI
                    --   sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                    -- sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                      FROM transaction@emidb r, loan_mas@emidb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'M') loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PRINCIPAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := (idx.memo_pricipal - idx.memo_NI);
          w_LoanLedger.Principal_Bal := -1 *
                                        (idx.memo_pricipal - idx.memo_NI);
        
          w_LoanLedger.Interest_dr  := 0;
          w_LoanLedger.Interest_cr  := 0;
          w_LoanLedger.Interest_Bal := 0;
          w_LoanLedger.Total_bal    := -1 *
                                       (idx.memo_pricipal - idx.memo_NI);
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_NI;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_NI;
          w_LoanLedger.Total_bal     := -1 * idx.memo_NI;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'LI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_li;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
          w_LoanLedger.Total_bal     := -1 * idx.memo_li;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_PI;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_PI;
          w_LoanLedger.Total_bal     := -1 * idx.memo_PI;
          pipe row(w_LoanLedger);
        
        /*
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        V_TRANSL                   := V_TRANSL + 1;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Serial        := V_TRANSL;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.code          := 'GS';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_dr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_cr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_Bal := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_dr   := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        pipe row(w_LoanLedger);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      */
        end loop;
        w_LoanLedger.particuars      := 'INTEREST CHARGED';
        w_LoanLedger.particular_code := 5;
        for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                           sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                           sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                      from yr_end_bal@emidb, loan_mas@emidb
                     where yr_end_bal.loc_code = p_branch_code
                       and yr_end_bal.loc_code = loan_mas.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and yr_end_bal.loan_code = loan_mas.loan_code
                       and yr_end_bal.fin_year = p_fin_year) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NORMAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_normal;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
          w_LoanLedger.Total_bal     := idx.int_charg_normal;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'IDCP';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
          w_LoanLedger.Total_bal     := idx.int_charg_idcp;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_pi;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
          w_LoanLedger.Total_bal     := idx.int_charg_pi;
          pipe row(w_LoanLedger);
        
        end loop;
      else
      
        w_LoanLedger.particuars      := 'DISBURSE';
        w_LoanLedger.particular_code := 2;
        SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
          into w_LoanLedger.Principal_dr,
               w_LoanLedger.Principal_Bal,
               w_LoanLedger.Total_bal
          FROM rpt_to_date@emidb r, loan_mas@emidb
         WHERE loan_mas.loc_code = p_branch_code
           and loan_mas.loc_code = r.loc_code
           and loan_mas.loan_code = p_loan_code
           and loan_mas.loan_code = r.loan_code
           and loan_mas.loan_active = 'Y'
           and r.fin_year = p_fin_year
           and r.trans_type = 'D';
      
        V_TRANSL                  := V_TRANSL + 1;
        w_LoanLedger.Serial       := V_TRANSL;
        w_LoanLedger.code         := 'DISBURSE';
        w_LoanLedger.Principal_cr := 0;
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        pipe row(w_LoanLedger);
      
        w_LoanLedger.particuars      := 'VOUCHER';
        w_LoanLedger.particular_code := 3;
        for id1 in (SELECT r.trans_type,
                           pur_code,
                           decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                           sum(nvl(r.prin_cr, 0)) as prin_cr,
                           (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                           sum(nvl(r.int_dr, 0)) as int_dr,
                           sum(nvl(r.int_cr, 0)) as int_cr,
                           (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal
                    
                      FROM rpt_to_date@emidb r, loan_mas@emidb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'V'
                     group by r.trans_type, r.pur_code
                     order by trans_type desc) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := id1.prin_dr;
          w_LoanLedger.Principal_cr  := id1.prin_cr;
          w_LoanLedger.Principal_Bal := id1.prin_bal;
          w_LoanLedger.Interest_dr   := id1.int_dr;
          w_LoanLedger.Interest_cr   := id1.int_cr;
          w_LoanLedger.Interest_Bal  := id1.int_bal;
          w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
          pipe row(w_LoanLedger);
        
        end loop;
      
        w_LoanLedger.particuars      := 'MEMO';
        w_LoanLedger.particular_code := 4;
        for idx in (SELECT
                    
                     sum(nvl(r.real_amt, 0)) as memo_pricipal,
                     sum(nvl(r.int_real, 0)) as memo_NI,
                     sum(nvl(r.lump_real, 0)) as memo_LI,
                     sum(nvl(r.pen_real, 0)) as memo_PI
                    --  sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                    -- sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                      FROM rpt_to_date@emidb r, loan_mas@emidb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'M') loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PRINCIPAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := (idx.memo_pricipal - idx.memo_NI);
          w_LoanLedger.Principal_Bal := -1 *
                                        (idx.memo_pricipal - idx.memo_NI);
        
          w_LoanLedger.Interest_dr  := 0;
          w_LoanLedger.Interest_cr  := 0;
          w_LoanLedger.Interest_Bal := 0;
          w_LoanLedger.Total_bal    := -1 *
                                       (idx.memo_pricipal - idx.memo_NI);
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_NI;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_NI;
          w_LoanLedger.Total_bal     := -1 * idx.memo_NI;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'LI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_li;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
          w_LoanLedger.Total_bal     := -1 * idx.memo_li;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_pi;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_pi;
          w_LoanLedger.Total_bal     := -1 * idx.memo_pi;
          pipe row(w_LoanLedger);
        
        /*   V_TRANSL                   := V_TRANSL + 1;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Serial        := V_TRANSL;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.code          := 'GS';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_dr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_cr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_Bal := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_dr   := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        pipe row(w_LoanLedger);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      */
        end loop;
        w_LoanLedger.particuars      := 'INTEREST CHARGED';
        w_LoanLedger.particular_code := 5;
        for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                           sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                           sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                      from tmp_rpt_bal@emidb yr_end_bal, loan_mas@emidb
                     where yr_end_bal.loc_code = p_branch_code
                       and yr_end_bal.loc_code = loan_mas.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and yr_end_bal.loan_code = loan_mas.loan_code
                       and yr_end_bal.fin_year = p_fin_year) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NORMAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_normal;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
          w_LoanLedger.Total_bal     := idx.int_charg_normal;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'IDCP';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
          w_LoanLedger.Total_bal     := idx.int_charg_idcp;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_pi;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
          w_LoanLedger.Total_bal     := idx.int_charg_pi;
          pipe row(w_LoanLedger);
        end loop;
      end if;
    elsif p_product_mature = 'ISF' then
      w_LoanLedger.particuars      := 'B.F.';
      w_LoanLedger.particular_code := 1;
      for idx in (SELECT sum(PRINCIPAL_CR) PRINCIPAL_CR,
                         sum(PRINCIPAL_DR) PRINCIPAL_DR,
                         sum(NORMAL_CR) NORMAL_CR,
                         sum(NORMAL_DR) NORMAL_DR,
                         sum(LUMP_CR) LUMP_CR,
                         sum(LUMP_DR) LUMP_DR,
                         sum(IDIP_CR) IDIP_CR,
                         sum(IDIP_DR) IDIP_DR
                    FROM (select case SIGN(yr.cum_prin_bal)
                                   when -1 then
                                    yr.cum_prin_bal
                                   else
                                    0
                                 end principal_cr,
                                 case SIGN(yr.cum_prin_bal)
                                   when 1 then
                                    yr.cum_prin_bal
                                   else
                                    0
                                 end principal_dr,
                                 
                                 case SIGN(yr.cum_int_bal)
                                   when -1 then
                                    yr.cum_int_bal
                                   else
                                    0
                                 end Normal_cr,
                                 
                                 case SIGN(yr.cum_int_bal)
                                   when 1 then
                                    yr.cum_int_bal
                                   else
                                    0
                                 end Normal_dr,
                                 
                                 case SIGN(yr.cum_LUMP_inst)
                                   when -1 then
                                    yr.cum_LUMP_inst
                                   else
                                    0
                                 end lump_cr,
                                 
                                 case SIGN(yr.cum_LUMP_inst)
                                   when 1 then
                                    yr.cum_LUMP_inst
                                   else
                                    0
                                 end lump_dr,
                                 case SIGN(yr.Cum_Pen_Int_amt)
                                   when -1 then
                                    yr.Cum_Pen_Int_amt
                                   else
                                    0
                                 end IDIP_cr,
                                 
                                 case SIGN(yr.Cum_Pen_Int_amt)
                                   when 1 then
                                    yr.Cum_Pen_Int_amt
                                   else
                                    0
                                 end IDIP_dr
                          
                            from yr_end_bal@isfdb yr, loan_mas@isfdb
                           WHERE loan_mas.loc_code = p_branch_code
                             and loan_mas.loc_code = yr.loc_code
                             and loan_mas.loan_code = p_loan_code
                             and loan_mas.loan_code = yr.loan_code
                             and loan_mas.loan_active = 'Y'
                             and yr.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
                                 SUBSTR(p_fin_year, 1, 4))) loop
      
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PRINCIPAL';
        w_LoanLedger.Principal_dr  := IDX.PRINCIPAL_DR;
        w_LoanLedger.Principal_cr  := IDX.PRINCIPAL_CR;
        w_LoanLedger.Principal_Bal := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := 0;
        w_LoanLedger.Total_bal     := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NORMAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.normal_dr;
        w_LoanLedger.Interest_cr   := -1 * idx.normal_cr;
        w_LoanLedger.Interest_Bal  := idx.normal_dr + idx.normal_cr;
        w_LoanLedger.Total_bal     := idx.normal_dr + idx.normal_cr;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'LUMP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.lump_dr;
        w_LoanLedger.Interest_cr   := -1 * idx.lump_cr;
        w_LoanLedger.Interest_Bal  := idx.lump_dr + idx.lump_cr;
        w_LoanLedger.Total_bal     := idx.lump_dr + idx.lump_cr;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'IDIP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.idip_dr;
        w_LoanLedger.Interest_cr   := -1 * idx.idip_cr;
        w_LoanLedger.Interest_Bal  := idx.idip_dr + idx.idip_cr;
        w_LoanLedger.Total_bal     := idx.idip_dr + idx.idip_cr;
        pipe row(w_LoanLedger);
      end loop;
      ------------------------------Disburse---------------------------------------
    
      if p_report_type = 'F' then
      
        w_LoanLedger.particuars      := 'DISBURSE';
        w_LoanLedger.particular_code := 2;
        SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
          into w_LoanLedger.Principal_dr,
               w_LoanLedger.Principal_Bal,
               w_LoanLedger.Total_bal
          FROM transaction@isfdb r, loan_mas@isfdb
         WHERE loan_mas.loc_code = p_branch_code
           and loan_mas.loc_code = r.loc_code
           and loan_mas.loan_code = p_loan_code
           and loan_mas.loan_code = r.loan_code
           and loan_mas.loan_active = 'Y'
           and r.fin_year = p_fin_year
           and r.trans_type = 'D';
      
        V_TRANSL                  := V_TRANSL + 1;
        w_LoanLedger.Serial       := V_TRANSL;
        w_LoanLedger.code         := 'DISBURSE';
        w_LoanLedger.Principal_cr := 0;
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        pipe row(w_LoanLedger);
      
        w_LoanLedger.particuars      := 'VOUCHER';
        w_LoanLedger.particular_code := 3;
        for id1 in (SELECT r.trans_type,
                           pur_code,
                           decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                           sum(nvl(r.prin_cr, 0)) as prin_cr,
                           (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                           sum(nvl(r.int_dr, 0)) as int_dr,
                           sum(nvl(r.int_cr, 0)) as int_cr,
                           (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal
                    
                      FROM transaction@isfdb r, loan_mas@isfdb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'V'
                     group by r.trans_type, r.pur_code
                     order by trans_type desc) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := id1.prin_dr;
          w_LoanLedger.Principal_cr  := id1.prin_cr;
          w_LoanLedger.Principal_Bal := id1.prin_bal;
          w_LoanLedger.Interest_dr   := id1.int_dr;
          w_LoanLedger.Interest_cr   := id1.int_cr;
          w_LoanLedger.Interest_Bal  := id1.int_bal;
          w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
          pipe row(w_LoanLedger);
        
        end loop;
      
        w_LoanLedger.particuars      := 'MEMO';
        w_LoanLedger.particular_code := 4;
        for idx in (SELECT sum(nvl(r.real_amt, 0)) as memo_pricipal,
                           sum(nvl(r.int_real, 0)) as memo_NI,
                           sum(nvl(r.lump_real, 0)) as memo_LI,
                           sum(nvl(r.pen_real, 0)) as memo_PI
                    --   sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                    -- sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                      FROM transaction@isfdb r, loan_mas@isfdb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'M') loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PRINCIPAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := (idx.memo_pricipal - idx.memo_NI);
          w_LoanLedger.Principal_Bal := -1 *
                                        (idx.memo_pricipal - idx.memo_NI);
        
          w_LoanLedger.Interest_dr  := 0;
          w_LoanLedger.Interest_cr  := 0;
          w_LoanLedger.Interest_Bal := 0;
          w_LoanLedger.Total_bal    := -1 *
                                       (idx.memo_pricipal - idx.memo_NI);
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_NI;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_NI;
          w_LoanLedger.Total_bal     := -1 * idx.memo_NI;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'LI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_li;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
          w_LoanLedger.Total_bal     := -1 * idx.memo_li;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_PI;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_PI;
          w_LoanLedger.Total_bal     := -1 * idx.memo_PI;
          pipe row(w_LoanLedger);
        
        /*
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        V_TRANSL                   := V_TRANSL + 1;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Serial        := V_TRANSL;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.code          := 'GS';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_dr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_cr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_Bal := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_dr   := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        pipe row(w_LoanLedger);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      */
        end loop;
        w_LoanLedger.particuars      := 'INTEREST CHARGED';
        w_LoanLedger.particular_code := 5;
        for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                           sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                           sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                      from yr_end_bal@isfdb, loan_mas@isfdb
                     where yr_end_bal.loc_code = p_branch_code
                       and yr_end_bal.loc_code = loan_mas.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and yr_end_bal.loan_code = loan_mas.loan_code
                       and yr_end_bal.fin_year = p_fin_year) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NORMAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_normal;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
          w_LoanLedger.Total_bal     := idx.int_charg_normal;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'IDCP';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
          w_LoanLedger.Total_bal     := idx.int_charg_idcp;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_pi;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
          w_LoanLedger.Total_bal     := idx.int_charg_pi;
          pipe row(w_LoanLedger);
        
        end loop;
      else
      
        w_LoanLedger.particuars      := 'DISBURSE';
        w_LoanLedger.particular_code := 2;
        SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
          into w_LoanLedger.Principal_dr,
               w_LoanLedger.Principal_Bal,
               w_LoanLedger.Total_bal
          FROM rpt_to_date@isfdb r, loan_mas@isfdb
         WHERE loan_mas.loc_code = p_branch_code
           and loan_mas.loc_code = r.loc_code
           and loan_mas.loan_code = p_loan_code
           and loan_mas.loan_code = r.loan_code
           and loan_mas.loan_active = 'Y'
           and r.fin_year = p_fin_year
           and r.trans_type = 'D';
      
        V_TRANSL                  := V_TRANSL + 1;
        w_LoanLedger.Serial       := V_TRANSL;
        w_LoanLedger.code         := 'DISBURSE';
        w_LoanLedger.Principal_cr := 0;
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        pipe row(w_LoanLedger);
      
        w_LoanLedger.particuars      := 'VOUCHER';
        w_LoanLedger.particular_code := 3;
        for id1 in (SELECT r.trans_type,
                           pur_code,
                           decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                           sum(nvl(r.prin_cr, 0)) as prin_cr,
                           (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                           sum(nvl(r.int_dr, 0)) as int_dr,
                           sum(nvl(r.int_cr, 0)) as int_cr,
                           (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal
                    
                      FROM rpt_to_date@isfdb r, loan_mas@isfdb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'V'
                     group by r.trans_type, r.pur_code
                     order by trans_type desc) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := id1.prin_dr;
          w_LoanLedger.Principal_cr  := id1.prin_cr;
          w_LoanLedger.Principal_Bal := id1.prin_bal;
          w_LoanLedger.Interest_dr   := id1.int_dr;
          w_LoanLedger.Interest_cr   := id1.int_cr;
          w_LoanLedger.Interest_Bal  := id1.int_bal;
          w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
          pipe row(w_LoanLedger);
        
        end loop;
      
        w_LoanLedger.particuars      := 'MEMO';
        w_LoanLedger.particular_code := 4;
        for idx in (SELECT
                    
                     sum(nvl(r.real_amt, 0)) as memo_pricipal,
                     sum(nvl(r.int_real, 0)) as memo_NI,
                     sum(nvl(r.lump_real, 0)) as memo_LI,
                     sum(nvl(r.pen_real, 0)) as memo_PI
                    --  sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                    -- sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                      FROM rpt_to_date@isfdb r, loan_mas@isfdb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'M') loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PRINCIPAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := (idx.memo_pricipal - idx.memo_NI);
          w_LoanLedger.Principal_Bal := -1 *
                                        (idx.memo_pricipal - idx.memo_NI);
        
          w_LoanLedger.Interest_dr  := 0;
          w_LoanLedger.Interest_cr  := 0;
          w_LoanLedger.Interest_Bal := 0;
          w_LoanLedger.Total_bal    := -1 *
                                       (idx.memo_pricipal - idx.memo_NI);
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_NI;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_NI;
          w_LoanLedger.Total_bal     := -1 * idx.memo_NI;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'LI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_li;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
          w_LoanLedger.Total_bal     := -1 * idx.memo_li;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_pi;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_pi;
          w_LoanLedger.Total_bal     := -1 * idx.memo_pi;
          pipe row(w_LoanLedger);
        
        /*   V_TRANSL                   := V_TRANSL + 1;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Serial        := V_TRANSL;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.code          := 'GS';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_dr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_cr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_Bal := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_dr   := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        pipe row(w_LoanLedger);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      */
        end loop;
        w_LoanLedger.particuars      := 'INTEREST CHARGED';
        w_LoanLedger.particular_code := 5;
        for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                           sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                           sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                      from tmp_rpt_bal@isfdb yr_end_bal, loan_mas@isfdb
                     where yr_end_bal.loc_code = p_branch_code
                       and yr_end_bal.loc_code = loan_mas.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and yr_end_bal.loan_code = loan_mas.loan_code
                       and yr_end_bal.fin_year = p_fin_year) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NORMAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_normal;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
          w_LoanLedger.Total_bal     := idx.int_charg_normal;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'IDCP';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
          w_LoanLedger.Total_bal     := idx.int_charg_idcp;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_pi;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
          w_LoanLedger.Total_bal     := idx.int_charg_pi;
          pipe row(w_LoanLedger);
        end loop;
      end if;
    elsif p_product_mature = 'OCR' then
      w_LoanLedger.particuars      := 'B.F.';
      w_LoanLedger.particular_code := 1;
      for idx in (SELECT sum(PRINCIPAL_CR) PRINCIPAL_CR,
                         sum(PRINCIPAL_DR) PRINCIPAL_DR,
                         sum(NORMAL_CR) NORMAL_CR,
                         sum(NORMAL_DR) NORMAL_DR,
                         sum(LUMP_CR) LUMP_CR,
                         sum(LUMP_DR) LUMP_DR,
                         sum(IDIP_CR) IDIP_CR,
                         sum(IDIP_DR) IDIP_DR
                    FROM (select case SIGN(yr.cum_prin_bal)
                                   when -1 then
                                    yr.cum_prin_bal
                                   else
                                    0
                                 end principal_cr,
                                 case SIGN(yr.cum_prin_bal)
                                   when 1 then
                                    yr.cum_prin_bal
                                   else
                                    0
                                 end principal_dr,
                                 
                                 case SIGN(yr.cum_int_bal)
                                   when -1 then
                                    yr.cum_int_bal
                                   else
                                    0
                                 end Normal_cr,
                                 
                                 case SIGN(yr.cum_int_bal)
                                   when 1 then
                                    yr.cum_int_bal
                                   else
                                    0
                                 end Normal_dr,
                                 
                                 case SIGN(yr.cum_LUMP_inst)
                                   when -1 then
                                    yr.cum_LUMP_inst
                                   else
                                    0
                                 end lump_cr,
                                 
                                 case SIGN(yr.cum_LUMP_inst)
                                   when 1 then
                                    yr.cum_LUMP_inst
                                   else
                                    0
                                 end lump_dr,
                                 case SIGN(yr.Cum_Pen_Int_amt)
                                   when -1 then
                                    yr.Cum_Pen_Int_amt
                                   else
                                    0
                                 end IDIP_cr,
                                 
                                 case SIGN(yr.Cum_Pen_Int_amt)
                                   when 1 then
                                    yr.Cum_Pen_Int_amt
                                   else
                                    0
                                 end IDIP_dr
                          
                            from yr_end_bal@ocrdb yr, loan_mas@ocrdb
                           WHERE loan_mas.loc_code = p_branch_code
                             and loan_mas.loc_code = yr.loc_code
                             and loan_mas.loan_code = p_loan_code
                             and loan_mas.loan_code = yr.loan_code
                             and loan_mas.loan_active = 'Y'
                             and yr.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
                                 SUBSTR(p_fin_year, 1, 4))) loop
      
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PRINCIPAL';
        w_LoanLedger.Principal_dr  := IDX.PRINCIPAL_DR;
        w_LoanLedger.Principal_cr  := IDX.PRINCIPAL_CR;
        w_LoanLedger.Principal_Bal := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := 0;
        w_LoanLedger.Total_bal     := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NORMAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.normal_dr;
        w_LoanLedger.Interest_cr   := -1 * idx.normal_cr;
        w_LoanLedger.Interest_Bal  := idx.normal_dr + idx.normal_cr;
        w_LoanLedger.Total_bal     := idx.normal_dr + idx.normal_cr;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'LUMP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.lump_dr;
        w_LoanLedger.Interest_cr   := -1 * idx.lump_cr;
        w_LoanLedger.Interest_Bal  := idx.lump_dr + idx.lump_cr;
        w_LoanLedger.Total_bal     := idx.lump_dr + idx.lump_cr;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'IDIP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.idip_dr;
        w_LoanLedger.Interest_cr   := -1 * idx.idip_cr;
        w_LoanLedger.Interest_Bal  := idx.idip_dr + idx.idip_cr;
        w_LoanLedger.Total_bal     := idx.idip_dr + idx.idip_cr;
        pipe row(w_LoanLedger);
      end loop;
      ------------------------------Disburse---------------------------------------
    
      if p_report_type = 'F' then
      
        w_LoanLedger.particuars      := 'DISBURSE';
        w_LoanLedger.particular_code := 2;
        SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
          into w_LoanLedger.Principal_dr,
               w_LoanLedger.Principal_Bal,
               w_LoanLedger.Total_bal
          FROM transaction@ocrdb r, loan_mas@ocrdb
         WHERE loan_mas.loc_code = p_branch_code
           and loan_mas.loc_code = r.loc_code
           and loan_mas.loan_code = p_loan_code
           and loan_mas.loan_code = r.loan_code
           and loan_mas.loan_active = 'Y'
           and r.fin_year = p_fin_year
           and r.trans_type = 'D';
      
        V_TRANSL                  := V_TRANSL + 1;
        w_LoanLedger.Serial       := V_TRANSL;
        w_LoanLedger.code         := 'DISBURSE';
        w_LoanLedger.Principal_cr := 0;
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        pipe row(w_LoanLedger);
      
        w_LoanLedger.particuars      := 'VOUCHER';
        w_LoanLedger.particular_code := 3;
        for id1 in (SELECT r.trans_type,
                           pur_code,
                           decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                           sum(nvl(r.prin_cr, 0)) as prin_cr,
                           (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                           sum(nvl(r.int_dr, 0)) as int_dr,
                           sum(nvl(r.int_cr, 0)) as int_cr,
                           (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal
                    
                      FROM transaction@ocrdb r, loan_mas@ocrdb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'V'
                     group by r.trans_type, r.pur_code
                     order by trans_type desc) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := id1.prin_dr;
          w_LoanLedger.Principal_cr  := id1.prin_cr;
          w_LoanLedger.Principal_Bal := id1.prin_bal;
          w_LoanLedger.Interest_dr   := id1.int_dr;
          w_LoanLedger.Interest_cr   := id1.int_cr;
          w_LoanLedger.Interest_Bal  := id1.int_bal;
          w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
          pipe row(w_LoanLedger);
        
        end loop;
      
        w_LoanLedger.particuars      := 'MEMO';
        w_LoanLedger.particular_code := 4;
        for idx in (SELECT sum(nvl(r.real_amt, 0)) as memo_pricipal,
                           sum(nvl(r.int_real, 0)) as memo_NI,
                           sum(nvl(r.lump_real, 0)) as memo_LI,
                           sum(nvl(r.pen_real, 0)) as memo_PI
                    --   sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                    -- sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                      FROM transaction@ocrdb r, loan_mas@ocrdb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'M') loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PRINCIPAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := (idx.memo_pricipal - idx.memo_NI);
          w_LoanLedger.Principal_Bal := -1 *
                                        (idx.memo_pricipal - idx.memo_NI);
        
          w_LoanLedger.Interest_dr  := 0;
          w_LoanLedger.Interest_cr  := 0;
          w_LoanLedger.Interest_Bal := 0;
          w_LoanLedger.Total_bal    := -1 *
                                       (idx.memo_pricipal - idx.memo_NI);
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_NI;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_NI;
          w_LoanLedger.Total_bal     := -1 * idx.memo_NI;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'LI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_li;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
          w_LoanLedger.Total_bal     := -1 * idx.memo_li;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_PI;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_PI;
          w_LoanLedger.Total_bal     := -1 * idx.memo_PI;
          pipe row(w_LoanLedger);
        
        /*
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        V_TRANSL                   := V_TRANSL + 1;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Serial        := V_TRANSL;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.code          := 'GS';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_dr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_cr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_Bal := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_dr   := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        pipe row(w_LoanLedger);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      */
        end loop;
        w_LoanLedger.particuars      := 'INTEREST CHARGED';
        w_LoanLedger.particular_code := 5;
        for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                           sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                           sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                      from yr_end_bal@ocrdb, loan_mas@ocrdb
                     where yr_end_bal.loc_code = p_branch_code
                       and yr_end_bal.loc_code = loan_mas.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and yr_end_bal.loan_code = loan_mas.loan_code
                       and yr_end_bal.fin_year = p_fin_year) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NORMAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_normal;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
          w_LoanLedger.Total_bal     := idx.int_charg_normal;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'IDCP';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
          w_LoanLedger.Total_bal     := idx.int_charg_idcp;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_pi;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
          w_LoanLedger.Total_bal     := idx.int_charg_pi;
          pipe row(w_LoanLedger);
        
        end loop;
      else
      
        w_LoanLedger.particuars      := 'DISBURSE';
        w_LoanLedger.particular_code := 2;
        SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
          into w_LoanLedger.Principal_dr,
               w_LoanLedger.Principal_Bal,
               w_LoanLedger.Total_bal
          FROM rpt_to_date@ocrdb r, loan_mas@ocrdb
         WHERE loan_mas.loc_code = p_branch_code
           and loan_mas.loc_code = r.loc_code
           and loan_mas.loan_code = p_loan_code
           and loan_mas.loan_code = r.loan_code
           and loan_mas.loan_active = 'Y'
           and r.fin_year = p_fin_year
           and r.trans_type = 'D';
      
        V_TRANSL                  := V_TRANSL + 1;
        w_LoanLedger.Serial       := V_TRANSL;
        w_LoanLedger.code         := 'DISBURSE';
        w_LoanLedger.Principal_cr := 0;
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        pipe row(w_LoanLedger);
      
        w_LoanLedger.particuars      := 'VOUCHER';
        w_LoanLedger.particular_code := 3;
        for id1 in (SELECT r.trans_type,
                           pur_code,
                           decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                           sum(nvl(r.prin_cr, 0)) as prin_cr,
                           (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                           sum(nvl(r.int_dr, 0)) as int_dr,
                           sum(nvl(r.int_cr, 0)) as int_cr,
                           (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal
                    
                      FROM rpt_to_date@ocrdb r, loan_mas@ocrdb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'V'
                     group by r.trans_type, r.pur_code
                     order by trans_type desc) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := id1.prin_dr;
          w_LoanLedger.Principal_cr  := id1.prin_cr;
          w_LoanLedger.Principal_Bal := id1.prin_bal;
          w_LoanLedger.Interest_dr   := id1.int_dr;
          w_LoanLedger.Interest_cr   := id1.int_cr;
          w_LoanLedger.Interest_Bal  := id1.int_bal;
          w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
          pipe row(w_LoanLedger);
        
        end loop;
      
        w_LoanLedger.particuars      := 'MEMO';
        w_LoanLedger.particular_code := 4;
        for idx in (SELECT
                    
                     sum(nvl(r.real_amt, 0)) as memo_pricipal,
                     sum(nvl(r.int_real, 0)) as memo_NI,
                     sum(nvl(r.lump_real, 0)) as memo_LI,
                     sum(nvl(r.pen_real, 0)) as memo_PI
                    --  sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                    -- sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                      FROM rpt_to_date@ocrdb r, loan_mas@ocrdb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'M') loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PRINCIPAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := (idx.memo_pricipal - idx.memo_NI);
          w_LoanLedger.Principal_Bal := -1 *
                                        (idx.memo_pricipal - idx.memo_NI);
        
          w_LoanLedger.Interest_dr  := 0;
          w_LoanLedger.Interest_cr  := 0;
          w_LoanLedger.Interest_Bal := 0;
          w_LoanLedger.Total_bal    := -1 *
                                       (idx.memo_pricipal - idx.memo_NI);
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_NI;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_NI;
          w_LoanLedger.Total_bal     := -1 * idx.memo_NI;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'LI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_li;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
          w_LoanLedger.Total_bal     := -1 * idx.memo_li;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_pi;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_pi;
          w_LoanLedger.Total_bal     := -1 * idx.memo_pi;
          pipe row(w_LoanLedger);
        
        /*   V_TRANSL                   := V_TRANSL + 1;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Serial        := V_TRANSL;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.code          := 'GS';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_dr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_cr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_Bal := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_dr   := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        pipe row(w_LoanLedger);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      */
        end loop;
        w_LoanLedger.particuars      := 'INTEREST CHARGED';
        w_LoanLedger.particular_code := 5;
        for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                           sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                           sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                      from tmp_rpt_bal@ocrdb yr_end_bal, loan_mas@ocrdb
                     where yr_end_bal.loc_code = p_branch_code
                       and yr_end_bal.loc_code = loan_mas.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and yr_end_bal.loan_code = loan_mas.loan_code
                       and yr_end_bal.fin_year = p_fin_year) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NORMAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_normal;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
          w_LoanLedger.Total_bal     := idx.int_charg_normal;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'IDCP';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
          w_LoanLedger.Total_bal     := idx.int_charg_idcp;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_pi;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
          w_LoanLedger.Total_bal     := idx.int_charg_pi;
          pipe row(w_LoanLedger);
        end loop;
      end if;
    elsif p_product_mature = 'OLD' then
      w_LoanLedger.particuars      := 'B.F.';
      w_LoanLedger.particular_code := 1;
      for idx in (SELECT sum(PRINCIPAL_CR) PRINCIPAL_CR,
                         sum(PRINCIPAL_DR) PRINCIPAL_DR,
                         sum(NORMAL_CR) NORMAL_CR,
                         sum(NORMAL_DR) NORMAL_DR,
                         sum(LUMP_CR) LUMP_CR,
                         sum(LUMP_DR) LUMP_DR,
                         sum(IDIP_CR) IDIP_CR,
                         sum(IDIP_DR) IDIP_DR
                    FROM (select case SIGN(yr.cum_prin_bal)
                                   when -1 then
                                    yr.cum_prin_bal
                                   else
                                    0
                                 end principal_cr,
                                 case SIGN(yr.cum_prin_bal)
                                   when 1 then
                                    yr.cum_prin_bal
                                   else
                                    0
                                 end principal_dr,
                                 
                                 case SIGN(yr.cum_int_bal)
                                   when -1 then
                                    yr.cum_int_bal
                                   else
                                    0
                                 end Normal_cr,
                                 
                                 case SIGN(yr.cum_int_bal)
                                   when 1 then
                                    yr.cum_int_bal
                                   else
                                    0
                                 end Normal_dr,
                                 
                                 case SIGN(yr.cum_LUMP_inst)
                                   when -1 then
                                    yr.cum_LUMP_inst
                                   else
                                    0
                                 end lump_cr,
                                 
                                 case SIGN(yr.cum_LUMP_inst)
                                   when 1 then
                                    yr.cum_LUMP_inst
                                   else
                                    0
                                 end lump_dr,
                                 case SIGN(yr.Cum_Pen_Int_amt)
                                   when -1 then
                                    yr.Cum_Pen_Int_amt
                                   else
                                    0
                                 end IDIP_cr,
                                 
                                 case SIGN(yr.Cum_Pen_Int_amt)
                                   when 1 then
                                    yr.Cum_Pen_Int_amt
                                   else
                                    0
                                 end IDIP_dr
                          
                            from yr_end_bal@olddb yr, loan_mas@olddb
                           WHERE loan_mas.loc_code = p_branch_code
                             and loan_mas.loc_code = yr.loc_code
                             and loan_mas.loan_code = p_loan_code
                             and loan_mas.loan_code = yr.loan_code
                             and loan_mas.loan_active = 'Y'
                             and yr.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
                                 SUBSTR(p_fin_year, 1, 4))) loop
      
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PRINCIPAL';
        w_LoanLedger.Principal_dr  := IDX.PRINCIPAL_DR;
        w_LoanLedger.Principal_cr  := IDX.PRINCIPAL_CR;
        w_LoanLedger.Principal_Bal := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := 0;
        w_LoanLedger.Total_bal     := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NORMAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.normal_dr;
        w_LoanLedger.Interest_cr   := -1 * idx.normal_cr;
        w_LoanLedger.Interest_Bal  := idx.normal_dr + idx.normal_cr;
        w_LoanLedger.Total_bal     := idx.normal_dr + idx.normal_cr;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'LUMP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.lump_dr;
        w_LoanLedger.Interest_cr   := -1 * idx.lump_cr;
        w_LoanLedger.Interest_Bal  := idx.lump_dr + idx.lump_cr;
        w_LoanLedger.Total_bal     := idx.lump_dr + idx.lump_cr;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'IDIP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.idip_dr;
        w_LoanLedger.Interest_cr   := -1 * idx.idip_cr;
        w_LoanLedger.Interest_Bal  := idx.idip_dr + idx.idip_cr;
        w_LoanLedger.Total_bal     := idx.idip_dr + idx.idip_cr;
        pipe row(w_LoanLedger);
      end loop;
      ------------------------------Disburse---------------------------------------
    
      if p_report_type = 'F' then
      
        w_LoanLedger.particuars      := 'DISBURSE';
        w_LoanLedger.particular_code := 2;
        SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
          into w_LoanLedger.Principal_dr,
               w_LoanLedger.Principal_Bal,
               w_LoanLedger.Total_bal
          FROM transaction@olddb r, loan_mas@olddb
         WHERE loan_mas.loc_code = p_branch_code
           and loan_mas.loc_code = r.loc_code
           and loan_mas.loan_code = p_loan_code
           and loan_mas.loan_code = r.loan_code
           and loan_mas.loan_active = 'Y'
           and r.fin_year = p_fin_year
           and r.trans_type = 'D';
      
        V_TRANSL                  := V_TRANSL + 1;
        w_LoanLedger.Serial       := V_TRANSL;
        w_LoanLedger.code         := 'DISBURSE';
        w_LoanLedger.Principal_cr := 0;
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        pipe row(w_LoanLedger);
      
        w_LoanLedger.particuars      := 'VOUCHER';
        w_LoanLedger.particular_code := 3;
        for id1 in (SELECT r.trans_type,
                           pur_code,
                           decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                           sum(nvl(r.prin_cr, 0)) as prin_cr,
                           (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                           sum(nvl(r.int_dr, 0)) as int_dr,
                           sum(nvl(r.int_cr, 0)) as int_cr,
                           (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal
                    
                      FROM transaction@olddb r, loan_mas@olddb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'V'
                     group by r.trans_type, r.pur_code
                     order by trans_type desc) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := id1.prin_dr;
          w_LoanLedger.Principal_cr  := id1.prin_cr;
          w_LoanLedger.Principal_Bal := id1.prin_bal;
          w_LoanLedger.Interest_dr   := id1.int_dr;
          w_LoanLedger.Interest_cr   := id1.int_cr;
          w_LoanLedger.Interest_Bal  := id1.int_bal;
          w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
          pipe row(w_LoanLedger);
        
        end loop;
      
        w_LoanLedger.particuars      := 'MEMO';
        w_LoanLedger.particular_code := 4;
        for idx in (SELECT sum(nvl(r.real_amt, 0)) as memo_pricipal,
                           sum(nvl(r.int_real, 0)) as memo_NI,
                           sum(nvl(r.lump_real, 0)) as memo_LI,
                           sum(nvl(r.pen_real, 0)) as memo_PI
                    --   sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                    -- sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                      FROM transaction@olddb r, loan_mas@olddb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'M') loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PRINCIPAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := (idx.memo_pricipal - idx.memo_NI);
          w_LoanLedger.Principal_Bal := -1 *
                                        (idx.memo_pricipal - idx.memo_NI);
        
          w_LoanLedger.Interest_dr  := 0;
          w_LoanLedger.Interest_cr  := 0;
          w_LoanLedger.Interest_Bal := 0;
          w_LoanLedger.Total_bal    := -1 *
                                       (idx.memo_pricipal - idx.memo_NI);
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_NI;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_NI;
          w_LoanLedger.Total_bal     := -1 * idx.memo_NI;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'LI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_li;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
          w_LoanLedger.Total_bal     := -1 * idx.memo_li;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_PI;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_PI;
          w_LoanLedger.Total_bal     := -1 * idx.memo_PI;
          pipe row(w_LoanLedger);
        
        /*
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        V_TRANSL                   := V_TRANSL + 1;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Serial        := V_TRANSL;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.code          := 'GS';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_dr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_cr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_Bal := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_dr   := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        pipe row(w_LoanLedger);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      */
        end loop;
        w_LoanLedger.particuars      := 'INTEREST CHARGED';
        w_LoanLedger.particular_code := 5;
        for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                           sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                           sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                      from yr_end_bal@olddb, loan_mas@olddb
                     where yr_end_bal.loc_code = p_branch_code
                       and yr_end_bal.loc_code = loan_mas.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and yr_end_bal.loan_code = loan_mas.loan_code
                       and yr_end_bal.fin_year = p_fin_year) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NORMAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_normal;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
          w_LoanLedger.Total_bal     := idx.int_charg_normal;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'IDCP';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
          w_LoanLedger.Total_bal     := idx.int_charg_idcp;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_pi;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
          w_LoanLedger.Total_bal     := idx.int_charg_pi;
          pipe row(w_LoanLedger);
        
        end loop;
      else
      
        w_LoanLedger.particuars      := 'DISBURSE';
        w_LoanLedger.particular_code := 2;
        SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
          into w_LoanLedger.Principal_dr,
               w_LoanLedger.Principal_Bal,
               w_LoanLedger.Total_bal
          FROM rpt_to_date@olddb r, loan_mas@olddb
         WHERE loan_mas.loc_code = p_branch_code
           and loan_mas.loc_code = r.loc_code
           and loan_mas.loan_code = p_loan_code
           and loan_mas.loan_code = r.loan_code
           and loan_mas.loan_active = 'Y'
           and r.fin_year = p_fin_year
           and r.trans_type = 'D';
      
        V_TRANSL                  := V_TRANSL + 1;
        w_LoanLedger.Serial       := V_TRANSL;
        w_LoanLedger.code         := 'DISBURSE';
        w_LoanLedger.Principal_cr := 0;
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        pipe row(w_LoanLedger);
      
        w_LoanLedger.particuars      := 'VOUCHER';
        w_LoanLedger.particular_code := 3;
        for id1 in (SELECT r.trans_type,
                           pur_code,
                           decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                           sum(nvl(r.prin_cr, 0)) as prin_cr,
                           (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                           sum(nvl(r.int_dr, 0)) as int_dr,
                           sum(nvl(r.int_cr, 0)) as int_cr,
                           (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal
                    
                      FROM rpt_to_date@olddb r, loan_mas@olddb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'V'
                     group by r.trans_type, r.pur_code
                     order by trans_type desc) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := id1.prin_dr;
          w_LoanLedger.Principal_cr  := id1.prin_cr;
          w_LoanLedger.Principal_Bal := id1.prin_bal;
          w_LoanLedger.Interest_dr   := id1.int_dr;
          w_LoanLedger.Interest_cr   := id1.int_cr;
          w_LoanLedger.Interest_Bal  := id1.int_bal;
          w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
          pipe row(w_LoanLedger);
        
        end loop;
      
        w_LoanLedger.particuars      := 'MEMO';
        w_LoanLedger.particular_code := 4;
        for idx in (SELECT
                    
                     sum(nvl(r.real_amt, 0)) as memo_pricipal,
                     sum(nvl(r.int_real, 0)) as memo_NI,
                     sum(nvl(r.lump_real, 0)) as memo_LI,
                     sum(nvl(r.pen_real, 0)) as memo_PI
                    --  sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                    -- sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                      FROM rpt_to_date@olddb r, loan_mas@olddb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'M') loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PRINCIPAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := (idx.memo_pricipal - idx.memo_NI);
          w_LoanLedger.Principal_Bal := -1 *
                                        (idx.memo_pricipal - idx.memo_NI);
        
          w_LoanLedger.Interest_dr  := 0;
          w_LoanLedger.Interest_cr  := 0;
          w_LoanLedger.Interest_Bal := 0;
          w_LoanLedger.Total_bal    := -1 *
                                       (idx.memo_pricipal - idx.memo_NI);
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_NI;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_NI;
          w_LoanLedger.Total_bal     := -1 * idx.memo_NI;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'LI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_li;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
          w_LoanLedger.Total_bal     := -1 * idx.memo_li;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_pi;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_pi;
          w_LoanLedger.Total_bal     := -1 * idx.memo_pi;
          pipe row(w_LoanLedger);
        
        /*   V_TRANSL                   := V_TRANSL + 1;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Serial        := V_TRANSL;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.code          := 'GS';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_dr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_cr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_Bal := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_dr   := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        pipe row(w_LoanLedger);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      */
        end loop;
        w_LoanLedger.particuars      := 'INTEREST CHARGED';
        w_LoanLedger.particular_code := 5;
        for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                           sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                           sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                      from tmp_rpt_bal@olddb yr_end_bal, loan_mas@olddb
                     where yr_end_bal.loc_code = p_branch_code
                       and yr_end_bal.loc_code = loan_mas.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and yr_end_bal.loan_code = loan_mas.loan_code
                       and yr_end_bal.fin_year = p_fin_year) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NORMAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_normal;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
          w_LoanLedger.Total_bal     := idx.int_charg_normal;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'IDCP';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
          w_LoanLedger.Total_bal     := idx.int_charg_idcp;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_pi;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
          w_LoanLedger.Total_bal     := idx.int_charg_pi;
          pipe row(w_LoanLedger);
        end loop;
      end if;
    elsif p_product_mature = 'GOV' then
      w_LoanLedger.particuars      := 'B.F.';
      w_LoanLedger.particular_code := 1;
      for idx in (SELECT sum(PRINCIPAL_CR) PRINCIPAL_CR,
                         sum(PRINCIPAL_DR) PRINCIPAL_DR,
                         sum(NORMAL_CR) NORMAL_CR,
                         sum(NORMAL_DR) NORMAL_DR,
                         sum(LUMP_CR) LUMP_CR,
                         sum(LUMP_DR) LUMP_DR,
                         sum(IDIP_CR) IDIP_CR,
                         sum(IDIP_DR) IDIP_DR
                    FROM (select case SIGN(yr.cum_prin_bal)
                                   when -1 then
                                    yr.cum_prin_bal
                                   else
                                    0
                                 end principal_cr,
                                 case SIGN(yr.cum_prin_bal)
                                   when 1 then
                                    yr.cum_prin_bal
                                   else
                                    0
                                 end principal_dr,
                                 
                                 case SIGN(yr.cum_int_bal)
                                   when -1 then
                                    yr.cum_int_bal
                                   else
                                    0
                                 end Normal_cr,
                                 
                                 case SIGN(yr.cum_int_bal)
                                   when 1 then
                                    yr.cum_int_bal
                                   else
                                    0
                                 end Normal_dr,
                                 
                                 case SIGN(yr.cum_LUMP_inst)
                                   when -1 then
                                    yr.cum_LUMP_inst
                                   else
                                    0
                                 end lump_cr,
                                 
                                 case SIGN(yr.cum_LUMP_inst)
                                   when 1 then
                                    yr.cum_LUMP_inst
                                   else
                                    0
                                 end lump_dr,
                                 case SIGN(yr.Cum_Pen_Int_amt)
                                   when -1 then
                                    yr.Cum_Pen_Int_amt
                                   else
                                    0
                                 end IDIP_cr,
                                 
                                 case SIGN(yr.Cum_Pen_Int_amt)
                                   when 1 then
                                    yr.Cum_Pen_Int_amt
                                   else
                                    0
                                 end IDIP_dr
                          
                            from yr_end_bal@govdb yr, loan_mas@govdb
                           WHERE loan_mas.loc_code = p_branch_code
                             and loan_mas.loc_code = yr.loc_code
                             and loan_mas.loan_code = p_loan_code
                             and loan_mas.loan_code = yr.loan_code
                             and loan_mas.loan_active = 'Y'
                             and yr.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
                                 SUBSTR(p_fin_year, 1, 4))) loop
      
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PRINCIPAL';
        w_LoanLedger.Principal_dr  := IDX.PRINCIPAL_DR;
        w_LoanLedger.Principal_cr  := IDX.PRINCIPAL_CR;
        w_LoanLedger.Principal_Bal := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := 0;
        w_LoanLedger.Total_bal     := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NORMAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.normal_dr;
        w_LoanLedger.Interest_cr   := -1 * idx.normal_cr;
        w_LoanLedger.Interest_Bal  := idx.normal_dr + idx.normal_cr;
        w_LoanLedger.Total_bal     := idx.normal_dr + idx.normal_cr;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'LUMP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.lump_dr;
        w_LoanLedger.Interest_cr   := -1 * idx.lump_cr;
        w_LoanLedger.Interest_Bal  := idx.lump_dr + idx.lump_cr;
        w_LoanLedger.Total_bal     := idx.lump_dr + idx.lump_cr;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'IDIP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.idip_dr;
        w_LoanLedger.Interest_cr   := -1 * idx.idip_cr;
        w_LoanLedger.Interest_Bal  := idx.idip_dr + idx.idip_cr;
        w_LoanLedger.Total_bal     := idx.idip_dr + idx.idip_cr;
        pipe row(w_LoanLedger);
      end loop;
      ------------------------------Disburse---------------------------------------
    
      if p_report_type = 'F' then
      
        w_LoanLedger.particuars      := 'DISBURSE';
        w_LoanLedger.particular_code := 2;
        SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
          into w_LoanLedger.Principal_dr,
               w_LoanLedger.Principal_Bal,
               w_LoanLedger.Total_bal
          FROM transaction@govdb r, loan_mas@govdb
         WHERE loan_mas.loc_code = p_branch_code
           and loan_mas.loc_code = r.loc_code
           and loan_mas.loan_code = p_loan_code
           and loan_mas.loan_code = r.loan_code
           and loan_mas.loan_active = 'Y'
           and r.fin_year = p_fin_year
           and r.trans_type = 'D';
      
        V_TRANSL                  := V_TRANSL + 1;
        w_LoanLedger.Serial       := V_TRANSL;
        w_LoanLedger.code         := 'DISBURSE';
        w_LoanLedger.Principal_cr := 0;
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        pipe row(w_LoanLedger);
      
        w_LoanLedger.particuars      := 'VOUCHER';
        w_LoanLedger.particular_code := 3;
        for id1 in (SELECT r.trans_type,
                           pur_code,
                           decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                           sum(nvl(r.prin_cr, 0)) as prin_cr,
                           (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                           sum(nvl(r.int_dr, 0)) as int_dr,
                           sum(nvl(r.int_cr, 0)) as int_cr,
                           (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal
                    
                      FROM transaction@govdb r, loan_mas@govdb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'V'
                     group by r.trans_type, r.pur_code
                     order by trans_type desc) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := id1.prin_dr;
          w_LoanLedger.Principal_cr  := id1.prin_cr;
          w_LoanLedger.Principal_Bal := id1.prin_bal;
          w_LoanLedger.Interest_dr   := id1.int_dr;
          w_LoanLedger.Interest_cr   := id1.int_cr;
          w_LoanLedger.Interest_Bal  := id1.int_bal;
          w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
          pipe row(w_LoanLedger);
        
        end loop;
      
        w_LoanLedger.particuars      := 'MEMO';
        w_LoanLedger.particular_code := 4;
        for idx in (SELECT sum(nvl(r.real_amt, 0)) as memo_pricipal,
                           sum(nvl(r.int_real, 0)) as memo_NI,
                           sum(nvl(r.lump_real, 0)) as memo_LI,
                           sum(nvl(r.pen_real, 0)) as memo_PI
                    --   sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                    -- sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                      FROM transaction@govdb r, loan_mas@govdb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'M') loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PRINCIPAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := (idx.memo_pricipal - idx.memo_NI);
          w_LoanLedger.Principal_Bal := -1 *
                                        (idx.memo_pricipal - idx.memo_NI);
        
          w_LoanLedger.Interest_dr  := 0;
          w_LoanLedger.Interest_cr  := 0;
          w_LoanLedger.Interest_Bal := 0;
          w_LoanLedger.Total_bal    := -1 *
                                       (idx.memo_pricipal - idx.memo_NI);
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_NI;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_NI;
          w_LoanLedger.Total_bal     := -1 * idx.memo_NI;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'LI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_li;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
          w_LoanLedger.Total_bal     := -1 * idx.memo_li;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_PI;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_PI;
          w_LoanLedger.Total_bal     := -1 * idx.memo_PI;
          pipe row(w_LoanLedger);
        
        /*
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        V_TRANSL                   := V_TRANSL + 1;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Serial        := V_TRANSL;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.code          := 'GS';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_dr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_cr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_Bal := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_dr   := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        pipe row(w_LoanLedger);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      */
        end loop;
        w_LoanLedger.particuars      := 'INTEREST CHARGED';
        w_LoanLedger.particular_code := 5;
        for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                           sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                           sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                      from yr_end_bal@govdb, loan_mas@govdb
                     where yr_end_bal.loc_code = p_branch_code
                       and yr_end_bal.loc_code = loan_mas.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and yr_end_bal.loan_code = loan_mas.loan_code
                       and yr_end_bal.fin_year = p_fin_year) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NORMAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_normal;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
          w_LoanLedger.Total_bal     := idx.int_charg_normal;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'IDCP';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
          w_LoanLedger.Total_bal     := idx.int_charg_idcp;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_pi;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
          w_LoanLedger.Total_bal     := idx.int_charg_pi;
          pipe row(w_LoanLedger);
        
        end loop;
      else
      
        w_LoanLedger.particuars      := 'DISBURSE';
        w_LoanLedger.particular_code := 2;
        SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
          into w_LoanLedger.Principal_dr,
               w_LoanLedger.Principal_Bal,
               w_LoanLedger.Total_bal
          FROM rpt_to_date@govdb r, loan_mas@govdb
         WHERE loan_mas.loc_code = p_branch_code
           and loan_mas.loc_code = r.loc_code
           and loan_mas.loan_code = p_loan_code
           and loan_mas.loan_code = r.loan_code
           and loan_mas.loan_active = 'Y'
           and r.fin_year = p_fin_year
           and r.trans_type = 'D';
      
        V_TRANSL                  := V_TRANSL + 1;
        w_LoanLedger.Serial       := V_TRANSL;
        w_LoanLedger.code         := 'DISBURSE';
        w_LoanLedger.Principal_cr := 0;
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        pipe row(w_LoanLedger);
      
        w_LoanLedger.particuars      := 'VOUCHER';
        w_LoanLedger.particular_code := 3;
        for id1 in (SELECT r.trans_type,
                           pur_code,
                           decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                           sum(nvl(r.prin_cr, 0)) as prin_cr,
                           (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                           sum(nvl(r.int_dr, 0)) as int_dr,
                           sum(nvl(r.int_cr, 0)) as int_cr,
                           (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal
                    
                      FROM rpt_to_date@govdb r, loan_mas@govdb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'V'
                     group by r.trans_type, r.pur_code
                     order by trans_type desc) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := id1.prin_dr;
          w_LoanLedger.Principal_cr  := id1.prin_cr;
          w_LoanLedger.Principal_Bal := id1.prin_bal;
          w_LoanLedger.Interest_dr   := id1.int_dr;
          w_LoanLedger.Interest_cr   := id1.int_cr;
          w_LoanLedger.Interest_Bal  := id1.int_bal;
          w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
          pipe row(w_LoanLedger);
        
        end loop;
      
        w_LoanLedger.particuars      := 'MEMO';
        w_LoanLedger.particular_code := 4;
        for idx in (SELECT
                    
                     sum(nvl(r.real_amt, 0)) as memo_pricipal,
                     sum(nvl(r.int_real, 0)) as memo_NI,
                     sum(nvl(r.lump_real, 0)) as memo_LI,
                     sum(nvl(r.pen_real, 0)) as memo_PI
                    --  sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                    -- sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                      FROM rpt_to_date@govdb r, loan_mas@govdb
                     WHERE loan_mas.loc_code = p_branch_code
                       and loan_mas.loc_code = r.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and loan_mas.loan_code = r.loan_code
                       and loan_mas.loan_active = 'Y'
                       and r.fin_year = p_fin_year
                       and r.trans_type = 'M') loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PRINCIPAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := (idx.memo_pricipal - idx.memo_NI);
          w_LoanLedger.Principal_Bal := -1 *
                                        (idx.memo_pricipal - idx.memo_NI);
        
          w_LoanLedger.Interest_dr  := 0;
          w_LoanLedger.Interest_cr  := 0;
          w_LoanLedger.Interest_Bal := 0;
          w_LoanLedger.Total_bal    := -1 *
                                       (idx.memo_pricipal - idx.memo_NI);
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_NI;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_NI;
          w_LoanLedger.Total_bal     := -1 * idx.memo_NI;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'LI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_li;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
          w_LoanLedger.Total_bal     := -1 * idx.memo_li;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := 0;
          w_LoanLedger.Interest_cr   := idx.memo_pi;
          w_LoanLedger.Interest_Bal  := -1 * idx.memo_pi;
          w_LoanLedger.Total_bal     := -1 * idx.memo_pi;
          pipe row(w_LoanLedger);
        
        /*   V_TRANSL                   := V_TRANSL + 1;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Serial        := V_TRANSL;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.code          := 'GS';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_dr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_cr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Principal_Bal := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_dr   := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        pipe row(w_LoanLedger);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      */
        end loop;
        w_LoanLedger.particuars      := 'INTEREST CHARGED';
        w_LoanLedger.particular_code := 5;
        for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                           sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                           sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                      from tmp_rpt_bal@govdb yr_end_bal, loan_mas@govdb
                     where yr_end_bal.loc_code = p_branch_code
                       and yr_end_bal.loc_code = loan_mas.loc_code
                       and loan_mas.loan_code = p_loan_code
                       and yr_end_bal.loan_code = loan_mas.loan_code
                       and yr_end_bal.fin_year = p_fin_year) loop
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'NORMAL';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_normal;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
          w_LoanLedger.Total_bal     := idx.int_charg_normal;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'IDCP';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
          w_LoanLedger.Total_bal     := idx.int_charg_idcp;
          pipe row(w_LoanLedger);
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := 'PI';
          w_LoanLedger.Principal_dr  := 0;
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := 0;
          w_LoanLedger.Interest_dr   := idx.int_charg_pi;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
          w_LoanLedger.Total_bal     := idx.int_charg_pi;
          pipe row(w_LoanLedger);
        end loop;
      end if;
    
    end if;
  
  end fn_get_Shot_loan_stmt;

  function fn_get_loan_ledger_emi(p_branch_code in varchar2,
                                  p_product     in varchar2,
                                  p_loan_type   in varchar2,
                                  p_fin_year    in varchar2,
                                  p_report_type in varchar2)
    return V_LoanLedger
    pipelined is
    w_LoanLedger LoanLedger;
    V_TRANSL     NUMBER := 1;
  begin
    ----------------------BF Correction ---------------------------
    w_LoanLedger.particuars      := 'B.F.';
    w_LoanLedger.particular_code := 1;
    for idx in (SELECT sum(PRINCIPAL_CR) PRINCIPAL_CR,
                       sum(PRINCIPAL_DR) PRINCIPAL_DR,
                       sum(NORMAL_CR) NORMAL_CR,
                       sum(NORMAL_DR) NORMAL_DR,
                       sum(LUMP_CR) LUMP_CR,
                       sum(LUMP_DR) LUMP_DR,
                       sum(IDIP_CR) IDIP_CR,
                       sum(IDIP_DR) IDIP_DR
                  FROM (select case SIGN(yr.cum_prin_bal)
                                 when -1 then
                                  yr.cum_prin_bal
                                 else
                                  0
                               end principal_cr,
                               case SIGN(yr.cum_prin_bal)
                                 when 1 then
                                  yr.cum_prin_bal
                                 else
                                  0
                               end principal_dr,
                               
                               case SIGN(yr.cum_int_bal)
                                 when -1 then
                                  yr.cum_int_bal
                                 else
                                  0
                               end Normal_cr,
                               
                               case SIGN(yr.cum_int_bal)
                                 when 1 then
                                  yr.cum_int_bal
                                 else
                                  0
                               end Normal_dr,
                               
                               case SIGN(yr.cum_LUMP_inst)
                                 when -1 then
                                  yr.cum_LUMP_inst
                                 else
                                  0
                               end lump_cr,
                               
                               case SIGN(yr.cum_LUMP_inst)
                                 when 1 then
                                  yr.cum_LUMP_inst
                                 else
                                  0
                               end lump_dr,
                               case SIGN(yr.Cum_Pen_Int_amt)
                                 when -1 then
                                  yr.Cum_Pen_Int_amt
                                 else
                                  0
                               end IDIP_cr,
                               
                               case SIGN(yr.Cum_Pen_Int_amt)
                                 when 1 then
                                  yr.Cum_Pen_Int_amt
                                 else
                                  0
                               end IDIP_dr
                        
                          from yr_end_bal@emidb yr, loan_mas@emidb
                         WHERE loan_mas.loc_code = p_branch_code
                           and loan_mas.loc_code = yr.loc_code
                           and loan_mas.loan_type = p_loan_type
                           and substr(loan_mas.loan_code, 13, 1) = p_product
                           and loan_mas.loan_code = yr.loan_code
                              --    and loan_mas.loan_active = 'Y'
                           and yr.fin_year = SUBSTR(p_fin_year, 1, 4) - 1 || '-' ||
                               SUBSTR(p_fin_year, 1, 4))) loop
    
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'PRINCIPAL';
      w_LoanLedger.Principal_dr  := IDX.PRINCIPAL_DR;
      w_LoanLedger.Principal_cr  := IDX.PRINCIPAL_CR;
      w_LoanLedger.Principal_Bal := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
      w_LoanLedger.Interest_dr   := 0;
      w_LoanLedger.Interest_cr   := 0;
      w_LoanLedger.Interest_Bal  := 0;
      w_LoanLedger.Total_bal     := IDX.PRINCIPAL_DR + IDX.PRINCIPAL_CR;
      pipe row(w_LoanLedger);
    
      V_TRANSL                   := V_TRANSL + 1;
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'NORMAL';
      w_LoanLedger.Principal_dr  := 0;
      w_LoanLedger.Principal_cr  := 0;
      w_LoanLedger.Principal_Bal := 0;
      w_LoanLedger.Interest_dr   := idx.normal_dr;
      w_LoanLedger.Interest_cr   := -1 * idx.normal_cr;
      w_LoanLedger.Interest_Bal  := idx.normal_dr + idx.normal_cr;
      w_LoanLedger.Total_bal     := idx.normal_dr + idx.normal_cr;
      pipe row(w_LoanLedger);
    
      V_TRANSL                   := V_TRANSL + 1;
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'LUMP';
      w_LoanLedger.Principal_dr  := 0;
      w_LoanLedger.Principal_cr  := 0;
      w_LoanLedger.Principal_Bal := 0;
      w_LoanLedger.Interest_dr   := idx.lump_dr;
      w_LoanLedger.Interest_cr   := -1 * idx.lump_cr;
      w_LoanLedger.Interest_Bal  := idx.lump_dr + idx.lump_cr;
      w_LoanLedger.Total_bal     := idx.lump_dr + idx.lump_cr;
      pipe row(w_LoanLedger);
    
      V_TRANSL                   := V_TRANSL + 1;
      w_LoanLedger.Serial        := V_TRANSL;
      w_LoanLedger.code          := 'IDIP';
      w_LoanLedger.Principal_dr  := 0;
      w_LoanLedger.Principal_cr  := 0;
      w_LoanLedger.Principal_Bal := 0;
      w_LoanLedger.Interest_dr   := idx.idip_dr;
      w_LoanLedger.Interest_cr   := -1 * idx.idip_cr;
      w_LoanLedger.Interest_Bal  := idx.idip_dr + idx.idip_cr;
      w_LoanLedger.Total_bal     := idx.idip_dr + idx.idip_cr;
      pipe row(w_LoanLedger);
    end loop;
    ------------------------------Disburse---------------------------------------
  
    if p_report_type = 'F' then
    
      w_LoanLedger.particuars      := 'DISBURSE';
      w_LoanLedger.particular_code := 2;
      SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
        into w_LoanLedger.Principal_dr,
             w_LoanLedger.Principal_Bal,
             w_LoanLedger.Total_bal
        FROM transaction@emidb r, loan_mas@emidb
       WHERE loan_mas.loc_code = p_branch_code
         and loan_mas.loc_code = r.loc_code
         and substr(loan_mas.loan_code, 13, 1) = p_product
         and loan_mas.loan_type = p_loan_type
         and loan_mas.loan_code = r.loan_code
            --  and loan_mas.loan_active = 'Y'
         and r.fin_year = p_fin_year
         and r.trans_type = 'D';
    
      V_TRANSL                  := V_TRANSL + 1;
      w_LoanLedger.Serial       := V_TRANSL;
      w_LoanLedger.code         := 'DISBURSE';
      w_LoanLedger.Principal_cr := 0;
      w_LoanLedger.Interest_dr  := 0;
      w_LoanLedger.Interest_cr  := 0;
      w_LoanLedger.Interest_Bal := 0;
      pipe row(w_LoanLedger);
    
      w_LoanLedger.particuars      := 'VOUCHER';
      w_LoanLedger.particular_code := 3;
      for id1 in (SELECT r.trans_type,
                         pur_code,
                         decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                         sum(nvl(r.prin_cr, 0)) as prin_cr,
                         (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                         sum(nvl(r.int_dr, 0)) as int_dr,
                         sum(nvl(r.int_cr, 0)) as int_cr,
                         (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal,
                         sum(nvl(r.real_amt, 0)) as memo_pricipal,
                         sum(nvl(r.int_real, 0)) as memo_NI,
                         sum(nvl(r.lump_real, 0)) as memo_LI,
                         sum(nvl(r.pen_real, 0)) as memo_PI
                  
                    FROM transaction@emidb r, loan_mas@emidb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and loan_mas.loan_code = r.loan_code
                     and substr(loan_mas.loan_code, 13, 1) = p_product
                        -- and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'V'
                   group by r.trans_type, r.pur_code
                   order by trans_type desc) loop
      
        if id1.pur_code = 'MV' then
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := -1 *
                                        (id1.memo_pricipal - id1.memo_NI);
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := -1 *
                                        (id1.memo_pricipal - id1.memo_NI);
          w_LoanLedger.Interest_dr   := -1 * id1.memo_NI;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := -1 * id1.memo_NI;
          w_LoanLedger.Total_bal     := -1 * (id1.memo_pricipal);
          pipe row(w_LoanLedger);
        
        else
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := id1.prin_dr;
          w_LoanLedger.Principal_cr  := id1.prin_cr;
          w_LoanLedger.Principal_Bal := id1.prin_bal;
          w_LoanLedger.Interest_dr   := id1.int_dr;
          w_LoanLedger.Interest_cr   := id1.int_cr;
          w_LoanLedger.Interest_Bal  := id1.int_bal;
          w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
          pipe row(w_LoanLedger);
        
        end if;
      
      end loop;
    
      w_LoanLedger.particuars      := 'MEMO';
      w_LoanLedger.particular_code := 4;
      for idx in (SELECT sum(nvl(r.real_amt, 0)) as memo_pricipal,
                         sum(nvl(r.int_real, 0)) as memo_NI,
                         sum(nvl(r.lump_real, 0)) as memo_LI,
                         sum(nvl(r.pen_real, 0)) as memo_PI
                  --   sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                  -- sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                    FROM transaction@emidb r, loan_mas@emidb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and loan_mas.loan_code = r.loan_code
                     and substr(loan_mas.loan_code, 13, 1) = p_product
                        -- and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'M') loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PRINCIPAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := (idx.memo_pricipal - idx.memo_NI);
        w_LoanLedger.Principal_Bal := -1 *
                                      (idx.memo_pricipal - idx.memo_NI);
      
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        w_LoanLedger.Total_bal    := -1 * (idx.memo_pricipal - idx.memo_NI);
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_NI;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_NI;
        w_LoanLedger.Total_bal     := -1 * idx.memo_NI;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'LI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_li;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
        w_LoanLedger.Total_bal     := -1 * idx.memo_li;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_PI;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_PI;
        w_LoanLedger.Total_bal     := -1 * idx.memo_PI;
        pipe row(w_LoanLedger);
      
      /*
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  V_TRANSL                   := V_TRANSL + 1;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Serial        := V_TRANSL;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.code          := 'GS';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_dr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_cr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_Bal := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_dr   := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  pipe row(w_LoanLedger);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                */
      end loop;
      w_LoanLedger.particuars      := 'INTEREST CHARGED';
      w_LoanLedger.particular_code := 5;
      for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                         sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                         sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                    from yr_end_bal@emidb, loan_mas@emidb
                   where yr_end_bal.loc_code = p_branch_code
                     and yr_end_bal.loc_code = loan_mas.loc_code
                     and substr(yr_end_bal.loan_code, 13, 1) = p_product
                     and substr(yr_end_bal.loan_code, 1, 1) = p_loan_type
                     and yr_end_bal.loan_code = loan_mas.loan_code
                     and yr_end_bal.fin_year = p_fin_year) loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NORMAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_normal;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
        w_LoanLedger.Total_bal     := idx.int_charg_normal;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'IDCP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
        w_LoanLedger.Total_bal     := idx.int_charg_idcp;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_pi;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
        w_LoanLedger.Total_bal     := idx.int_charg_pi;
        pipe row(w_LoanLedger);
      
      end loop;
    else
    
      w_LoanLedger.particuars      := 'DISBURSE';
      w_LoanLedger.particular_code := 2;
      SELECT sum(r.prin_dr), sum(r.prin_dr), sum(r.prin_dr)
        into w_LoanLedger.Principal_dr,
             w_LoanLedger.Principal_Bal,
             w_LoanLedger.Total_bal
        FROM rpt_to_date@emidb r, loan_mas@emidb
       WHERE loan_mas.loc_code = p_branch_code
         and loan_mas.loc_code = r.loc_code
         and substr(loan_mas.loan_code, 13, 1) = p_product
         and loan_mas.loan_type = p_loan_type
         and loan_mas.loan_code = r.loan_code
            -- and loan_mas.loan_active = 'Y'
         and r.fin_year = p_fin_year
         and r.trans_type = 'D';
    
      V_TRANSL                  := V_TRANSL + 1;
      w_LoanLedger.Serial       := V_TRANSL;
      w_LoanLedger.code         := 'DISBURSE';
      w_LoanLedger.Principal_cr := 0;
      w_LoanLedger.Interest_dr  := 0;
      w_LoanLedger.Interest_cr  := 0;
      w_LoanLedger.Interest_Bal := 0;
      pipe row(w_LoanLedger);
    
      w_LoanLedger.particuars      := 'VOUCHER';
      w_LoanLedger.particular_code := 3;
      for id1 in (SELECT r.trans_type,
                         pur_code,
                         decode(trans_type, 'V', sum(nvl(r.prin_dr, 0)), 0) as prin_dr,
                         sum(nvl(r.prin_cr, 0)) as prin_cr,
                         (sum(nvl(r.prin_dr, 0)) - sum(nvl(r.prin_cr, 0))) as prin_bal,
                         sum(nvl(r.int_dr, 0)) as int_dr,
                         sum(nvl(r.int_cr, 0)) as int_cr,
                         (sum(nvl(r.int_dr, 0)) - sum(nvl(r.int_cr, 0))) as int_bal,
                         sum(nvl(r.real_amt, 0)) as memo_pricipal,
                         sum(nvl(r.int_real, 0)) as memo_NI,
                         sum(nvl(r.lump_real, 0)) as memo_LI,
                         sum(nvl(r.pen_real, 0)) as memo_PI
                    FROM rpt_to_date@emidb r, loan_mas@emidb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and substr(loan_mas.loan_code, 13, 1) = p_product
                     and loan_mas.loan_code = r.loan_code
                        -- and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'V'
                   group by r.trans_type, r.pur_code
                   order by trans_type desc) loop
      
        if id1.pur_code = 'MV' then
        
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := -1 *
                                        (id1.memo_pricipal - id1.memo_NI);
          w_LoanLedger.Principal_cr  := 0;
          w_LoanLedger.Principal_Bal := -1 *
                                        (id1.memo_pricipal - id1.memo_NI);
          w_LoanLedger.Interest_dr   := -1 * id1.memo_NI;
          w_LoanLedger.Interest_cr   := 0;
          w_LoanLedger.Interest_Bal  := -1 * id1.memo_NI;
          w_LoanLedger.Total_bal     := -1 * (id1.memo_pricipal);
          pipe row(w_LoanLedger);
        
        else
          V_TRANSL                   := V_TRANSL + 1;
          w_LoanLedger.Serial        := V_TRANSL;
          w_LoanLedger.code          := id1.pur_code;
          w_LoanLedger.Principal_dr  := id1.prin_dr;
          w_LoanLedger.Principal_cr  := id1.prin_cr;
          w_LoanLedger.Principal_Bal := id1.prin_bal;
          w_LoanLedger.Interest_dr   := id1.int_dr;
          w_LoanLedger.Interest_cr   := id1.int_cr;
          w_LoanLedger.Interest_Bal  := id1.int_bal;
          w_LoanLedger.Total_bal     := id1.prin_bal + id1.int_bal;
          pipe row(w_LoanLedger);
        
        end if;
      
      end loop;
    
      w_LoanLedger.particuars      := 'MEMO';
      w_LoanLedger.particular_code := 4;
      for idx in (SELECT
                  
                   sum(nvl(r.real_amt, 0)) as memo_pricipal,
                   sum(nvl(r.int_real, 0)) as memo_NI,
                   sum(nvl(r.lump_real, 0)) as memo_LI,
                   sum(nvl(r.pen_real, 0)) as memo_PI
                  --  sum(nvl(r.govt_por_real_amt, 0)) govt_por_real_amt,
                  -- sum(nvl(r.client_por_int_real_amt, 0)) client_por_int_real_amt
                    FROM rpt_to_date@emidb r, loan_mas@emidb
                   WHERE loan_mas.loc_code = p_branch_code
                     and loan_mas.loc_code = r.loc_code
                     and loan_mas.loan_type = p_loan_type
                     and substr(loan_mas.loan_code, 13, 1) = p_product
                     and loan_mas.loan_code = r.loan_code
                        -- and loan_mas.loan_active = 'Y'
                     and r.fin_year = p_fin_year
                     and r.trans_type = 'M') loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PRINCIPAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := (idx.memo_pricipal - idx.memo_NI);
        w_LoanLedger.Principal_Bal := -1 *
                                      (idx.memo_pricipal - idx.memo_NI);
      
        w_LoanLedger.Interest_dr  := 0;
        w_LoanLedger.Interest_cr  := 0;
        w_LoanLedger.Interest_Bal := 0;
        w_LoanLedger.Total_bal    := -1 * (idx.memo_pricipal - idx.memo_NI);
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_NI;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_NI;
        w_LoanLedger.Total_bal     := -1 * idx.memo_NI;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'LI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_li;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_li;
        w_LoanLedger.Total_bal     := -1 * idx.memo_li;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := 0;
        w_LoanLedger.Interest_cr   := idx.memo_pi;
        w_LoanLedger.Interest_Bal  := -1 * idx.memo_pi;
        w_LoanLedger.Total_bal     := -1 * idx.memo_pi;
        pipe row(w_LoanLedger);
      
      /*   V_TRANSL                   := V_TRANSL + 1;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Serial        := V_TRANSL;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.code          := 'GS';
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_dr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_cr  := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Principal_Bal := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_dr   := 0;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_cr   := idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Interest_Bal  := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  w_LoanLedger.Total_bal     := -1 * idx.govt_por_real_amt;
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  pipe row(w_LoanLedger);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                */
      end loop;
      w_LoanLedger.particuars      := 'INTEREST CHARGED';
      w_LoanLedger.particular_code := 5;
      for idx in (select sum(yr_end_bal.cur_int_charge) as int_charg_normal,
                         sum(yr_end_bal.cur_idcp_amt) as int_charg_idcp,
                         sum(yr_end_bal.cur_pen_charged) as int_charg_pi
                    from tmp_rpt_bal@emidb yr_end_bal, loan_mas@emidb
                   where yr_end_bal.loc_code = p_branch_code
                     and yr_end_bal.loc_code = loan_mas.loc_code
                     and substr(loan_mas.loan_code, 13, 1) = p_product
                     and substr(yr_end_bal.loan_code, 1, 1) = p_loan_type
                     and yr_end_bal.loan_code = loan_mas.loan_code
                     and yr_end_bal.fin_year = p_fin_year) loop
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'NORMAL';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_normal;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_normal;
        w_LoanLedger.Total_bal     := idx.int_charg_normal;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'IDCP';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_idcp;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_idcp;
        w_LoanLedger.Total_bal     := idx.int_charg_idcp;
        pipe row(w_LoanLedger);
      
        V_TRANSL                   := V_TRANSL + 1;
        w_LoanLedger.Serial        := V_TRANSL;
        w_LoanLedger.code          := 'PI';
        w_LoanLedger.Principal_dr  := 0;
        w_LoanLedger.Principal_cr  := 0;
        w_LoanLedger.Principal_Bal := 0;
        w_LoanLedger.Interest_dr   := idx.int_charg_pi;
        w_LoanLedger.Interest_cr   := 0;
        w_LoanLedger.Interest_Bal  := idx.int_charg_pi;
        w_LoanLedger.Total_bal     := idx.int_charg_pi;
        pipe row(w_LoanLedger);
      end loop;
    end if;
  end fn_get_loan_ledger_emi;

  function fn_get_zero_payment return v_expired_loan
    pipelined is
    w_expired_loan expired_loan;
    exist          number := 0;
  begin
    for idx in (select k.loc_code,
                       k.loan_code,
                       name1,
                       sanc_date,
                       sanc_amt,
                       k.repay_date,
                       ADD_MONTHS(k.repay_date, k.loan_period) exp_date,
                       k.LN_CRITERIA,
                       nvl((b.cum_prin_bal), 0) + nvl((b.cum_int_bal), 0) balance,
                       b.cum_n_int_inst_ov + b.cum_prin_inst_ov overdue,
                       b.fur_int_fall_due + b.fur_prin_fall_due fall_due,
                       b.INT_RATE,
                       b.PRIN_INST + b.INT_INST installment,
                       k.LEGAL_ACT,
                       b.CUM_DISB_AMT
                
                  from loan_mas@emidb k
                  join yr_end_bal@emidb b
                    on (k.loc_code = b.loc_code and
                       k.loan_code = b.loan_code and
                       b.fin_year = '2020-2021')
                 where b.LN_CRITERIA <> 'UC'
                   and k.LOAN_ACTIVE = 'Y'
                   and nvl((b.cum_prin_bal), 0) + nvl((b.cum_int_bal), 0) > 0
                   and k.repay_date is not null) loop
    
      select count(k.loc_code)
        into exist
        from transaction@emidb k
       where k.loc_code = idx.loc_code
         and k.loan_code = idx.loan_code
         and k.pur_code = 'M';
    
      if exist = 0 then
      
        select sum(disb_amt)
          into w_expired_loan.cum_disb
          from (select disb_amt
                  from disburse@emidb d
                 where d.loc_code = idx.loc_code
                   and d.loan_code = idx.loan_code
                union
                select disb_amt
                  from h_disburse@emidb d
                 where d.loc_code = idx.loc_code
                   and d.loan_code = idx.loan_code);
      
        w_expired_loan.legal_act := idx.LEGAL_ACT;
        w_expired_loan.exp_date  := idx.exp_date;
        -- w_expired_loan.cum_disb:=idx.CUM_DISB_AMT;
        w_expired_loan.overdue        := idx.overdue;
        w_expired_loan.falldue        := idx.fall_due;
        w_expired_loan.product_nature := 'EMI';
        w_expired_loan.LOC_CODE       := idx.loc_code;
        w_expired_loan.LOAN_CODE      := idx.loan_code;
        w_expired_loan.NAME1          := idx.name1;
        w_expired_loan.SANC_DATE      := idx.repay_date;
        w_expired_loan.ln_criteria    := idx.ln_criteria;
        w_expired_loan.SANC_AMT       := idx.sanc_amt;
        w_expired_loan.balance        := idx.balance;
        w_expired_loan.INT_RATE       := idx.int_rate;
        w_expired_loan.Installment    := idx.installment;
        pipe row(w_expired_loan);
      end if;
    end loop;
  
  end fn_get_zero_payment;

  procedure sp_product_nature(p_office_code in varchar2,
                              p_loan_code   in varchar2,
                              p_nature      out varchar2) is
  
  begin
    p_nature := 'NF';
    for idx in (select loan_code
                  from loan_mas@olddb b
                 where b.loc_code = p_office_code
                   and b.loan_code = p_loan_code) loop
    
      p_nature := 'OLD';
    end loop;
  
    for idx in (select loan_code
                  from loan_mas@emidb b
                 where b.loc_code = p_office_code
                   and b.loan_code = p_loan_code) loop
    
      p_nature := 'EMI';
    end loop;
  
    for idx in (select loan_code
                  from loan_mas@isfdb b
                 where b.loc_code = p_office_code
                   and b.loan_code = p_loan_code) loop
    
      p_nature := 'ISF';
    end loop;
  
    for idx in (select loan_code
                  from loan_mas@ocrdb b
                 where b.loc_code = p_office_code
                   and b.loan_code = p_loan_code) loop
    
      p_nature := 'OCR';
    end loop;
  
    for idx in (select loan_code
                  from loan_mas@govdb b
                 where b.loc_code = p_office_code
                   and b.loan_code = p_loan_code) loop
    
      p_nature := 'GOV';
    end loop;
  
  end sp_product_nature;

  function fn_get_disburse_List_byData(p_branch_code in varchar2,
                                       p_from_date   in date,
                                       p_to_date     in date)
    return v_Dusburse
    pipelined is
    w_Dusburse Dusburse;
  begin
  
    for id1 in (select d.Loc_code,
                       d.LOAN_CODE,
                       d.ISSU_DATE,
                       m.name1,
                       DISB_AMT,
                       CHEQUE_NO,
                       NO_OF_DISB,
                       DELV_DATE,
                       DISB_COMP
                  from disburse@emidb d
                  join loan_mas@emidb m
                    on (m.loan_code = d.loan_code and
                       m.loc_code = d.loc_code)
                 where d.loc_code = p_branch_code
                   and delv_date between p_from_date and p_to_date
                 order by loan_code, delv_date) loop
    
      w_Dusburse.LOC_CODE      := id1.loc_code;
      w_Dusburse.LOAN_CODE     := id1.loan_code;
      w_Dusburse.Borrower_name := id1.name1;
      w_Dusburse.ISSU_DATE     := id1.issu_date;
      w_Dusburse.DISB_AMT      := id1.disb_amt;
      w_Dusburse.CHEQUE_NO     := id1.cheque_no;
      w_Dusburse.NO_OF_DISB    := id1.no_of_disb;
      w_Dusburse.DELV_DATE     := id1.delv_date;
      w_Dusburse.DISB_COMP     := id1.disb_comp;
      pipe row(w_Dusburse);
    end loop;
    for id1 in (select d.Loc_code,
                       d.LOAN_CODE,
                       d.ISSU_DATE,
                       m.name1,
                       DISB_AMT,
                       CHEQUE_NO,
                       NO_OF_DISB,
                       DELV_DATE,
                       DISB_COMP
                
                  from disburse@ocrdb d
                  join loan_mas@ocrdb m
                    on (m.loan_code = d.loan_code and
                       m.loc_code = d.loc_code)
                 where d.loc_code = p_branch_code
                   and delv_date between p_from_date and p_to_date
                 order by loan_code, delv_date) loop
    
      w_Dusburse.LOC_CODE      := id1.loc_code;
      w_Dusburse.LOAN_CODE     := id1.loan_code;
      w_Dusburse.Borrower_name := id1.name1;
      w_Dusburse.ISSU_DATE     := id1.issu_date;
      w_Dusburse.DISB_AMT      := id1.disb_amt;
      w_Dusburse.CHEQUE_NO     := id1.cheque_no;
      w_Dusburse.NO_OF_DISB    := id1.no_of_disb;
      w_Dusburse.DELV_DATE     := id1.delv_date;
      w_Dusburse.DISB_COMP     := id1.disb_comp;
      pipe row(w_Dusburse);
    end loop;
  
    for id1 in (select d.Loc_code,
                       d.LOAN_CODE,
                       d.ISSU_DATE,
                       m.name1,
                       DISB_AMT,
                       CHEQUE_NO,
                       NO_OF_DISB,
                       DELV_DATE,
                       DISB_COMP
                  from disburse d
                  join loan_mas m
                    on (m.loan_code = d.loan_code and
                       m.loc_code = d.loc_code)
                 where d.loc_code = p_branch_code
                   and delv_date between p_from_date and p_to_date
                 order by loan_code, delv_date) loop
    
      w_Dusburse.LOC_CODE      := id1.loc_code;
      w_Dusburse.LOAN_CODE     := id1.loan_code;
      w_Dusburse.Borrower_name := id1.name1;
      w_Dusburse.ISSU_DATE     := id1.issu_date;
      w_Dusburse.DISB_AMT      := id1.disb_amt;
      w_Dusburse.CHEQUE_NO     := id1.cheque_no;
      w_Dusburse.NO_OF_DISB    := id1.no_of_disb;
      w_Dusburse.DELV_DATE     := id1.delv_date;
      w_Dusburse.DISB_COMP     := id1.disb_comp;
      pipe row(w_Dusburse);
    end loop;
  
    for id1 in (select d.Loc_code,
                       d.LOAN_CODE,
                       d.ISSU_DATE,
                       m.name1,
                       DISB_AMT,
                       CHEQUE_NO,
                       NO_OF_DISB,
                       DELV_DATE,
                       DISB_COMP
                  from disburse@isfdb d
                  join loan_mas@isfdb m
                    on (m.loan_code = d.loan_code and
                       m.loc_code = d.loc_code)
                 where d.loc_code = p_branch_code
                   and delv_date between p_from_date and p_to_date
                 order by loan_code, delv_date) loop
    
      w_Dusburse.LOC_CODE      := id1.loc_code;
      w_Dusburse.LOAN_CODE     := id1.loan_code;
      w_Dusburse.Borrower_name := id1.name1;
      w_Dusburse.ISSU_DATE     := id1.issu_date;
      w_Dusburse.DISB_AMT      := id1.disb_amt;
      w_Dusburse.CHEQUE_NO     := id1.cheque_no;
      w_Dusburse.NO_OF_DISB    := id1.no_of_disb;
      w_Dusburse.DELV_DATE     := id1.delv_date;
      w_Dusburse.DISB_COMP     := id1.disb_comp;
      pipe row(w_Dusburse);
    end loop;
    for id1 in (select d.Loc_code,
                       d.LOAN_CODE,
                       d.ISSU_DATE,
                       m.name1,
                       DISB_AMT,
                       CHEQUE_NO,
                       NO_OF_DISB,
                       DELV_DATE,
                       DISB_COMP
                  from disburse@govdb d
                  join loan_mas@govdb m
                    on (m.loan_code = d.loan_code and
                       m.loc_code = d.loc_code)
                 where d.loc_code = p_branch_code
                   and delv_date between p_from_date and p_to_date
                 order by loan_code, delv_date) loop
    
      w_Dusburse.LOC_CODE      := id1.loc_code;
      w_Dusburse.LOAN_CODE     := id1.loan_code;
      w_Dusburse.Borrower_name := id1.name1;
      w_Dusburse.ISSU_DATE     := id1.issu_date;
      w_Dusburse.DISB_AMT      := id1.disb_amt;
      w_Dusburse.CHEQUE_NO     := id1.cheque_no;
      w_Dusburse.NO_OF_DISB    := id1.no_of_disb;
      w_Dusburse.DELV_DATE     := id1.delv_date;
      w_Dusburse.DISB_COMP     := id1.disb_comp;
      pipe row(w_Dusburse);
    end loop;
  
  end fn_get_disburse_List_byData;

  function fn_get_disburse_List(p_branch_code in varchar2,
                                
                                p_from_date in date,
                                p_to_date   in date) return v_Dusburse
    pipelined is
    w_Dusburse Dusburse;
  begin
    select m.brn_name
      into w_Dusburse.Branch_name
      from prms_mbranch m
     where m.brn_code = p_branch_code;
    for id1 in (select d.Loc_code,
                       d.LOAN_CODE,
                       d.ISSU_DATE,
                       m.name1,
                       DISB_AMT,
                       CHEQUE_NO,
                       NO_OF_DISB,
                       DELV_DATE,
                       DISB_COMP,
                       decode(substr(d.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(d.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name,
                       'EMI' as product_nature
                  from disburse@emidb d
                  join loan_mas@emidb m
                    on (m.loan_code = d.loan_code and
                       m.loc_code = d.loc_code)
                 where d.loc_code = p_branch_code
                   and delv_date between p_from_date and p_to_date
                
                union
                select d.Loc_code,
                       d.LOAN_CODE,
                       d.ISSU_DATE,
                       m.name1,
                       DISB_AMT,
                       CHEQUE_NO,
                       NO_OF_DISB,
                       DELV_DATE,
                       DISB_COMP,
                       decode(substr(d.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(d.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name,
                       'OCR' as product_nature
                  from disburse@ocrdb d
                  join loan_mas@ocrdb m
                    on (m.loan_code = d.loan_code and
                       m.loc_code = d.loc_code)
                 where d.loc_code = p_branch_code
                   and delv_date between p_from_date and p_to_date
                
                union
                select d.Loc_code,
                       d.LOAN_CODE,
                       d.ISSU_DATE,
                       m.name1,
                       DISB_AMT,
                       CHEQUE_NO,
                       NO_OF_DISB,
                       DELV_DATE,
                       DISB_COMP,
                       decode(substr(d.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(m.loan_code, 12, 2),
                              
                              '31',
                              'Probashbondhu (Monzil)',
                              '32',
                              'Pallima (Monzil)',
                              '33',
                              'Abason Unnoyon (Monzil)',
                              '34',
                              'Abason Meramot (Monzil)',
                              '36',
                              'Krishok Abasan Reen (Monzil)') Product_name,
                       'MON' as product_nature
                
                  from disburse d
                  join loan_mas m
                    on (m.loan_code = d.loan_code and
                       m.loc_code = d.loc_code)
                 where d.loc_code = p_branch_code
                   and delv_date between p_from_date and p_to_date
                
                UNION
                select d.Loc_code,
                       d.LOAN_CODE,
                       d.ISSU_DATE,
                       m.name1,
                       DISB_AMT,
                       CHEQUE_NO,
                       NO_OF_DISB,
                       DELV_DATE,
                       DISB_COMP,
                       decode(substr(d.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(d.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name,
                       'ISF' as product_nature
                  from disburse@isfdb d
                  join loan_mas@isfdb m
                    on (m.loan_code = d.loan_code and
                       m.loc_code = d.loc_code)
                 where d.loc_code = p_branch_code
                   and delv_date between p_from_date and p_to_date
                
                union
                select d.Loc_code,
                       d.LOAN_CODE,
                       d.ISSU_DATE,
                       m.name1,
                       DISB_AMT,
                       CHEQUE_NO,
                       NO_OF_DISB,
                       DELV_DATE,
                       DISB_COMP,
                       
                       decode(substr(d.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(d.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name,
                       'GOV' as product_nature
                  from disburse@govdb d
                  join loan_mas@govdb m
                    on (m.loan_code = d.loan_code and
                       m.loc_code = d.loc_code)
                 where d.loc_code = p_branch_code
                   and delv_date between p_from_date and p_to_date) loop
    
      w_Dusburse.product        := id1.product_name;
      w_Dusburse.prod_type      := id1.type_name;
      w_Dusburse.LOC_CODE       := id1.loc_code;
      w_Dusburse.LOAN_CODE      := id1.loan_code;
      w_Dusburse.Borrower_name  := id1.name1;
      w_Dusburse.ISSU_DATE      := id1.issu_date;
      w_Dusburse.DISB_AMT       := id1.disb_amt;
      w_Dusburse.CHEQUE_NO      := id1.cheque_no;
      w_Dusburse.NO_OF_DISB     := id1.no_of_disb;
      w_Dusburse.DELV_DATE      := id1.delv_date;
      w_Dusburse.DISB_COMP      := id1.disb_comp;
      w_Dusburse.product_nature := id1.product_nature;
      pipe row(w_Dusburse);
    end loop;
  
  end fn_get_disburse_List;

  function fn_get_memoList_outgoingV0(p_branch_code in varchar2,
                                      p_product     in varchar2,
                                      p_type        in varchar2,
                                      p_nature      in varchar2,
                                      p_from_date   in date,
                                      p_to_date     in date,
                                      p_bank        in varchar2)
    return v_BankSummary
    pipelined is
    w_BankSummary BankSummary;
  begin
    select decode(p_product,
                  '0',
                  'Deffered Loan',
                  '1',
                  'Nagarbondhu',
                  '2',
                  'Probashbondhu',
                  '3',
                  'Pallima',
                  '4',
                  'Abason Unnoyon',
                  '5',
                  'Abason Meramot',
                  '6',
                  'Flat Registration Reen',
                  '7',
                  'Krishok Abasan Reen',
                  '8',
                  'Govt. Loan',
                  '9',
                  'Housing Equipment Loan',
                  'Zero Equity House Loan') || ' (' || p_product || ')'
      into w_BankSummary.PRODUCT_NAME
      from dual;
  
    if p_product = '0' then
      select decode(p_type, '1', 'General', '2', 'Multi')
        into w_BankSummary.TYPE_NAME
        from dual;
    else
      select decode(p_type, '1', 'Single', '2', 'Group', '3', 'Flat')
        into w_BankSummary.TYPE_NAME
        from dual;
    end if;
  
    w_BankSummary.PRODUCT := p_product;
    w_BankSummary.P_TYPE  := p_type;
    if p_nature = 'OLD' then
      for idx in (select r.bank,
                         (select kk.BK_DESC
                            from lms_bank kk
                           where kk.bk_code = r.bank) BK_DESC,
                         ln_type_bk Type,
                         ACTUAL_ERROR,
                         loan_acc,
                         
                         decode(r.actual_loc_code,
                                '',
                                r.loc_code,
                                case
                                  when r.actual_loc_code <> r.loc_code then
                                   actual_loc_code
                                  else
                                   loc_code
                                end) loc_code,
                         ln_type_bk || r.loan_acc || r.loan_cat || '00' loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from tmp_receipt@olddb r
                   where r.bank in (select kk.bk_code
                                      from lms_bank kk
                                     where kk.loc_code = p_branch_code
                                       and kk.PHY_LOG_FLAG = 'P')
                     and r.pay_date between p_from_date and p_to_date
                     and ln_type_bk = p_type
                     and r.bank like p_bank
                   order by r.bank,
                            decode(r.actual_loc_code,
                                   '',
                                   r.loc_code,
                                   case
                                     when r.actual_loc_code <> r.loc_code then
                                      actual_loc_code
                                     else
                                      loc_code
                                   end),
                            r.pay_date,
                            r.memo_no
                  
                  ) loop
      
        begin
          select m.brn_name
            into w_BankSummary.Branch_name
            from prms_mbranch m
           where m.brn_code = idx.loc_code;
          w_BankSummary.Branch_code := idx.loc_code;
        
          select m.name1
            into w_BankSummary.NAME1
            from loan_mas@olddb m
           where m.loc_code = idx.loc_code
             and m.loan_code = idx.loan_code;
        exception
          when others then
            w_BankSummary.NAME1 := '*';
        end;
        begin
          w_BankSummary.Error_message := idx.actual_error;
          w_BankSummary.BANK          := idx.bank;
          w_BankSummary.BK_DESC       := idx.bk_desc;
          w_BankSummary.LOAN_CODE     := idx.LOAN_CODE;
          w_BankSummary.MEMO_NO       := idx.MEMO_NO;
          w_BankSummary.PAY_DATE      := idx.PAY_DATE;
          w_BankSummary.PAY_AMT       := idx.PAY_AMT;
          w_BankSummary.PURPOSE       := idx.PURPOSE;
          w_BankSummary.IDCP          := idx.IDCP;
          pipe row(w_BankSummary);
        exception
          when others then
            dbms_output.put_line(idx.LOAN_CODE);
        end;
      end loop;
    elsif p_nature = 'EMI' then
    
      for idx in (select r.bank,
                         (select kk.BK_DESC
                            from lms_bank kk
                           where kk.bk_code = r.bank) BK_DESC,
                         ln_type_bk Type,
                         ACTUAL_ERROR,
                         loan_acc,
                         
                         decode(r.actual_loc_code,
                                '',
                                r.loc_code,
                                case
                                  when r.actual_loc_code <> r.loc_code then
                                   actual_loc_code
                                  else
                                   loc_code
                                end) loc_code,
                         ln_type_bk || r.loan_acc || r.loan_cat || '00' loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from tmp_receipt@emidb r
                   where r.bank in (select kk.bk_code
                                      from lms_bank kk
                                     where kk.loc_code = p_branch_code
                                       and kk.PHY_LOG_FLAG = 'P')
                     and r.pay_date between p_from_date and p_to_date
                     and r.bank like p_bank
                     and ln_type_bk = p_type
                     and loan_product = p_product
                   order by r.bank,
                            decode(r.actual_loc_code,
                                   '',
                                   r.loc_code,
                                   case
                                     when r.actual_loc_code <> r.loc_code then
                                      actual_loc_code
                                     else
                                      loc_code
                                   end),
                            r.pay_date,
                            r.memo_no
                  
                  ) loop
      
        begin
          select m.brn_name
            into w_BankSummary.Branch_name
            from prms_mbranch m
           where m.brn_code = idx.loc_code;
          w_BankSummary.Branch_code := idx.loc_code;
        
          select m.name1
            into w_BankSummary.NAME1
            from loan_mas@emidb m
           where m.loc_code = idx.loc_code
             and m.loan_code = idx.loan_code;
        exception
          when others then
            w_BankSummary.NAME1 := '*';
        end;
        w_BankSummary.Error_message := idx.actual_error;
        w_BankSummary.BANK          := idx.bank;
        w_BankSummary.BK_DESC       := idx.bk_desc;
        w_BankSummary.LOAN_CODE     := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO       := idx.MEMO_NO;
        w_BankSummary.PAY_DATE      := idx.PAY_DATE;
        w_BankSummary.PAY_AMT       := idx.PAY_AMT;
        w_BankSummary.PURPOSE       := idx.PURPOSE;
        w_BankSummary.IDCP          := idx.IDCP;
        pipe row(w_BankSummary);
      end loop;
    elsif p_nature = 'ISF' then
      for idx in (select r.bank,
                         (select kk.BK_DESC
                            from lms_bank kk
                           where kk.bk_code = r.bank) BK_DESC,
                         ln_type_bk Type,
                         ACTUAL_ERROR,
                         loan_acc,
                         
                         decode(r.actual_loc_code,
                                '',
                                r.loc_code,
                                case
                                  when r.actual_loc_code <> r.loc_code then
                                   actual_loc_code
                                  else
                                   loc_code
                                end) loc_code,
                         ln_type_bk || r.loan_acc || r.loan_cat || '00' loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from tmp_receipt@isfdb r
                   where r.bank in (select kk.bk_code
                                      from lms_bank kk
                                     where kk.loc_code = p_branch_code
                                       and kk.PHY_LOG_FLAG = 'P')
                     and r.pay_date between p_from_date and p_to_date
                     and r.bank like p_bank
                     and ln_type_bk = p_type
                     and loan_product = p_product
                   order by r.bank,
                            decode(r.actual_loc_code,
                                   '',
                                   r.loc_code,
                                   case
                                     when r.actual_loc_code <> r.loc_code then
                                      actual_loc_code
                                     else
                                      loc_code
                                   end),
                            r.pay_date,
                            r.memo_no
                  
                  ) loop
      
        begin
          select m.brn_name
            into w_BankSummary.Branch_name
            from prms_mbranch m
           where m.brn_code = idx.loc_code;
          w_BankSummary.Branch_code := idx.loc_code;
        
          select m.name1
            into w_BankSummary.NAME1
            from loan_mas@isfdb m
           where m.loc_code = idx.loc_code
             and m.loan_code = idx.loan_code;
        exception
          when others then
            w_BankSummary.NAME1 := '*';
        end;
        w_BankSummary.Error_message := idx.actual_error;
        w_BankSummary.BANK          := idx.bank;
        w_BankSummary.BK_DESC       := idx.bk_desc;
        w_BankSummary.LOAN_CODE     := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO       := idx.MEMO_NO;
        w_BankSummary.PAY_DATE      := idx.PAY_DATE;
        w_BankSummary.PAY_AMT       := idx.PAY_AMT;
        w_BankSummary.PURPOSE       := idx.PURPOSE;
        w_BankSummary.IDCP          := idx.IDCP;
        pipe row(w_BankSummary);
      end loop;
    elsif p_nature = 'OCR' then
    
      for idx in (select r.bank,
                         (select kk.BK_DESC
                            from lms_bank kk
                           where kk.bk_code = r.bank) BK_DESC,
                         ln_type_bk Type,
                         ACTUAL_ERROR,
                         loan_acc,
                         
                         decode(r.actual_loc_code,
                                '',
                                r.loc_code,
                                case
                                  when r.actual_loc_code <> r.loc_code then
                                   actual_loc_code
                                  else
                                   loc_code
                                end) loc_code,
                         ln_type_bk || r.loan_acc || r.loan_cat || '00' loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from tmp_receipt@ocrdb r
                   where r.bank in (select kk.bk_code
                                      from lms_bank kk
                                     where kk.loc_code = p_branch_code
                                       and kk.PHY_LOG_FLAG = 'P')
                     and r.pay_date between p_from_date and p_to_date
                     and r.bank like p_bank
                     and ln_type_bk = p_type
                     and loan_product = p_product
                   order by r.bank,
                            decode(r.actual_loc_code,
                                   '',
                                   r.loc_code,
                                   case
                                     when r.actual_loc_code <> r.loc_code then
                                      actual_loc_code
                                     else
                                      loc_code
                                   end),
                            r.pay_date,
                            r.memo_no
                  
                  ) loop
      
        begin
          select m.brn_name
            into w_BankSummary.Branch_name
            from prms_mbranch m
           where m.brn_code = idx.loc_code;
          w_BankSummary.Branch_code := idx.loc_code;
        
          select m.name1
            into w_BankSummary.NAME1
            from loan_mas@ocrdb m
           where m.loc_code = idx.loc_code
             and m.loan_code = idx.loan_code;
        exception
          when others then
            w_BankSummary.NAME1 := '*';
        end;
        w_BankSummary.Error_message := idx.actual_error;
        w_BankSummary.BANK          := idx.bank;
        w_BankSummary.BK_DESC       := idx.bk_desc;
        w_BankSummary.LOAN_CODE     := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO       := idx.MEMO_NO;
        w_BankSummary.PAY_DATE      := idx.PAY_DATE;
        w_BankSummary.PAY_AMT       := idx.PAY_AMT;
        w_BankSummary.PURPOSE       := idx.PURPOSE;
        w_BankSummary.IDCP          := idx.IDCP;
        pipe row(w_BankSummary);
      end loop;
    elsif p_nature = 'GOV' then
      for idx in (select r.bank,
                         (select kk.BK_DESC
                            from bank@govdb kk
                           where kk.bk_code = r.bank) BK_DESC,
                         ln_type_bk Type,
                         ACTUAL_ERROR,
                         loan_acc,
                         
                         decode(r.actual_loc_code,
                                '',
                                r.loc_code,
                                case
                                  when r.actual_loc_code <> r.loc_code then
                                   actual_loc_code
                                  else
                                   loc_code
                                end) loc_code,
                         ln_type_bk || r.loan_acc || r.loan_cat || '00' loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from tmp_receipt@govdb r
                   where r.bank in (select kk.bk_code
                                      from bank@govdb kk
                                     where kk.loc_code = p_branch_code
                                       and kk.PHY_LOG_FLAG = 'P')
                     and r.pay_date between p_from_date and p_to_date
                     and r.bank like p_bank
                     and ln_type_bk = p_type
                   order by r.bank,
                            decode(r.actual_loc_code,
                                   '',
                                   r.loc_code,
                                   case
                                     when r.actual_loc_code <> r.loc_code then
                                      actual_loc_code
                                     else
                                      loc_code
                                   end),
                            r.pay_date,
                            r.memo_no
                  
                  ) loop
      
        begin
          select m.brn_name
            into w_BankSummary.Branch_name
            from prms_mbranch m
           where m.brn_code = idx.loc_code;
          w_BankSummary.Branch_code := idx.loc_code;
        
          select m.name1
            into w_BankSummary.NAME1
            from loan_mas@govdb m
           where m.loc_code = idx.loc_code
             and m.loan_code = idx.loan_code;
        exception
          when others then
            w_BankSummary.NAME1 := '*';
        end;
        w_BankSummary.Error_message := idx.actual_error;
        w_BankSummary.BANK          := idx.bank;
        w_BankSummary.BK_DESC       := idx.bk_desc;
        w_BankSummary.LOAN_CODE     := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO       := idx.MEMO_NO;
        w_BankSummary.PAY_DATE      := idx.PAY_DATE;
        w_BankSummary.PAY_AMT       := idx.PAY_AMT;
        w_BankSummary.PURPOSE       := idx.PURPOSE;
        w_BankSummary.IDCP          := idx.IDCP;
        pipe row(w_BankSummary);
      end loop;
    end if;
  end fn_get_memoList_outgoingV0;

  function fn_get_memoList_outgoing(p_branch_code in varchar2,
                                    p_from_date   in date,
                                    p_to_date     in date,
                                    p_bank        in varchar2)
    return v_BankSummary
    pipelined is
    w_BankSummary BankSummary;
  begin
  
    for idx in (select r.bank,
                       (select kk.BK_DESC
                          from lms_bank kk
                         where kk.bk_code = r.bank) BK_DESC,
                       ln_type_bk Type,
                       ACTUAL_ERROR,
                       loan_acc,
                       
                       decode(r.actual_loc_code,
                              '',
                              r.loc_code,
                              case
                                when r.actual_loc_code <> r.loc_code then
                                 actual_loc_code
                                else
                                 loc_code
                              end) loc_code,
                       ln_type_bk || r.loan_acc || r.loan_cat || '00' loan_code,
                       r.memo_no,
                       r.pay_date,
                       r.pay_amt,
                       r.purpose,
                       r.IDCP
                  from tmp_receipt@olddb r
                 where r.bank in
                       (select kk.bk_code
                          from lms_bank kk
                         where kk.loc_code = p_branch_code)
                   and r.pay_date between p_from_date and p_to_date
                   and r.bank like p_bank
                   and r.purpose = 'M'
                 order by r.bank,
                          decode(r.actual_loc_code,
                                 '',
                                 r.loc_code,
                                 case
                                   when r.actual_loc_code <> r.loc_code then
                                    actual_loc_code
                                   else
                                    loc_code
                                 end),
                          r.pay_date,
                          r.memo_no
                
                ) loop
    
      begin
        select m.brn_name
          into w_BankSummary.Branch_name
          from prms_mbranch m
         where m.brn_code = idx.loc_code;
        w_BankSummary.Branch_code := idx.loc_code;
      
        select m.name1
          into w_BankSummary.NAME1
          from loan_mas@olddb m
         where m.loc_code = idx.loc_code
           and m.loan_code = idx.loan_code;
      exception
        when others then
          w_BankSummary.NAME1 := '*';
      end;
      begin
        w_BankSummary.Error_message := idx.actual_error;
        w_BankSummary.BANK          := idx.bank;
        w_BankSummary.BK_DESC       := idx.bk_desc;
        w_BankSummary.LOAN_CODE     := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO       := idx.MEMO_NO;
        w_BankSummary.PAY_DATE      := idx.PAY_DATE;
        w_BankSummary.PAY_AMT       := idx.PAY_AMT;
        w_BankSummary.PURPOSE       := idx.PURPOSE;
        w_BankSummary.IDCP          := idx.IDCP;
        pipe row(w_BankSummary);
      exception
        when others then
          dbms_output.put_line(idx.LOAN_CODE);
      end;
    end loop;
    for idx in (select r.bank,
                       (select kk.BK_DESC
                          from lms_bank kk
                         where kk.bk_code = r.bank) BK_DESC,
                       ln_type_bk Type,
                       ACTUAL_ERROR,
                       loan_acc,
                       
                       decode(r.actual_loc_code,
                              '',
                              r.loc_code,
                              case
                                when r.actual_loc_code <> r.loc_code then
                                 actual_loc_code
                                else
                                 loc_code
                              end) loc_code,
                       ln_type_bk || r.loan_acc || r.loan_cat ||
                       decode(r.loan_product,
                              '0',
                              '10',
                              '0' || r.loan_product) loan_code,
                       r.memo_no,
                       r.pay_date,
                       r.pay_amt,
                       r.purpose,
                       r.IDCP
                  from tmp_receipt@emidb r
                 where r.bank in
                       (select kk.bk_code
                          from lms_bank kk
                         where kk.loc_code = p_branch_code)
                   and r.pay_date between p_from_date and p_to_date
                   and r.bank like p_bank
                   and r.purpose = 'M'
                 order by r.bank,
                          decode(r.actual_loc_code,
                                 '',
                                 r.loc_code,
                                 case
                                   when r.actual_loc_code <> r.loc_code then
                                    actual_loc_code
                                   else
                                    loc_code
                                 end),
                          r.pay_date,
                          r.memo_no
                
                ) loop
    
      begin
        select m.brn_name
          into w_BankSummary.Branch_name
          from prms_mbranch m
         where m.brn_code = idx.loc_code;
        w_BankSummary.Branch_code := idx.loc_code;
      
        select m.name1
          into w_BankSummary.NAME1
          from loan_mas@emidb m
         where m.loc_code = idx.loc_code
           and m.loan_code = idx.loan_code;
      exception
        when others then
          w_BankSummary.NAME1 := '*';
      end;
      w_BankSummary.Error_message := idx.actual_error;
      w_BankSummary.BANK          := idx.bank;
      w_BankSummary.BK_DESC       := idx.bk_desc;
      w_BankSummary.LOAN_CODE     := idx.LOAN_CODE;
      w_BankSummary.MEMO_NO       := idx.MEMO_NO;
      w_BankSummary.PAY_DATE      := idx.PAY_DATE;
      w_BankSummary.PAY_AMT       := idx.PAY_AMT;
      w_BankSummary.PURPOSE       := idx.PURPOSE;
      w_BankSummary.IDCP          := idx.IDCP;
      pipe row(w_BankSummary);
    end loop;
  
    for idx in (select r.bank,
                       (select kk.BK_DESC
                          from lms_bank kk
                         where kk.bk_code = r.bank) BK_DESC,
                       ln_type_bk Type,
                       ACTUAL_ERROR,
                       loan_acc,
                       
                       decode(r.actual_loc_code,
                              '',
                              r.loc_code,
                              case
                                when r.actual_loc_code <> r.loc_code then
                                 actual_loc_code
                                else
                                 loc_code
                              end) loc_code,
                       ln_type_bk || r.loan_acc || r.loan_cat ||
                       decode(r.loan_product,
                              '0',
                              '10',
                              '0' || r.loan_product) loan_code,
                       r.memo_no,
                       r.pay_date,
                       r.pay_amt,
                       r.purpose,
                       r.IDCP
                  from tmp_receipt@isfdb r
                 where r.bank in
                       (select kk.bk_code
                          from lms_bank kk
                         where kk.loc_code = p_branch_code)
                   and r.pay_date between p_from_date and p_to_date
                   and r.bank like p_bank
                   and r.purpose = 'M'
                 order by r.bank,
                          decode(r.actual_loc_code,
                                 '',
                                 r.loc_code,
                                 case
                                   when r.actual_loc_code <> r.loc_code then
                                    actual_loc_code
                                   else
                                    loc_code
                                 end),
                          r.pay_date,
                          r.memo_no
                
                ) loop
    
      begin
        select m.brn_name
          into w_BankSummary.Branch_name
          from prms_mbranch m
         where m.brn_code = idx.loc_code;
        w_BankSummary.Branch_code := idx.loc_code;
      
        select m.name1
          into w_BankSummary.NAME1
          from loan_mas@isfdb m
         where m.loc_code = idx.loc_code
           and m.loan_code = idx.loan_code;
      exception
        when others then
          w_BankSummary.NAME1 := '*';
      end;
      w_BankSummary.Error_message := idx.actual_error;
      w_BankSummary.BANK          := idx.bank;
      w_BankSummary.BK_DESC       := idx.bk_desc;
      w_BankSummary.LOAN_CODE     := idx.LOAN_CODE;
      w_BankSummary.MEMO_NO       := idx.MEMO_NO;
      w_BankSummary.PAY_DATE      := idx.PAY_DATE;
      w_BankSummary.PAY_AMT       := idx.PAY_AMT;
      w_BankSummary.PURPOSE       := idx.PURPOSE;
      w_BankSummary.IDCP          := idx.IDCP;
      pipe row(w_BankSummary);
    end loop;
    for idx in (select r.bank,
                       (select kk.BK_DESC
                          from lms_bank kk
                         where kk.bk_code = r.bank) BK_DESC,
                       ln_type_bk Type,
                       ACTUAL_ERROR,
                       loan_acc,
                       
                       decode(r.actual_loc_code,
                              '',
                              r.loc_code,
                              case
                                when r.actual_loc_code <> r.loc_code then
                                 actual_loc_code
                                else
                                 loc_code
                              end) loc_code,
                       ln_type_bk || r.loan_acc || r.loan_cat ||
                       decode(r.loan_product,
                              '0',
                              '10',
                              '0' || r.loan_product) loan_code,
                       r.memo_no,
                       r.pay_date,
                       r.pay_amt,
                       r.purpose,
                       r.IDCP
                  from tmp_receipt@ocrdb r
                 where r.bank in
                       (select kk.bk_code
                          from lms_bank kk
                         where kk.loc_code = p_branch_code)
                   and r.pay_date between p_from_date and p_to_date
                   and r.bank like p_bank
                   and r.purpose = 'M'
                 order by r.bank,
                          decode(r.actual_loc_code,
                                 '',
                                 r.loc_code,
                                 case
                                   when r.actual_loc_code <> r.loc_code then
                                    actual_loc_code
                                   else
                                    loc_code
                                 end),
                          r.pay_date,
                          r.memo_no
                
                ) loop
    
      begin
        select m.brn_name
          into w_BankSummary.Branch_name
          from prms_mbranch m
         where m.brn_code = idx.loc_code;
        w_BankSummary.Branch_code := idx.loc_code;
      
        select m.name1
          into w_BankSummary.NAME1
          from loan_mas@ocrdb m
         where m.loc_code = idx.loc_code
           and m.loan_code = idx.loan_code;
      exception
        when others then
          w_BankSummary.NAME1 := '*';
      end;
      w_BankSummary.Error_message := idx.actual_error;
      w_BankSummary.BANK          := idx.bank;
      w_BankSummary.BK_DESC       := idx.bk_desc;
      w_BankSummary.LOAN_CODE     := idx.LOAN_CODE;
      w_BankSummary.MEMO_NO       := idx.MEMO_NO;
      w_BankSummary.PAY_DATE      := idx.PAY_DATE;
      w_BankSummary.PAY_AMT       := idx.PAY_AMT;
      w_BankSummary.PURPOSE       := idx.PURPOSE;
      w_BankSummary.IDCP          := idx.IDCP;
      pipe row(w_BankSummary);
    end loop;
    for idx in (select r.bank,
                       (select kk.BK_DESC
                          from bank@govdb kk
                         where kk.bk_code = r.bank) BK_DESC,
                       ln_type_bk Type,
                       ACTUAL_ERROR,
                       loan_acc,
                       
                       decode(r.actual_loc_code,
                              '',
                              r.loc_code,
                              case
                                when r.actual_loc_code <> r.loc_code then
                                 actual_loc_code
                                else
                                 loc_code
                              end) loc_code,
                       ln_type_bk || r.loan_acc || r.loan_cat || '08' loan_code,
                       r.memo_no,
                       r.pay_date,
                       r.pay_amt,
                       r.purpose,
                       r.IDCP
                  from tmp_receipt@govdb r
                 where r.bank in
                       (select kk.bk_code
                          from bank@govdb kk
                         where kk.loc_code = p_branch_code)
                   and r.pay_date between p_from_date and p_to_date
                   and r.bank like p_bank
                   and r.purpose = 'M'
                 order by r.bank,
                          decode(r.actual_loc_code,
                                 '',
                                 r.loc_code,
                                 case
                                   when r.actual_loc_code <> r.loc_code then
                                    actual_loc_code
                                   else
                                    loc_code
                                 end),
                          r.pay_date,
                          r.memo_no
                
                ) loop
    
      begin
        select m.brn_name
          into w_BankSummary.Branch_name
          from prms_mbranch m
         where m.brn_code = idx.loc_code;
        w_BankSummary.Branch_code := idx.loc_code;
      
        select m.name1
          into w_BankSummary.NAME1
          from loan_mas@govdb m
         where m.loc_code = idx.loc_code
           and m.loan_code = idx.loan_code;
      exception
        when others then
          w_BankSummary.NAME1 := '*';
      end;
      w_BankSummary.Error_message := idx.actual_error;
      w_BankSummary.BANK          := idx.bank;
      w_BankSummary.BK_DESC       := idx.bk_desc;
      w_BankSummary.LOAN_CODE     := idx.LOAN_CODE;
      w_BankSummary.MEMO_NO       := idx.MEMO_NO;
      w_BankSummary.PAY_DATE      := idx.PAY_DATE;
      w_BankSummary.PAY_AMT       := idx.PAY_AMT;
      w_BankSummary.PURPOSE       := idx.PURPOSE;
      w_BankSummary.IDCP          := idx.IDCP;
      pipe row(w_BankSummary);
    end loop;
  end fn_get_memoList_outgoing;

  function fn_get_memoList(p_branch_code in varchar2,
                           p_product     in varchar2,
                           p_type        in varchar2,
                           p_nature      in varchar2,
                           p_from_date   in date,
                           p_to_date     in date,
                           p_bank        in varchar2) return v_BankSummary
    pipelined is
    w_BankSummary BankSummary;
  begin
    w_BankSummary.Branch_code := p_branch_code;
    select m.brn_name
      into w_BankSummary.Branch_name
      from prms_mbranch m
     where m.brn_code = p_branch_code;
  
    if p_nature = 'EMI' then
      for idx in (select r.bank,
                         (select k.BK_DESC
                            from lms_bank k
                           where k.bk_code = r.bank) BK_DESC,
                         ln_type_bk Type,
                         ACTUAL_ERROR,
                         decode(ln_type_bk,
                                '1',
                                'Single',
                                '2',
                                'Group',
                                'Flat') Type_name,
                         loan_product Product,
                         decode(loan_product,
                                '1',
                                'Nagarbondhu',
                                '2',
                                'Probashbondhu',
                                '3',
                                'Pallima',
                                '4',
                                'Abason Unnoyon',
                                '5',
                                'Abason Meramot',
                                '6',
                                'Flat Registration Reen',
                                '7',
                                'Krishok Abasan Reen',
                                '8',
                                'Govt. Loan',
                                '9',
                                'Housing Equipment Loan',
                                'Zero Equity House Loan') Product_name,
                         loan_acc,
                         decode(actual_loc_code,
                                '',
                                loc_code,
                                actual_loc_code) loc_code,
                         decode(r.loan_product,
                                '0',
                                ln_type_bk || r.loan_acc || r.loan_cat || '1' ||
                                r.loan_product,
                                ln_type_bk || r.loan_acc || r.loan_cat || '0' ||
                                r.loan_product) loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from tmp_receipt@emidb r
                   where decode(actual_loc_code,
                                '',
                                loc_code,
                                actual_loc_code) = p_branch_code
                     and r.pay_date between p_from_date and p_to_date
                     and r.ln_type_bk = p_type
                     and r.loan_product = p_product
                     and r.bank like p_bank
                   order by r.bank, r.memo_no, r.pay_date) loop
      
        begin
          select m.name1
            into w_BankSummary.NAME1
            from loan_mas@emidb m
           where m.loc_code = idx.loc_code
             and m.loan_code = idx.loan_code;
        exception
          when others then
            w_BankSummary.NAME1 := '*';
        end;
        w_BankSummary.Error_message := idx.actual_error;
        w_BankSummary.BANK          := idx.bank;
        w_BankSummary.BK_DESC       := idx.bk_desc;
        w_BankSummary.P_TYPE        := idx.type;
        w_BankSummary.TYPE_NAME     := idx.type_name;
        w_BankSummary.PRODUCT       := idx.product;
        w_BankSummary.PRODUCT_NAME  := idx.PRODUCT_NAME;
      
        w_BankSummary.LOAN_CODE := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO   := idx.MEMO_NO;
        w_BankSummary.PAY_DATE  := idx.PAY_DATE;
        w_BankSummary.PAY_AMT   := idx.PAY_AMT;
        w_BankSummary.PURPOSE   := idx.PURPOSE;
        w_BankSummary.IDCP      := idx.IDCP;
      
        pipe row(w_BankSummary);
      
      end loop;
    elsif p_nature = 'OCR' then
      for idx in (select r.bank,
                         (select k.BK_DESC
                            from lms_bank k
                           where k.bk_code = r.bank) BK_DESC,
                         ln_type_bk Type,
                         ACTUAL_ERROR,
                         decode(ln_type_bk,
                                '1',
                                'Single',
                                '2',
                                'Group',
                                'Flat') Type_name,
                         loan_product Product,
                         decode(loan_product,
                                '1',
                                'Nagarbondhu',
                                '2',
                                'Probashbondhu',
                                '3',
                                'Pallima',
                                '4',
                                'Abason Unnoyon',
                                '5',
                                'Abason Meramot',
                                '6',
                                'Flat Registration Reen',
                                '7',
                                'Krishok Abasan Reen',
                                '8',
                                'Govt. Loan',
                                '9',
                                'Housing Equipment Loan',
                                'Zero Equity House Loan') Product_name,
                         loan_acc,
                         decode(actual_loc_code,
                                '',
                                loc_code,
                                actual_loc_code) loc_code,
                         ln_type_bk || r.loan_acc || r.loan_cat || '0' ||
                         r.loan_product loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from tmp_receipt@ocrdb r
                   where decode(actual_loc_code,
                                '',
                                loc_code,
                                actual_loc_code) = p_branch_code
                     and r.pay_date between p_from_date and p_to_date
                     and r.ln_type_bk = p_type
                     and r.loan_product = p_product
                     and r.bank like p_bank
                   order by r.bank, r.memo_no, r.pay_date) loop
      
        begin
          select m.name1
            into w_BankSummary.NAME1
            from loan_mas@ocrdb m
           where m.loc_code = idx.loc_code
             and m.loan_code = idx.loan_code;
        exception
          when others then
            w_BankSummary.NAME1 := '*';
        end;
        w_BankSummary.Error_message := idx.ACTUAL_ERROR;
        w_BankSummary.BANK          := idx.bank;
        w_BankSummary.BK_DESC       := idx.bk_desc;
        w_BankSummary.P_TYPE        := idx.type;
        w_BankSummary.TYPE_NAME     := idx.type_name;
        w_BankSummary.PRODUCT       := idx.product;
        w_BankSummary.PRODUCT_NAME  := idx.PRODUCT_NAME;
      
        w_BankSummary.LOAN_CODE := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO   := idx.MEMO_NO;
        w_BankSummary.PAY_DATE  := idx.PAY_DATE;
        w_BankSummary.PAY_AMT   := idx.PAY_AMT;
        w_BankSummary.PURPOSE   := idx.PURPOSE;
        w_BankSummary.IDCP      := idx.IDCP;
      
        pipe row(w_BankSummary);
      
      end loop;
    elsif p_nature = 'ISF' then
      for idx in (select r.bank,
                         (select k.BK_DESC
                            from lms_bank k
                           where k.bk_code = r.bank) BK_DESC,
                         ln_type_bk Type,
                         ACTUAL_ERROR,
                         decode(ln_type_bk,
                                '1',
                                'Single',
                                '2',
                                'Group',
                                'Flat') Type_name,
                         loan_product Product,
                         decode(loan_product,
                                '1',
                                'Nagarbondhu',
                                '2',
                                'Probashbondhu',
                                '3',
                                'Pallima',
                                '4',
                                'Abason Unnoyon',
                                '5',
                                'Abason Meramot',
                                '6',
                                'Flat Registration Reen',
                                '7',
                                'Krishok Abasan Reen',
                                '8',
                                'Govt. Loan',
                                '9',
                                'Housing Equipment Loan',
                                'Zero Equity House Loan') Product_name,
                         loan_acc,
                         decode(actual_loc_code,
                                '',
                                loc_code,
                                actual_loc_code) loc_code,
                         ln_type_bk || r.loan_acc || r.loan_cat || '0' ||
                         r.loan_product loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from tmp_receipt@isfdb r
                   where decode(actual_loc_code,
                                '',
                                loc_code,
                                actual_loc_code) = p_branch_code
                     and r.pay_date between p_from_date and p_to_date
                     and r.ln_type_bk = p_type
                     and r.loan_product = p_product
                     and r.bank like p_bank
                   order by r.bank, r.memo_no, r.pay_date) loop
      
        begin
          select m.name1
            into w_BankSummary.NAME1
            from loan_mas@isfdb m
           where m.loc_code = idx.loc_code
             and m.loan_code = idx.loan_code;
        exception
          when others then
            w_BankSummary.NAME1 := '*';
        end;
        w_BankSummary.Error_message := idx.actual_error;
        w_BankSummary.BANK          := idx.bank;
        w_BankSummary.BK_DESC       := idx.bk_desc;
        w_BankSummary.P_TYPE        := idx.type;
        w_BankSummary.TYPE_NAME     := idx.type_name;
        w_BankSummary.PRODUCT       := idx.product;
        w_BankSummary.PRODUCT_NAME  := idx.PRODUCT_NAME;
      
        w_BankSummary.LOAN_CODE := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO   := idx.MEMO_NO;
        w_BankSummary.PAY_DATE  := idx.PAY_DATE;
        w_BankSummary.PAY_AMT   := idx.PAY_AMT;
        w_BankSummary.PURPOSE   := idx.PURPOSE;
        w_BankSummary.IDCP      := idx.IDCP;
      
        pipe row(w_BankSummary);
      
      end loop;
    
    elsif p_nature = 'OLD' then
      for idx in (select r.bank,
                         (select k.BK_DESC
                            from lms_bank k
                           where k.bk_code = r.bank) BK_DESC,
                         ln_type_bk Type,
                         ACTUAL_ERROR,
                         decode(ln_type_bk, '1', 'General', '2', 'Multi') Type_name,
                         0 Product,
                         decode(0, '0', 'Deferred Loan', 'Govt Loan') Product_name,
                         loan_acc,
                         decode(actual_loc_code,
                                '',
                                loc_code,
                                actual_loc_code) loc_code,
                         ln_type_bk || r.loan_acc || r.loan_cat || '00' loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from tmp_receipt@olddb r
                   where decode(actual_loc_code,
                                '',
                                loc_code,
                                actual_loc_code) = p_branch_code
                     and r.pay_date between p_from_date and p_to_date
                     and r.ln_type_bk = p_type
                     and r.bank like p_bank
                   order by r.bank, r.memo_no, r.pay_date) loop
      
        begin
          select m.name1
            into w_BankSummary.NAME1
            from loan_mas@olddb m
           where m.loc_code = idx.loc_code
             and m.loan_code = idx.loan_code;
        exception
          when others then
            w_BankSummary.NAME1 := '*';
        end;
        w_BankSummary.Error_message := idx.actual_error;
        w_BankSummary.BANK          := idx.bank;
        w_BankSummary.BK_DESC       := idx.bk_desc;
        w_BankSummary.P_TYPE        := idx.type;
        w_BankSummary.TYPE_NAME     := idx.type_name;
        w_BankSummary.PRODUCT       := idx.product;
        w_BankSummary.PRODUCT_NAME  := idx.PRODUCT_NAME;
      
        w_BankSummary.LOAN_CODE := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO   := idx.MEMO_NO;
        w_BankSummary.PAY_DATE  := idx.PAY_DATE;
        w_BankSummary.PAY_AMT   := idx.PAY_AMT;
        w_BankSummary.PURPOSE   := idx.PURPOSE;
        w_BankSummary.IDCP      := idx.IDCP;
      
        pipe row(w_BankSummary);
      
      end loop;
    
    elsif p_nature = 'GOV' then
      for idx in (select r.bank,
                         (select k.BK_DESC
                            from bank@govdb k
                           where k.bk_code = r.bank) BK_DESC,
                         ln_type_bk Type,
                         ACTUAL_ERROR,
                         decode(ln_type_bk,
                                '1',
                                'Single',
                                '2',
                                'Group',
                                '3',
                                'Flat') Type_name,
                         0 Product,
                         decode('8', '0', 'Deferred Loan', 'Govt Loan') Product_name,
                         loan_acc,
                         r.loc_code,
                         ln_type_bk || r.loan_acc || r.loan_cat || '08' loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from tmp_receipt@govdb r
                   where r.loc_code = p_branch_code
                     and r.pay_date between p_from_date and p_to_date
                     and r.ln_type_bk = p_type
                     and r.bank like p_bank
                   order by r.bank, r.memo_no, r.pay_date) loop
      
        begin
          select m.name1
            into w_BankSummary.NAME1
            from loan_mas@govdb m
           where m.loc_code = idx.loc_code
             and m.loan_code = idx.loan_code;
        exception
          when others then
            w_BankSummary.NAME1 := '*';
        end;
        w_BankSummary.Error_message := idx.actual_error;
        w_BankSummary.BANK          := idx.bank;
        w_BankSummary.BK_DESC       := idx.bk_desc;
        w_BankSummary.P_TYPE        := idx.type;
        w_BankSummary.TYPE_NAME     := idx.type_name;
        w_BankSummary.PRODUCT       := idx.product;
        w_BankSummary.PRODUCT_NAME  := idx.PRODUCT_NAME;
      
        w_BankSummary.LOAN_CODE := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO   := idx.MEMO_NO;
        w_BankSummary.PAY_DATE  := idx.PAY_DATE;
        w_BankSummary.PAY_AMT   := idx.PAY_AMT;
        w_BankSummary.PURPOSE   := idx.PURPOSE;
        w_BankSummary.IDCP      := idx.IDCP;
      
        pipe row(w_BankSummary);
      
      end loop;
    end if;
  
  end fn_get_memoList;
  function fn_get_bank_summary(p_branch_code in varchar2,
                               p_product     in varchar2,
                               p_type        in varchar2,
                               p_nature      in varchar2,
                               p_from_date   in date,
                               p_to_date     in date,
                               p_bank        in varchar2)
    return v_BankSummary
    pipelined is
    w_BankSummary BankSummary;
  begin
    w_BankSummary.Branch_code := p_branch_code;
    select m.brn_name
      into w_BankSummary.Branch_name
      from prms_mbranch m
     where m.brn_code = p_branch_code;
  
    if p_nature = 'EMI' then
      for idx in (select r.bank,
                         (select k.BK_DESC
                            from lms_bank k
                           where k.bk_code = r.bank) BK_DESC,
                         substr(r.loan_code, 1, 1) Type,
                         decode(substr(r.loan_code, 1, 1),
                                '1',
                                'Single',
                                '2',
                                'Group',
                                'Flat') Type_name,
                         substr(r.loan_code, 13, 1) Product,
                         decode(substr(r.loan_code, 13, 1),
                                '1',
                                'Nagarbondhu',
                                '2',
                                'Probashbondhu',
                                '3',
                                'Pallima',
                                '4',
                                'Abason Unnoyon',
                                '5',
                                'Abason Meramot',
                                '6',
                                'Flat Registration Reen',
                                '7',
                                'Krishok Abasan Reen',
                                '8',
                                'Govt. Loan',
                                '9',
                                'Housing Equipment Loan',
                                'Zero Equity House Loan') Product_name,
                         substr(r.loan_code, 2, 8) Loan_acc,
                         m.name1,
                         r.loc_code,
                         r.loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from receipt@emidb r
                    join loan_mas@emidb m
                      on (r.loc_code = m.loc_code and
                         m.loan_code = r.loan_code)
                   where r.loc_code = p_branch_code
                     and r.pay_date between p_from_date and p_to_date
                     and substr(r.loan_code, 1, 1) = p_type
                     and substr(r.loan_code, 13, 1) = p_product
                     and r.bank like p_bank
                   order by r.bank, r.loan_code, r.memo_no, r.pay_date) loop
      
        w_BankSummary.BANK         := idx.bank;
        w_BankSummary.BK_DESC      := idx.bk_desc;
        w_BankSummary.P_TYPE       := idx.type;
        w_BankSummary.TYPE_NAME    := idx.type_name;
        w_BankSummary.PRODUCT      := idx.product;
        w_BankSummary.PRODUCT_NAME := idx.PRODUCT_NAME;
        w_BankSummary.NAME1        := idx.NAME1;
        w_BankSummary.LOAN_CODE    := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO      := idx.MEMO_NO;
        w_BankSummary.PAY_DATE     := idx.PAY_DATE;
        w_BankSummary.PAY_AMT      := idx.PAY_AMT;
        w_BankSummary.PURPOSE      := idx.PURPOSE;
        w_BankSummary.IDCP         := idx.IDCP;
      
        pipe row(w_BankSummary);
      
      end loop;
    elsif p_nature = 'OCR' then
      for idx in (select r.bank,
                         (select k.BK_DESC
                            from lms_bank k
                           where k.bk_code = r.bank) BK_DESC,
                         substr(r.loan_code, 1, 1) Type,
                         decode(substr(r.loan_code, 1, 1),
                                '1',
                                'Single',
                                '2',
                                'Group',
                                'Flat') Type_name,
                         substr(r.loan_code, 13, 1) Product,
                         decode(substr(r.loan_code, 13, 1),
                                '1',
                                'Nagarbondhu',
                                '2',
                                'Probashbondhu',
                                '3',
                                'Pallima',
                                '4',
                                'Abason Unnoyon',
                                '5',
                                'Abason Meramot',
                                '6',
                                'Flat Registration Reen',
                                '7',
                                'Krishok Abasan Reen',
                                '8',
                                'Govt. Loan',
                                '9',
                                'Housing Equipment Loan',
                                'Zero Equity House Loan') Product_name,
                         substr(r.loan_code, 2, 8) Loan_acc,
                         m.name1,
                         r.loc_code,
                         r.loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from receipt@ocrdb r
                    join loan_mas@ocrdb m
                      on (r.loc_code = m.loc_code and
                         m.loan_code = r.loan_code)
                   where r.loc_code = p_branch_code
                     and r.pay_date between p_from_date and p_to_date
                     and substr(r.loan_code, 1, 1) = p_type
                     and substr(r.loan_code, 13, 1) = p_product
                     and r.bank like p_bank
                   order by r.bank, r.loan_code, r.memo_no, r.pay_date) loop
      
        w_BankSummary.BANK         := idx.bank;
        w_BankSummary.BK_DESC      := idx.bk_desc;
        w_BankSummary.P_TYPE       := idx.type;
        w_BankSummary.TYPE_NAME    := idx.type_name;
        w_BankSummary.PRODUCT      := idx.product;
        w_BankSummary.PRODUCT_NAME := idx.PRODUCT_NAME;
        w_BankSummary.NAME1        := idx.NAME1;
        w_BankSummary.LOAN_CODE    := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO      := idx.MEMO_NO;
        w_BankSummary.PAY_DATE     := idx.PAY_DATE;
        w_BankSummary.PAY_AMT      := idx.PAY_AMT;
        w_BankSummary.PURPOSE      := idx.PURPOSE;
        w_BankSummary.IDCP         := idx.IDCP;
      
        pipe row(w_BankSummary);
      
      end loop;
    
    elsif p_nature = 'MON' then
      for idx in (select r.bank,
                         (select k.BK_DESC
                            from lms_bank k
                           where k.bk_code = r.bank) BK_DESC,
                         substr(r.loan_code, 1, 1) Type,
                         decode(substr(r.loan_code, 1, 1),
                                '1',
                                'Single',
                                '2',
                                'Group',
                                'Flat') Type_name,
                         substr(r.loan_code, 12, 2) Product,
                         decode(substr(m.loan_code, 12, 2),
                                
                                '31',
                                'Probashbondhu (Monzil)',
                                '32',
                                'Pallima (Monzil)',
                                '33',
                                'Abason Unnoyon (Monzil)',
                                '34',
                                'Abason Meramot (Monzil)',
                                '36',
                                'Krishok Abasan Reen (Monzil)') Product_name,
                         substr(r.loan_code, 2, 8) Loan_acc,
                         m.name1,
                         r.loc_code,
                         r.loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from receipt r
                    join loan_mas m
                      on (r.loc_code = m.loc_code and
                         m.loan_code = r.loan_code)
                   where r.loc_code = p_branch_code
                     and r.pay_date between p_from_date and p_to_date
                     and substr(r.loan_code, 1, 1) = p_type
                     and substr(r.loan_code, 12, 2) = p_product
                     and r.bank like p_bank
                   order by r.bank, r.loan_code, r.memo_no, r.pay_date) loop
      
        w_BankSummary.BANK         := idx.bank;
        w_BankSummary.BK_DESC      := idx.bk_desc;
        w_BankSummary.P_TYPE       := idx.type;
        w_BankSummary.TYPE_NAME    := idx.type_name;
        w_BankSummary.PRODUCT      := idx.product;
        w_BankSummary.PRODUCT_NAME := idx.PRODUCT_NAME;
        w_BankSummary.NAME1        := idx.NAME1;
        w_BankSummary.LOAN_CODE    := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO      := idx.MEMO_NO;
        w_BankSummary.PAY_DATE     := idx.PAY_DATE;
        w_BankSummary.PAY_AMT      := idx.PAY_AMT;
        w_BankSummary.PURPOSE      := idx.PURPOSE;
        w_BankSummary.IDCP         := idx.IDCP;
      
        pipe row(w_BankSummary);
      
      end loop;
    
    elsif p_nature = 'ISF' then
      for idx in (select r.bank,
                         (select k.BK_DESC
                            from lms_bank k
                           where k.bk_code = r.bank) BK_DESC,
                         substr(r.loan_code, 1, 1) Type,
                         decode(substr(r.loan_code, 1, 1),
                                '1',
                                'Single',
                                '2',
                                'Group',
                                'Flat') Type_name,
                         substr(r.loan_code, 13, 1) Product,
                         decode(substr(r.loan_code, 13, 1),
                                '1',
                                'Nagarbondhu',
                                '2',
                                'Probashbondhu',
                                '3',
                                'Pallima',
                                '4',
                                'Abason Unnoyon',
                                '5',
                                'Abason Meramot',
                                '6',
                                'Flat Registration Reen',
                                '7',
                                'Krishok Abasan Reen',
                                '8',
                                'Govt. Loan',
                                '9',
                                'Housing Equipment Loan',
                                'Zero Equity House Loan') Product_name,
                         substr(r.loan_code, 2, 8) Loan_acc,
                         m.name1,
                         r.loc_code,
                         r.loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from receipt@isfdb r
                    join loan_mas@isfdb m
                      on (r.loc_code = m.loc_code and
                         m.loan_code = r.loan_code)
                   where r.loc_code = p_branch_code
                     and r.pay_date between p_from_date and p_to_date
                     and substr(r.loan_code, 1, 1) = p_type
                     and substr(r.loan_code, 13, 1) = p_product
                     and r.bank like p_bank
                   order by r.bank, r.loan_code, r.memo_no, r.pay_date) loop
      
        w_BankSummary.BANK         := idx.bank;
        w_BankSummary.BK_DESC      := idx.bk_desc;
        w_BankSummary.P_TYPE       := idx.type;
        w_BankSummary.TYPE_NAME    := idx.type_name;
        w_BankSummary.PRODUCT      := idx.product;
        w_BankSummary.PRODUCT_NAME := idx.PRODUCT_NAME;
        w_BankSummary.NAME1        := idx.NAME1;
        w_BankSummary.LOAN_CODE    := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO      := idx.MEMO_NO;
        w_BankSummary.PAY_DATE     := idx.PAY_DATE;
        w_BankSummary.PAY_AMT      := idx.PAY_AMT;
        w_BankSummary.PURPOSE      := idx.PURPOSE;
        w_BankSummary.IDCP         := idx.IDCP;
      
        pipe row(w_BankSummary);
      
      end loop;
    
    elsif p_nature = 'OLD' then
      for idx in (select r.bank,
                         (select k.BK_DESC
                            from lms_bank k
                           where k.bk_code = r.bank) BK_DESC,
                         substr(r.loan_code, 1, 1) Type,
                         decode(substr(r.loan_code, 1, 1),
                                '1',
                                'General',
                                '2',
                                'Multi',
                                'Flat') Type_name,
                         substr(r.loan_code, 13, 1) Product,
                         decode(substr(r.loan_code, 13, 1),
                                '1',
                                'Nagarbondhu',
                                '2',
                                'Probashbondhu',
                                '3',
                                'Pallima',
                                '4',
                                'Abason Unnoyon',
                                '5',
                                'Abason Meramot',
                                '6',
                                'Flat Registration Reen',
                                '7',
                                'Krishok Abasan Reen',
                                '8',
                                'Govt. Loan',
                                '9',
                                'Housing Equipment Loan',
                                'Defered Loa') Product_name,
                         substr(r.loan_code, 2, 8) Loan_acc,
                         m.name1,
                         r.loc_code,
                         r.loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from receipt@olddb r
                    join loan_mas@olddb m
                      on (r.loc_code = m.loc_code and
                         m.loan_code = r.loan_code)
                   where r.loc_code = p_branch_code
                     and r.pay_date between p_from_date and p_to_date
                     and substr(r.loan_code, 1, 1) = p_type
                     and substr(r.loan_code, 13, 1) = p_product
                     and r.bank like p_bank
                   order by r.bank, r.loan_code, r.memo_no, r.pay_date) loop
      
        w_BankSummary.BANK         := idx.bank;
        w_BankSummary.BK_DESC      := idx.bk_desc;
        w_BankSummary.P_TYPE       := idx.type;
        w_BankSummary.TYPE_NAME    := idx.type_name;
        w_BankSummary.PRODUCT      := idx.product;
        w_BankSummary.PRODUCT_NAME := idx.PRODUCT_NAME;
        w_BankSummary.NAME1        := idx.NAME1;
        w_BankSummary.LOAN_CODE    := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO      := idx.MEMO_NO;
        w_BankSummary.PAY_DATE     := idx.PAY_DATE;
        w_BankSummary.PAY_AMT      := idx.PAY_AMT;
        w_BankSummary.PURPOSE      := idx.PURPOSE;
        w_BankSummary.IDCP         := idx.IDCP;
      
        pipe row(w_BankSummary);
      
      end loop;
    
    elsif p_nature = 'GOV' then
      for idx in (select r.bank,
                         (select k.BK_DESC
                            from bank@govdb k
                           where k.bk_code = r.bank) BK_DESC,
                         substr(r.loan_code, 1, 1) Type,
                         decode(substr(r.loan_code, 1, 1),
                                '1',
                                'Single',
                                '2',
                                'Group',
                                'Flat') Type_name,
                         substr(r.loan_code, 13, 1) Product,
                         decode(substr(r.loan_code, 13, 1),
                                '1',
                                'Nagarbondhu',
                                '2',
                                'Probashbondhu',
                                '3',
                                'Pallima',
                                '4',
                                'Abason Unnoyon',
                                '5',
                                'Abason Meramot',
                                '6',
                                'Flat Registration Reen',
                                '7',
                                'Krishok Abasan Reen',
                                '8',
                                'Govt. Loan',
                                '9',
                                'Housing Equipment Loan',
                                'Zero Equity House Loan') Product_name,
                         substr(r.loan_code, 2, 8) Loan_acc,
                         m.name1,
                         r.loc_code,
                         r.loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from receipt@govdb r
                    join loan_mas@govdb m
                      on (r.loc_code = m.loc_code and
                         m.loan_code = r.loan_code)
                   where r.loc_code = p_branch_code
                     and r.pay_date between p_from_date and p_to_date
                     and substr(r.loan_code, 1, 1) = p_type
                     and substr(r.loan_code, 13, 1) = p_product
                     and r.bank like p_bank
                   order by r.bank, r.loan_code, r.memo_no, r.pay_date) loop
      
        w_BankSummary.BANK         := idx.bank;
        w_BankSummary.BK_DESC      := idx.bk_desc;
        w_BankSummary.P_TYPE       := idx.type;
        w_BankSummary.TYPE_NAME    := idx.type_name;
        w_BankSummary.PRODUCT      := idx.product;
        w_BankSummary.PRODUCT_NAME := idx.PRODUCT_NAME;
        w_BankSummary.NAME1        := idx.NAME1;
        w_BankSummary.LOAN_CODE    := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO      := idx.MEMO_NO;
        w_BankSummary.PAY_DATE     := idx.PAY_DATE;
        w_BankSummary.PAY_AMT      := idx.PAY_AMT;
        w_BankSummary.PURPOSE      := idx.PURPOSE;
        w_BankSummary.IDCP         := idx.IDCP;
      
        pipe row(w_BankSummary);
      
      end loop;
    end if;
  
  end fn_get_bank_summary;

  function fn_get_bank_summary_outGoingV0(p_branch_code in varchar2,
                                          p_product     in varchar2,
                                          p_type        in varchar2,
                                          p_nature      in varchar2,
                                          p_from_date   in date,
                                          p_to_date     in date,
                                          p_bank        in varchar2)
    return v_BankSummary
    pipelined is
    w_BankSummary BankSummary;
  begin
    select decode(p_product,
                  '0',
                  'Deffered Loan',
                  '1',
                  'Nagarbondhu',
                  '2',
                  'Probashbondhu',
                  '3',
                  'Pallima',
                  '4',
                  'Abason Unnoyon',
                  '5',
                  'Abason Meramot',
                  '6',
                  'Flat Registration Reen',
                  '7',
                  'Krishok Abasan Reen',
                  '8',
                  'Govt. Loan',
                  '9',
                  'Housing Equipment Loan',
                  'Zero Equity House Loan') || ' (' || p_product || ')'
      into w_BankSummary.PRODUCT_NAME
      from dual;
  
    if p_product = '0' then
      select decode(p_type, '1', 'General', '2', 'Multi')
        into w_BankSummary.TYPE_NAME
        from dual;
    else
      select decode(p_type, '1', 'Single', '2', 'Group', '3', 'Flat')
        into w_BankSummary.TYPE_NAME
        from dual;
    end if;
  
    w_BankSummary.PRODUCT := p_product;
    w_BankSummary.P_TYPE  := p_type;
  
    if p_nature = 'OLD' then
      for idx in (select r.bank,
                         (select kk.BK_DESC
                            from lms_bank kk
                           where kk.bk_code = r.bank) BK_DESC,
                         m.name1,
                         r.loc_code,
                         r.loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from receipt@olddb r
                    join loan_mas@olddb m
                      on (r.loc_code = m.loc_code and
                         m.loan_code = r.loan_code)
                   where r.bank in (select kk.bk_code
                                      from lms_bank kk
                                     where kk.loc_code = p_branch_code
                                       and kk.PHY_LOG_FLAG = 'P')
                     and r.pay_date between p_from_date and p_to_date
                     and substr(m.loan_code, 13, 1) = p_product
                     and substr(m.loan_code, 1, 1) = p_type
                     and r.bank like p_bank
                  
                   order by r.bank, r.loc_code, r.pay_date) loop
        w_BankSummary.Branch_code := idx.loc_code;
        select m.brn_name
          into w_BankSummary.Branch_name
          from prms_mbranch m
         where m.brn_code = idx.loc_code;
        w_BankSummary.BANK      := idx.bank;
        w_BankSummary.BK_DESC   := idx.bk_desc;
        w_BankSummary.NAME1     := idx.NAME1;
        w_BankSummary.LOAN_CODE := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO   := idx.MEMO_NO;
        w_BankSummary.PAY_DATE  := idx.PAY_DATE;
        w_BankSummary.PAY_AMT   := idx.PAY_AMT;
        w_BankSummary.PURPOSE   := idx.PURPOSE;
        w_BankSummary.IDCP      := idx.IDCP;
      
        pipe row(w_BankSummary);
      
      end loop;
    elsif p_nature = 'EMI' then
      for idx in (select r.bank,
                         (select kk.BK_DESC
                            from lms_bank kk
                           where kk.bk_code = r.bank) BK_DESC,
                         m.name1,
                         r.loc_code,
                         r.loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from receipt@emidb r
                    join loan_mas@emidb m
                      on (r.loc_code = m.loc_code and
                         m.loan_code = r.loan_code)
                   where r.bank in (select kk.bk_code
                                      from lms_bank kk
                                     where kk.loc_code = p_branch_code
                                       and kk.PHY_LOG_FLAG = 'P')
                     and r.pay_date between p_from_date and p_to_date
                     and substr(m.loan_code, 13, 1) = p_product
                     and substr(m.loan_code, 1, 1) = p_type
                     and r.bank like p_bank
                  
                   order by r.bank, r.loc_code, r.pay_date) loop
        w_BankSummary.Branch_code := idx.loc_code;
        select m.brn_name
          into w_BankSummary.Branch_name
          from prms_mbranch m
         where m.brn_code = idx.loc_code;
        w_BankSummary.BANK      := idx.bank;
        w_BankSummary.BK_DESC   := idx.bk_desc;
        w_BankSummary.NAME1     := idx.NAME1;
        w_BankSummary.LOAN_CODE := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO   := idx.MEMO_NO;
        w_BankSummary.PAY_DATE  := idx.PAY_DATE;
        w_BankSummary.PAY_AMT   := idx.PAY_AMT;
        w_BankSummary.PURPOSE   := idx.PURPOSE;
        w_BankSummary.IDCP      := idx.IDCP;
      
        pipe row(w_BankSummary);
      
      end loop;
    
    elsif p_nature = 'ISF' then
      for idx in (select r.bank,
                         (select kk.BK_DESC
                            from lms_bank kk
                           where kk.bk_code = r.bank) BK_DESC,
                         m.name1,
                         r.loc_code,
                         r.loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from receipt@isfdb r
                    join loan_mas@isfdb m
                      on (r.loc_code = m.loc_code and
                         m.loan_code = r.loan_code)
                   where r.bank in (select kk.bk_code
                                      from lms_bank kk
                                     where kk.loc_code = p_branch_code
                                       and kk.PHY_LOG_FLAG = 'P')
                     and r.pay_date between p_from_date and p_to_date
                     and substr(m.loan_code, 13, 1) = p_product
                     and substr(m.loan_code, 1, 1) = p_type
                     and r.bank like p_bank
                  
                   order by r.bank, r.loc_code, r.pay_date) loop
        w_BankSummary.Branch_code := idx.loc_code;
        select m.brn_name
          into w_BankSummary.Branch_name
          from prms_mbranch m
         where m.brn_code = idx.loc_code;
        w_BankSummary.BANK      := idx.bank;
        w_BankSummary.BK_DESC   := idx.bk_desc;
        w_BankSummary.NAME1     := idx.NAME1;
        w_BankSummary.LOAN_CODE := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO   := idx.MEMO_NO;
        w_BankSummary.PAY_DATE  := idx.PAY_DATE;
        w_BankSummary.PAY_AMT   := idx.PAY_AMT;
        w_BankSummary.PURPOSE   := idx.PURPOSE;
        w_BankSummary.IDCP      := idx.IDCP;
      
        pipe row(w_BankSummary);
      
      end loop;
    elsif p_nature = 'OCR' then
      for idx in (select r.bank,
                         (select kk.BK_DESC
                            from lms_bank kk
                           where kk.bk_code = r.bank) BK_DESC,
                         m.name1,
                         r.loc_code,
                         r.loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from receipt@ocrdb r
                    join loan_mas@ocrdb m
                      on (r.loc_code = m.loc_code and
                         m.loan_code = r.loan_code)
                   where r.bank in (select kk.bk_code
                                      from lms_bank kk
                                     where kk.loc_code = p_branch_code
                                       and kk.PHY_LOG_FLAG = 'P')
                     and r.pay_date between p_from_date and p_to_date
                     and r.bank like p_bank
                     and substr(m.loan_code, 13, 1) = p_product
                     and substr(m.loan_code, 1, 1) = p_type
                   order by r.bank, r.loc_code, r.pay_date) loop
        w_BankSummary.Branch_code := idx.loc_code;
        select m.brn_name
          into w_BankSummary.Branch_name
          from prms_mbranch m
         where m.brn_code = idx.loc_code;
        w_BankSummary.BANK      := idx.bank;
        w_BankSummary.BK_DESC   := idx.bk_desc;
        w_BankSummary.NAME1     := idx.NAME1;
        w_BankSummary.LOAN_CODE := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO   := idx.MEMO_NO;
        w_BankSummary.PAY_DATE  := idx.PAY_DATE;
        w_BankSummary.PAY_AMT   := idx.PAY_AMT;
        w_BankSummary.PURPOSE   := idx.PURPOSE;
        w_BankSummary.IDCP      := idx.IDCP;
      
        pipe row(w_BankSummary);
      
      end loop;
    elsif p_nature = 'GOV' then
      for idx in (select r.bank,
                         (select kk.BK_DESC
                            from bank@govdb kk
                           where kk.bk_code = r.bank) BK_DESC,
                         m.name1,
                         r.loc_code,
                         r.loan_code,
                         r.memo_no,
                         r.pay_date,
                         r.pay_amt,
                         r.purpose,
                         r.IDCP
                    from receipt@govdb r
                    join loan_mas@govdb m
                      on (r.loc_code = m.loc_code and
                         m.loan_code = r.loan_code)
                   where r.bank in (select kk.bk_code
                                      from bank@govdb kk
                                     where kk.loc_code = p_branch_code
                                       and kk.PHY_LOG_FLAG = 'P')
                     and r.pay_date between p_from_date and p_to_date
                     and r.bank like p_bank
                     and substr(m.loan_code, 13, 1) = p_product
                     and substr(m.loan_code, 1, 1) = p_type
                   order by r.bank, r.loc_code, r.pay_date) loop
        w_BankSummary.Branch_code := idx.loc_code;
        select m.brn_name
          into w_BankSummary.Branch_name
          from prms_mbranch m
         where m.brn_code = idx.loc_code;
        w_BankSummary.BANK      := idx.bank;
        w_BankSummary.BK_DESC   := idx.bk_desc;
        w_BankSummary.NAME1     := idx.NAME1;
        w_BankSummary.LOAN_CODE := idx.LOAN_CODE;
        w_BankSummary.MEMO_NO   := idx.MEMO_NO;
        w_BankSummary.PAY_DATE  := idx.PAY_DATE;
        w_BankSummary.PAY_AMT   := idx.PAY_AMT;
        w_BankSummary.PURPOSE   := idx.PURPOSE;
        w_BankSummary.IDCP      := idx.IDCP;
      
        pipe row(w_BankSummary);
      
      end loop;
    
    end if;
  end fn_get_bank_summary_outGoingV0;

  function fn_get_bank_summary_outGoing(p_branch_code in varchar2,
                                        p_from_date   in date,
                                        p_to_date     in date,
                                        p_bank        in varchar2)
    return v_BankSummary
    pipelined is
    w_BankSummary BankSummary;
  begin
  
    for idx in (select r.bank,
                       (select kk.BK_DESC
                          from lms_bank kk
                         where kk.bk_code = r.bank) BK_DESC,
                       m.name1,
                       r.loc_code,
                       r.loan_code,
                       r.memo_no,
                       r.pay_date,
                       r.pay_amt,
                       r.purpose,
                       r.IDCP
                  from receipt@olddb r
                  join loan_mas@olddb m
                    on (r.loc_code = m.loc_code and
                       m.loan_code = r.loan_code)
                 where r.bank in
                       (select kk.bk_code
                          from lms_bank kk
                         where kk.loc_code = p_branch_code)
                   and r.pay_date between p_from_date and p_to_date
                      
                   and r.bank like p_bank
                
                 order by r.bank, r.loc_code, r.pay_date) loop
      w_BankSummary.Branch_code := idx.loc_code;
      select m.brn_name
        into w_BankSummary.Branch_name
        from prms_mbranch m
       where m.brn_code = idx.loc_code;
      w_BankSummary.BANK      := idx.bank;
      w_BankSummary.BK_DESC   := idx.bk_desc;
      w_BankSummary.NAME1     := idx.NAME1;
      w_BankSummary.LOAN_CODE := idx.LOAN_CODE;
      w_BankSummary.MEMO_NO   := idx.MEMO_NO;
      w_BankSummary.PAY_DATE  := idx.PAY_DATE;
      w_BankSummary.PAY_AMT   := idx.PAY_AMT;
      w_BankSummary.PURPOSE   := idx.PURPOSE;
      w_BankSummary.IDCP      := idx.IDCP;
    
      pipe row(w_BankSummary);
    
    end loop;
  
    for idx in (select r.bank,
                       (select kk.BK_DESC
                          from lms_bank kk
                         where kk.bk_code = r.bank) BK_DESC,
                       m.name1,
                       r.loc_code,
                       r.loan_code,
                       r.memo_no,
                       r.pay_date,
                       r.pay_amt,
                       r.purpose,
                       r.IDCP
                  from receipt r
                  join loan_mas m
                    on (r.loc_code = m.loc_code and
                       m.loan_code = r.loan_code)
                 where r.bank in
                       (select kk.bk_code
                          from lms_bank kk
                         where kk.loc_code = p_branch_code)
                   and r.pay_date between p_from_date and p_to_date
                   and r.bank like p_bank
                
                 order by r.bank, r.loc_code, r.pay_date) loop
      w_BankSummary.Branch_code := idx.loc_code;
      select m.brn_name
        into w_BankSummary.Branch_name
        from prms_mbranch m
       where m.brn_code = idx.loc_code;
      w_BankSummary.BANK      := idx.bank;
      w_BankSummary.BK_DESC   := idx.bk_desc;
      w_BankSummary.NAME1     := idx.NAME1;
      w_BankSummary.LOAN_CODE := idx.LOAN_CODE;
      w_BankSummary.MEMO_NO   := idx.MEMO_NO;
      w_BankSummary.PAY_DATE  := idx.PAY_DATE;
      w_BankSummary.PAY_AMT   := idx.PAY_AMT;
      w_BankSummary.PURPOSE   := idx.PURPOSE;
      w_BankSummary.IDCP      := idx.IDCP;
    
      pipe row(w_BankSummary);
    
    end loop;
  
    for idx in (select r.bank,
                       (select kk.BK_DESC
                          from lms_bank kk
                         where kk.bk_code = r.bank) BK_DESC,
                       m.name1,
                       r.loc_code,
                       r.loan_code,
                       r.memo_no,
                       r.pay_date,
                       r.pay_amt,
                       r.purpose,
                       r.IDCP
                  from receipt@emidb r
                  join loan_mas@emidb m
                    on (r.loc_code = m.loc_code and
                       m.loan_code = r.loan_code)
                 where r.bank in
                       (select kk.bk_code
                          from lms_bank kk
                         where kk.loc_code = p_branch_code)
                   and r.pay_date between p_from_date and p_to_date
                   and r.bank like p_bank
                
                 order by r.bank, r.loc_code, r.pay_date) loop
      w_BankSummary.Branch_code := idx.loc_code;
      select m.brn_name
        into w_BankSummary.Branch_name
        from prms_mbranch m
       where m.brn_code = idx.loc_code;
      w_BankSummary.BANK      := idx.bank;
      w_BankSummary.BK_DESC   := idx.bk_desc;
      w_BankSummary.NAME1     := idx.NAME1;
      w_BankSummary.LOAN_CODE := idx.LOAN_CODE;
      w_BankSummary.MEMO_NO   := idx.MEMO_NO;
      w_BankSummary.PAY_DATE  := idx.PAY_DATE;
      w_BankSummary.PAY_AMT   := idx.PAY_AMT;
      w_BankSummary.PURPOSE   := idx.PURPOSE;
      w_BankSummary.IDCP      := idx.IDCP;
    
      pipe row(w_BankSummary);
    
    end loop;
    for idx in (select r.bank,
                       (select kk.BK_DESC
                          from lms_bank kk
                         where kk.bk_code = r.bank) BK_DESC,
                       m.name1,
                       r.loc_code,
                       r.loan_code,
                       r.memo_no,
                       r.pay_date,
                       r.pay_amt,
                       r.purpose,
                       r.IDCP
                  from receipt@isfdb r
                  join loan_mas@isfdb m
                    on (r.loc_code = m.loc_code and
                       m.loan_code = r.loan_code)
                 where r.bank in
                       (select kk.bk_code
                          from lms_bank kk
                         where kk.loc_code = p_branch_code)
                   and r.pay_date between p_from_date and p_to_date
                   and r.bank like p_bank
                
                 order by r.bank, r.loc_code, r.pay_date) loop
      w_BankSummary.Branch_code := idx.loc_code;
      select m.brn_name
        into w_BankSummary.Branch_name
        from prms_mbranch m
       where m.brn_code = idx.loc_code;
      w_BankSummary.BANK      := idx.bank;
      w_BankSummary.BK_DESC   := idx.bk_desc;
      w_BankSummary.NAME1     := idx.NAME1;
      w_BankSummary.LOAN_CODE := idx.LOAN_CODE;
      w_BankSummary.MEMO_NO   := idx.MEMO_NO;
      w_BankSummary.PAY_DATE  := idx.PAY_DATE;
      w_BankSummary.PAY_AMT   := idx.PAY_AMT;
      w_BankSummary.PURPOSE   := idx.PURPOSE;
      w_BankSummary.IDCP      := idx.IDCP;
    
      pipe row(w_BankSummary);
    
    end loop;
  
    for idx in (select r.bank,
                       (select kk.BK_DESC
                          from lms_bank kk
                         where kk.bk_code = r.bank) BK_DESC,
                       m.name1,
                       r.loc_code,
                       r.loan_code,
                       r.memo_no,
                       r.pay_date,
                       r.pay_amt,
                       r.purpose,
                       r.IDCP
                  from receipt@ocrdb r
                  join loan_mas@ocrdb m
                    on (r.loc_code = m.loc_code and
                       m.loan_code = r.loan_code)
                 where r.bank in
                       (select kk.bk_code
                          from lms_bank kk
                         where kk.loc_code = p_branch_code)
                   and r.pay_date between p_from_date and p_to_date
                   and r.bank like p_bank
                
                 order by r.bank, r.loc_code, r.pay_date) loop
      w_BankSummary.Branch_code := idx.loc_code;
      select m.brn_name
        into w_BankSummary.Branch_name
        from prms_mbranch m
       where m.brn_code = idx.loc_code;
      w_BankSummary.BANK      := idx.bank;
      w_BankSummary.BK_DESC   := idx.bk_desc;
      w_BankSummary.NAME1     := idx.NAME1;
      w_BankSummary.LOAN_CODE := idx.LOAN_CODE;
      w_BankSummary.MEMO_NO   := idx.MEMO_NO;
      w_BankSummary.PAY_DATE  := idx.PAY_DATE;
      w_BankSummary.PAY_AMT   := idx.PAY_AMT;
      w_BankSummary.PURPOSE   := idx.PURPOSE;
      w_BankSummary.IDCP      := idx.IDCP;
    
      pipe row(w_BankSummary);
    
    end loop;
  
    for idx in (select r.bank,
                       (select kk.BK_DESC
                          from bank@govdb kk
                         where kk.bk_code = r.bank) BK_DESC,
                       m.name1,
                       r.loc_code,
                       r.loan_code,
                       r.memo_no,
                       r.pay_date,
                       r.pay_amt,
                       r.purpose,
                       r.IDCP
                  from receipt@govdb r
                  join loan_mas@govdb m
                    on (r.loc_code = m.loc_code and
                       m.loan_code = r.loan_code)
                 where r.bank in
                       (select kk.bk_code
                          from bank@govdb kk
                         where kk.loc_code = p_branch_code)
                   and r.pay_date between p_from_date and p_to_date
                   and r.bank like p_bank
                
                 order by r.bank, r.loc_code, r.pay_date) loop
      w_BankSummary.Branch_code := idx.loc_code;
      select m.brn_name
        into w_BankSummary.Branch_name
        from prms_mbranch m
       where m.brn_code = idx.loc_code;
      w_BankSummary.BANK      := idx.bank;
      w_BankSummary.BK_DESC   := idx.bk_desc;
      w_BankSummary.NAME1     := idx.NAME1;
      w_BankSummary.LOAN_CODE := idx.LOAN_CODE;
      w_BankSummary.MEMO_NO   := idx.MEMO_NO;
      w_BankSummary.PAY_DATE  := idx.PAY_DATE;
      w_BankSummary.PAY_AMT   := idx.PAY_AMT;
      w_BankSummary.PURPOSE   := idx.PURPOSE;
      w_BankSummary.IDCP      := idx.IDCP;
    
      pipe row(w_BankSummary);
    
    end loop;
  end fn_get_bank_summary_outGoing;

  function fn_get_bank_suspense_summary(p_branch_code in varchar2,
                                        p_from_date   in date,
                                        p_to_date     in date,
                                        p_bank        in varchar2)
    return v_BankSuspense
    pipelined is
    w_BankSuspense BankSuspense;
  begin
  
    if p_branch_code = '%' then
      w_BankSuspense.Branch_name := 'For all Branch';
    else
      select m.brn_name
        into w_BankSuspense.Branch_name
        from prms_mbranch m
       where m.brn_code = p_branch_code;
    end if;
    w_BankSuspense.product_nature := 'EMI';
    for idx in (select r.loc_code,
                       BANK,
                       (select k.BK_DESC
                          from lms_bank k
                         where k.bk_code = r.bank) BK_DESC,
                       loan_type P_TYPE,
                       loan_product PRODUCT,
                       LOAN_ACC,
                       loan_cat,
                       MEMO_NO,
                       actual_error ERROR_MESSAGE,
                       PAY_DATE,
                       PAY_AMT,
                       PURPOSE,
                       IDCP
                  from tmp_receipt@emidb r
                 where purpose = 'M'
                   and r.loc_code like p_branch_code
                   and r.bank like p_bank
                   and r.actual_error in
                       ('Invalid Account Number',
                        'No Error and it is duplicate entry')
                   and r.pay_date between p_from_date and p_to_date) loop
      w_BankSuspense.loan_cat      := idx.loan_cat;
      w_BankSuspense.Branch_code   := idx.loc_code;
      w_BankSuspense.BANK          := idx.BANK;
      w_BankSuspense.BK_DESC       := idx.BK_DESC;
      w_BankSuspense.P_TYPE        := idx.P_TYPE;
      w_BankSuspense.PRODUCT       := idx.PRODUCT;
      w_BankSuspense.LOAN_ACC      := idx.LOAN_ACC;
      w_BankSuspense.MEMO_NO       := idx.MEMO_NO;
      w_BankSuspense.ERROR_MESSAGE := idx.ERROR_MESSAGE;
      w_BankSuspense.PAY_DATE      := idx.PAY_DATE;
      w_BankSuspense.PAY_AMT       := idx.PAY_AMT;
      w_BankSuspense.PURPOSE       := idx.PURPOSE;
      w_BankSuspense.IDCP          := idx.IDCP;
      pipe row(w_BankSuspense);
    end loop;
    w_BankSuspense.product_nature := 'ISF';
    for idx in (select r.loc_code,
                       BANK,
                       (select k.BK_DESC
                          from lms_bank k
                         where k.bk_code = r.bank) BK_DESC,
                       loan_type P_TYPE,
                       loan_product PRODUCT,
                       LOAN_ACC,
                       loan_cat,
                       MEMO_NO,
                       actual_error ERROR_MESSAGE,
                       PAY_DATE,
                       PAY_AMT,
                       PURPOSE,
                       IDCP
                  from tmp_receipt@isfdb r
                 where purpose = 'M'
                   and r.loc_code like p_branch_code
                   and r.bank like p_bank
                   and r.actual_error in
                       ('Invalid Account Number',
                        'No Error and it is duplicate entry')
                   and r.pay_date between p_from_date and p_to_date) loop
    
      w_BankSuspense.BANK          := idx.BANK;
      w_BankSuspense.Branch_code   := idx.loc_code;
      w_BankSuspense.BK_DESC       := idx.BK_DESC;
      w_BankSuspense.P_TYPE        := idx.P_TYPE;
      w_BankSuspense.PRODUCT       := idx.PRODUCT;
      w_BankSuspense.LOAN_ACC      := idx.LOAN_ACC;
      w_BankSuspense.MEMO_NO       := idx.MEMO_NO;
      w_BankSuspense.ERROR_MESSAGE := idx.ERROR_MESSAGE;
      w_BankSuspense.PAY_DATE      := idx.PAY_DATE;
      w_BankSuspense.PAY_AMT       := idx.PAY_AMT;
      w_BankSuspense.PURPOSE       := idx.PURPOSE;
      w_BankSuspense.IDCP          := idx.IDCP;
      w_BankSuspense.loan_cat      := idx.loan_cat;
      pipe row(w_BankSuspense);
    end loop;
  
    w_BankSuspense.product_nature := 'OCR';
    for idx in (select r.loc_code,
                       BANK,
                       (select k.BK_DESC
                          from lms_bank k
                         where k.bk_code = r.bank) BK_DESC,
                       loan_type P_TYPE,
                       loan_product PRODUCT,
                       LOAN_ACC,
                       loan_cat,
                       MEMO_NO,
                       actual_error ERROR_MESSAGE,
                       PAY_DATE,
                       PAY_AMT,
                       PURPOSE,
                       IDCP
                  from tmp_receipt@ocrdb r
                 where purpose = 'M'
                   and r.loc_code like p_branch_code
                   and r.bank like p_bank
                   and r.actual_error in
                       ('Invalid Account Number',
                        'No Error and it is duplicate entry')
                   and r.pay_date between p_from_date and p_to_date) loop
      w_BankSuspense.Branch_code   := idx.loc_code;
      w_BankSuspense.BANK          := idx.BANK;
      w_BankSuspense.BK_DESC       := idx.BK_DESC;
      w_BankSuspense.P_TYPE        := idx.P_TYPE;
      w_BankSuspense.PRODUCT       := idx.PRODUCT;
      w_BankSuspense.LOAN_ACC      := idx.LOAN_ACC;
      w_BankSuspense.MEMO_NO       := idx.MEMO_NO;
      w_BankSuspense.ERROR_MESSAGE := idx.ERROR_MESSAGE;
      w_BankSuspense.PAY_DATE      := idx.PAY_DATE;
      w_BankSuspense.PAY_AMT       := idx.PAY_AMT;
      w_BankSuspense.PURPOSE       := idx.PURPOSE;
      w_BankSuspense.IDCP          := idx.IDCP;
      w_BankSuspense.loan_cat      := idx.loan_cat;
      pipe row(w_BankSuspense);
    end loop;
  
    w_BankSuspense.product_nature := 'OLD';
    for idx in (select r.loc_code,
                       BANK,
                       (select k.BK_DESC
                          from lms_bank k
                         where k.bk_code = r.bank) BK_DESC,
                       loan_type P_TYPE,
                       0 PRODUCT,
                       LOAN_ACC,
                       loan_cat,
                       MEMO_NO,
                       actual_error ERROR_MESSAGE,
                       PAY_DATE,
                       PAY_AMT,
                       PURPOSE,
                       IDCP
                  from tmp_receipt@olddb r
                 where purpose = 'M'
                   and r.loc_code like p_branch_code
                   and r.bank like p_bank
                   and r.actual_error in
                       ('Invalid Account Number',
                        'No Error and it is duplicate entry')
                   and r.pay_date between p_from_date and p_to_date) loop
      w_BankSuspense.Branch_code   := idx.loc_code;
      w_BankSuspense.BANK          := idx.BANK;
      w_BankSuspense.BK_DESC       := idx.BK_DESC;
      w_BankSuspense.P_TYPE        := idx.P_TYPE;
      w_BankSuspense.PRODUCT       := idx.PRODUCT;
      w_BankSuspense.LOAN_ACC      := idx.LOAN_ACC;
      w_BankSuspense.MEMO_NO       := idx.MEMO_NO;
      w_BankSuspense.ERROR_MESSAGE := idx.ERROR_MESSAGE;
      w_BankSuspense.PAY_DATE      := idx.PAY_DATE;
      w_BankSuspense.PAY_AMT       := idx.PAY_AMT;
      w_BankSuspense.PURPOSE       := idx.PURPOSE;
      w_BankSuspense.IDCP          := idx.IDCP;
      w_BankSuspense.loan_cat      := idx.loan_cat;
      pipe row(w_BankSuspense);
    end loop;
  
    w_BankSuspense.product_nature := 'GOV';
    for idx in (select r.loc_code,
                       BANK,
                       (select k.BK_DESC
                          from lms_bank k
                         where k.bk_code = r.bank) BK_DESC,
                       loan_type P_TYPE,
                       8 PRODUCT,
                       LOAN_ACC,
                       loan_cat,
                       MEMO_NO,
                       actual_error ERROR_MESSAGE,
                       PAY_DATE,
                       PAY_AMT,
                       PURPOSE,
                       IDCP
                  from tmp_receipt@govdb r
                 where purpose = 'M'
                   and r.loc_code like p_branch_code
                   and r.bank like p_bank
                   and r.actual_error in
                       ('Invalid Account Number',
                        'No Error and it is duplicate entry')
                   and r.pay_date between p_from_date and p_to_date) loop
      w_BankSuspense.Branch_code   := idx.loc_code;
      w_BankSuspense.BANK          := idx.BANK;
      w_BankSuspense.BK_DESC       := idx.BK_DESC;
      w_BankSuspense.P_TYPE        := idx.P_TYPE;
      w_BankSuspense.PRODUCT       := idx.PRODUCT;
      w_BankSuspense.LOAN_ACC      := idx.LOAN_ACC;
      w_BankSuspense.MEMO_NO       := idx.MEMO_NO;
      w_BankSuspense.ERROR_MESSAGE := idx.ERROR_MESSAGE;
      w_BankSuspense.PAY_DATE      := idx.PAY_DATE;
      w_BankSuspense.PAY_AMT       := idx.PAY_AMT;
      w_BankSuspense.PURPOSE       := idx.PURPOSE;
      w_BankSuspense.IDCP          := idx.IDCP;
      w_BankSuspense.loan_cat      := idx.loan_cat;
      pipe row(w_BankSuspense);
    end loop;
  
  end fn_get_bank_suspense_summary;

  function fn_get_non_mortage return v_non_mortage
    PIPELINED is
  begin
    null;
    /*for idx in (select * from accountList) loop
    
      FOR ID1 IN (SELECT *
                    from loan_mas@govdb a
                   where a.loc_code = idx.loc_code
                     and a.loan_code like '%' || idx.loan_acc || '%') LOOP
        W_non_mortage.Branch_code := ID1.LOC_CODE;
        W_non_mortage.LOAN_CODE   := ID1.LOAN_CODE;
        W_non_mortage.NATURE      := 'GOV';
        PIPE ROW(W_non_mortage);
      END LOOP;
    
      FOR ID1 IN (SELECT *
                    from loan_mas@EMIDB a
                   where a.loc_code = idx.loc_code
                     and a.loan_code like '%' || idx.loan_acc || '%') LOOP
        W_non_mortage.Branch_code := ID1.LOC_CODE;
        W_non_mortage.LOAN_CODE   := ID1.LOAN_CODE;
        W_non_mortage.NATURE      := 'EMI';
        PIPE ROW(W_non_mortage);
      END LOOP;
    
    end loop;*/
  
  end fn_get_non_mortage;

  function fn_get_non_mortage_disburse return v_non_mortage_Disburse
    PIPELINED
  
   is
    w_non_mortage_Disburse non_mortage_Disburse;
  
  begin
  
    for idx in (SELECT * FROM TABLE(PKG_REPORT_LMS.fn_get_non_mortage)) loop
    
      w_non_mortage_Disburse.Branch_code := idx.branch_code;
      w_non_mortage_Disburse.LOAN_CODE   := idx.loan_code;
      w_non_mortage_Disburse.NATURE      := idx.nature;
    
      if idx.nature = 'EMI' then
      
        select m.name1
          into w_non_mortage_Disburse.name
          from loan_mas@emidb m
         where m.loc_code = idx.branch_code
           and m.loan_code = idx.loan_code;
      
        select count(*), sum(disb_amt)
          into w_non_mortage_Disburse.no_ofDisburse,
               w_non_mortage_Disburse.disburse_amt
          from (select disb_amt
                  from disburse@emidb m
                 where m.loc_code = idx.branch_code
                   and m.loan_code = idx.loan_code
                union
                select disb_amt
                  from disburse@emidb y
                 where y.loc_code = idx.branch_code
                   and y.loan_code = idx.loan_code);
      
      else
        select m.name1
          into w_non_mortage_Disburse.name
          from loan_mas@govdb m
         where m.loc_code = idx.branch_code
           and m.loan_code = idx.loan_code;
        select count(*), sum(disb_amt)
          into w_non_mortage_Disburse.no_ofDisburse,
               w_non_mortage_Disburse.disburse_amt
          from disburse@govdb m
         where m.loc_code = idx.branch_code
           and m.loan_code = idx.loan_code;
      
      end if;
      pipe row(w_non_mortage_Disburse);
    end loop;
  
  end fn_get_non_mortage_disburse;

  function fn_get_classification(p_finyear     in varchar2,
                                 p_report_type in varchar2)
    return v_classification
    pipelined is
    w_classification classification;
  begin
  
    if p_report_type = 'P' then
      for idx in (select LOC_CODE,
                         (select m.brn_name
                            from prms_mbranch m
                           where m.brn_code = LOC_CODE) branch_name,
                         sum(UC_BAL) UC_BAL,
                         sum(SS_BAL) SS_BAL,
                         sum(DF_BAL) DF_BAL,
                         sum(BD_BAL) BD_BAL,
                         nvl((select -1 * b.cur_bal
                            from as_glbalance b
                           where b.branch = LOC_CODE
                             and b.fin_year = p_finyear
                             and b.glcode = '330000000'),0) Abandone_property,
                         sum(SS_BAL + DF_BAL + BD_BAL) CL_BAL,
                         sum(BALANCE) BALANCE
                    from (select loc_code,
                                 case LN_CRITERIA
                                   when 'UC' then
                                    Balance
                                   else
                                    0
                                 end UC_BAL,
                                 case LN_CRITERIA
                                   when 'SS' then
                                    Balance
                                   else
                                    0
                                 end SS_BAL,
                                 case LN_CRITERIA
                                   when 'DF' then
                                    Balance
                                   else
                                    0
                                 end DF_BAL,
                                 case LN_CRITERIA
                                   when 'BD' then
                                    Balance
                                   else
                                    0
                                 end BD_BAL,
                                 
                                 case
                                   when LN_CRITERIA in ('SS', 'DF', 'BD') then
                                    0
                                   else
                                    Balance
                                 end CL_BAL,
                                 Balance
                            from (select loc_code,
                                         LN_CRITERIA,
                                         sum(CUM_PRIN_BAL + CUM_INT_BAL) Balance
                                    from tmp_rpt_bal@olddb b
                                   where b.fin_year = p_finyear
                                   group by loc_code, LN_CRITERIA
                                  union
                                  select loc_code,
                                         LN_CRITERIA,
                                         sum(CUM_PRIN_BAL + CUM_INT_BAL) Balance
                                    from tmp_rpt_bal@govdb b
                                   where b.fin_year = p_finyear
                                   group by loc_code, LN_CRITERIA
                                  union
                                  select loc_code,
                                         LN_CRITERIA,
                                         sum(CUM_PRIN_BAL + CUM_INT_BAL) Balance
                                    from tmp_rpt_bal@emidb b
                                   where b.fin_year = p_finyear
                                   group by loc_code, LN_CRITERIA
                                  union
                                  select loc_code,
                                         LN_CRITERIA,
                                         sum(CUM_PRIN_BAL + CUM_INT_BAL) Balance
                                    from tmp_rpt_bal@isfdb b
                                   where b.fin_year = p_finyear
                                   group by loc_code, LN_CRITERIA
                                  union
                                  select loc_code,
                                         LN_CRITERIA,
                                         sum(CUM_PRIN_BAL + CUM_INT_BAL) Balance
                                    from tmp_rpt_bal@ocrdb b
                                   where b.fin_year = p_finyear
                                   group by loc_code, LN_CRITERIA
                                  union
                                  select loc_code,
                                         LN_CRITERIA,
                                         nvl(sum(b.cum_prin_bal +
                                                 b.cum_un_profit_bal +
                                                 b.cum_rent_bal +
                                                 b.cum_add_rent_bal),
                                             0)
                                    from tmp_rpt_bal b
                                   where b.fin_year = p_finyear
                                   group by loc_code, LN_CRITERIA))
                   group by LOC_CODE) loop
      
        w_classification.LOC_CODE          := idx.loc_code;
        w_classification.BRANCH_NAME       := idx.branch_name;
        w_classification.UC_BAL            := idx.uc_bal;
        w_classification.SS_BAL            := idx.SS_BAL;
        w_classification.DF_BAL            := idx.DF_BAL;
        w_classification.BD_BAL            := idx.BD_BAL;
        w_classification.Abandone_property := idx.Abandone_property;
        w_classification.CL_BAL            := idx.CL_BAL;
        w_classification.BALANCE           := idx.BALANCE;
      
        pipe row(w_classification);
      
      end loop;
    else
      for idx in (select LOC_CODE,
                         (select m.brn_name
                            from prms_mbranch m
                           where m.brn_code = LOC_CODE) branch_name,
                         sum(UC_BAL) UC_BAL,
                         sum(SS_BAL) SS_BAL,
                         sum(DF_BAL) DF_BAL,
                         sum(BD_BAL) BD_BAL,
                         sum(SS_BAL + DF_BAL + BD_BAL) CL_BAL,
                         sum(BALANCE) BALANCE
                    from (select loc_code,
                                 case LN_CRITERIA
                                   when 'UC' then
                                    Balance
                                   else
                                    0
                                 end UC_BAL,
                                 case LN_CRITERIA
                                   when 'SS' then
                                    Balance
                                   else
                                    0
                                 end SS_BAL,
                                 case LN_CRITERIA
                                   when 'DF' then
                                    Balance
                                   else
                                    0
                                 end DF_BAL,
                                 case LN_CRITERIA
                                   when 'BD' then
                                    Balance
                                   else
                                    0
                                 end BD_BAL,
                                 
                                 case
                                   when LN_CRITERIA in ('SS', 'DF', 'BD') then
                                    0
                                   else
                                    Balance
                                 end CL_BAL,
                                 Balance
                            from (select loc_code,
                                         LN_CRITERIA,
                                         sum(CUM_PRIN_BAL + CUM_INT_BAL) Balance
                                    from yr_end_bal@olddb b
                                   where b.fin_year = p_finyear
                                   group by loc_code, LN_CRITERIA
                                  union
                                  select loc_code,
                                         LN_CRITERIA,
                                         sum(CUM_PRIN_BAL + CUM_INT_BAL) Balance
                                    from yr_end_bal@govdb b
                                   where b.fin_year = p_finyear
                                   group by loc_code, LN_CRITERIA
                                  union
                                  select loc_code,
                                         LN_CRITERIA,
                                         sum(CUM_PRIN_BAL + CUM_INT_BAL) Balance
                                    from yr_end_bal@emidb b
                                   where b.fin_year = p_finyear
                                   group by loc_code, LN_CRITERIA
                                  union
                                  select loc_code,
                                         LN_CRITERIA,
                                         sum(CUM_PRIN_BAL + CUM_INT_BAL) Balance
                                    from yr_end_bal@isfdb b
                                   where b.fin_year = p_finyear
                                   group by loc_code, LN_CRITERIA
                                  union
                                  select loc_code,
                                         LN_CRITERIA,
                                         sum(CUM_PRIN_BAL + CUM_INT_BAL) Balance
                                    from yr_end_bal@ocrdb b
                                   where b.fin_year = p_finyear
                                   group by loc_code, LN_CRITERIA
                                  union
                                  select loc_code,
                                         LN_CRITERIA,
                                         nvl(sum(b.cum_prin_bal +
                                                 b.cum_un_profit_bal +
                                                 b.cum_rent_bal +
                                                 b.cum_add_rent_bal),
                                             0)
                                    from yr_end_bal b
                                   where b.fin_year = p_finyear
                                   group by loc_code, LN_CRITERIA))
                   group by LOC_CODE) loop
      
      begin
        select -1 * b.cur_bal into w_classification.Abandone_property
                            from as_final_glbalance b
                           where b.branch = idx.loc_code
                             and b.fin_year = p_finyear
                             and b.tb_type = 'B'
                             and b.glcode = '330000000';
      exception when others then                        
      w_classification.Abandone_property:=0;
      end;
        
        w_classification.LOC_CODE          := idx.loc_code;
        w_classification.BRANCH_NAME       := idx.branch_name;
        w_classification.UC_BAL            := idx.uc_bal;
        w_classification.SS_BAL            := idx.SS_BAL;
        w_classification.DF_BAL            := idx.DF_BAL;
        w_classification.BD_BAL            := idx.BD_BAL;
        w_classification.CL_BAL            := idx.CL_BAL;
        w_classification.BALANCE           := idx.BALANCE;
      
        pipe row(w_classification);
      
      end loop;
    end if;
  
  end fn_get_classification;

  function fn_get_RecoveryFrom_ODFD(p_branch_code in varchar2,
                                    p_product     in varchar2,
                                    p_type        in varchar2,
                                    p_nature      in varchar2,
                                    p_fin_year    in varchar2,
                                    p_printType   in varchar2)
    return v_RecoveryFrom_ODFD
    pipelined is
    w_RecoveryFrom_ODFD RecoveryFrom_ODFD;
  begin
  
    select m.brn_name || ' (' || m.brn_code || ')'
      into w_RecoveryFrom_ODFD.Branch_Name
      from prms_mbranch m
     where m.brn_code = p_branch_code;
  
    w_RecoveryFrom_ODFD.Report_header := 'Recovery From ( Falldue, Overdue, Advance )  [' ||
                                         p_nature || '] for the year of : ' ||
                                         p_fin_year;
  
    select decode(p_product,
                  '0',
                  'Deffered Loan',
                  '1',
                  'Nagarbondhu',
                  '2',
                  'Probashbondhu',
                  '3',
                  'Pallima',
                  '4',
                  'Abason Unnoyon',
                  '5',
                  'Abason Meramot',
                  '6',
                  'Flat Registration Reen',
                  '7',
                  'Krishok Abasan Reen',
                  '8',
                  'Govt. Loan',
                  '9',
                  'Housing Equipment Loan',
                  'Zero Equity House Loan') || ' (' || p_product || ')'
      into w_RecoveryFrom_ODFD.Product
      from dual;
  
    if p_product = '0' then
      select decode(p_type, '1', 'General', '2', 'Multi')
        into w_RecoveryFrom_ODFD.ProductType
        from dual;
    else
      select decode(p_type, '1', 'Single', '2', 'Group', '3', 'Flat')
        into w_RecoveryFrom_ODFD.ProductType
        from dual;
    end if;
  
    if p_nature = 'OLD' then
      if p_printType = 'F' then
      
        for idx in (select sum(NVL(yr_end_bal.Rec_falldue_prin, 0)) as Prin_Fall_Due,
                           sum(NVL(yr_end_bal.Rec_falldue_int, 0)) as Int_Fall_Due,
                           sum(NVL(yr_end_bal.Rec_falldue_prin, 0) +
                               NVL(yr_end_bal.Rec_falldue_int, 0)) as Total_Fall_due,
                           sum(NVL(yr_end_bal.Rec_overdue_prin, 0)) as Prin_Overdue,
                           sum(NVL(yr_end_bal.Rec_overdue_int, 0)) as In_Overdue,
                           sum(NVL(yr_end_bal.Rec_overdue_prin, 0) +
                               NVL(yr_end_bal.Rec_overdue_int, 0)) as Ttl_Overdue,
                           sum(NVL(yr_end_bal.Rec_falldue_prin, 0) +
                               NVL(yr_end_bal.Rec_falldue_int, 0) +
                               NVL(yr_end_bal.Rec_overdue_prin, 0) +
                               NVL(yr_end_bal.Rec_overdue_int, 0)) as Toral_Due
                      from yr_end_bal@olddb, loan_mas@olddb
                     where loan_mas.loan_active = 'Y'
                       and yr_end_bal.loc_code = loan_mas.loc_code
                       and yr_end_bal.loan_code = loan_mas.loan_code
                       and loan_mas.loan_type = p_type
                       and loan_mas.loc_code = p_branch_code
                       and yr_end_bal.FIN_YEAR = p_fin_year) loop
        
          w_RecoveryFrom_ODFD.PRIN_FALL_DUE  := idx.prin_fall_due;
          w_RecoveryFrom_ODFD.INT_FALL_DUE   := idx.int_fall_due;
          w_RecoveryFrom_ODFD.TOTAL_FALL_DUE := idx.total_fall_due;
          w_RecoveryFrom_ODFD.PRIN_OVERDUE   := idx.prin_overdue;
          w_RecoveryFrom_ODFD.IN_OVERDUE     := idx.in_overdue;
          w_RecoveryFrom_ODFD.TTL_OVERDUE    := idx.ttl_overdue;
          w_RecoveryFrom_ODFD.TORAL_DUE      := idx.toral_due;
        
          pipe row(w_RecoveryFrom_ODFD);
        end loop;
      
      else
        for idx in (select sum(NVL(yr_end_bal.Rec_falldue_prin, 0)) as Prin_Fall_Due,
                           sum(NVL(yr_end_bal.Rec_falldue_int, 0)) as Int_Fall_Due,
                           sum(NVL(yr_end_bal.Rec_falldue_prin, 0) +
                               NVL(yr_end_bal.Rec_falldue_int, 0)) as Total_Fall_due,
                           sum(NVL(yr_end_bal.Rec_overdue_prin, 0)) as Prin_Overdue,
                           sum(NVL(yr_end_bal.Rec_overdue_int, 0)) as In_Overdue,
                           sum(NVL(yr_end_bal.Rec_overdue_prin, 0) +
                               NVL(yr_end_bal.Rec_overdue_int, 0)) as Ttl_Overdue,
                           sum(NVL(yr_end_bal.Rec_falldue_prin, 0) +
                               NVL(yr_end_bal.Rec_falldue_int, 0) +
                               NVL(yr_end_bal.Rec_overdue_prin, 0) +
                               NVL(yr_end_bal.Rec_overdue_int, 0)) as Toral_Due
                    
                      from tmp_rpt_bal@olddb yr_end_bal, loan_mas@olddb
                     where loan_mas.loan_active = 'Y'
                       and yr_end_bal.loc_code = loan_mas.loc_code
                       and yr_end_bal.loan_code = loan_mas.loan_code
                       and loan_mas.loan_type = p_type
                       and loan_mas.loc_code = p_branch_code
                       and yr_end_bal.FIN_YEAR = p_fin_year) loop
        
          w_RecoveryFrom_ODFD.PRIN_FALL_DUE  := idx.prin_fall_due;
          w_RecoveryFrom_ODFD.INT_FALL_DUE   := idx.int_fall_due;
          w_RecoveryFrom_ODFD.TOTAL_FALL_DUE := idx.total_fall_due;
          w_RecoveryFrom_ODFD.PRIN_OVERDUE   := idx.prin_overdue;
          w_RecoveryFrom_ODFD.IN_OVERDUE     := idx.in_overdue;
          w_RecoveryFrom_ODFD.TTL_OVERDUE    := idx.ttl_overdue;
          w_RecoveryFrom_ODFD.TORAL_DUE      := idx.toral_due;
          pipe row(w_RecoveryFrom_ODFD);
        end loop;
      end if;
    elsif p_nature = 'GOV' then
      if p_printType = 'F' then
      
        for idx in (select sum(NVL(yr_end_bal.Rec_falldue_prin, 0)) as Prin_Fall_Due,
                           sum(NVL(yr_end_bal.Rec_falldue_int, 0)) as Int_Fall_Due,
                           sum(NVL(yr_end_bal.Rec_falldue_prin, 0) +
                               NVL(yr_end_bal.Rec_falldue_int, 0)) as Total_Fall_due,
                           sum(NVL(yr_end_bal.Rec_overdue_prin, 0)) as Prin_Overdue,
                           sum(NVL(yr_end_bal.Rec_overdue_int, 0)) as In_Overdue,
                           sum(NVL(yr_end_bal.Rec_overdue_prin, 0) +
                               NVL(yr_end_bal.Rec_overdue_int, 0)) as Ttl_Overdue,
                           sum(NVL(yr_end_bal.Rec_falldue_prin, 0) +
                               NVL(yr_end_bal.Rec_falldue_int, 0) +
                               NVL(yr_end_bal.Rec_overdue_prin, 0) +
                               NVL(yr_end_bal.Rec_overdue_int, 0)) as Toral_Due
                      from yr_end_bal@govdb, loan_mas@govdb
                     where loan_mas.loan_active = 'Y'
                       and yr_end_bal.loc_code = loan_mas.loc_code
                       and yr_end_bal.loan_code = loan_mas.loan_code
                       and loan_mas.loan_type = p_type
                       and loan_mas.loc_code = p_branch_code
                       and yr_end_bal.FIN_YEAR = p_fin_year) loop
        
          w_RecoveryFrom_ODFD.PRIN_FALL_DUE  := idx.prin_fall_due;
          w_RecoveryFrom_ODFD.INT_FALL_DUE   := idx.int_fall_due;
          w_RecoveryFrom_ODFD.TOTAL_FALL_DUE := idx.total_fall_due;
          w_RecoveryFrom_ODFD.PRIN_OVERDUE   := idx.prin_overdue;
          w_RecoveryFrom_ODFD.IN_OVERDUE     := idx.in_overdue;
          w_RecoveryFrom_ODFD.TTL_OVERDUE    := idx.ttl_overdue;
          w_RecoveryFrom_ODFD.TORAL_DUE      := idx.toral_due;
        
          pipe row(w_RecoveryFrom_ODFD);
        end loop;
      
      else
        for idx in (select sum(NVL(yr_end_bal.Rec_falldue_prin, 0)) as Prin_Fall_Due,
                           sum(NVL(yr_end_bal.Rec_falldue_int, 0)) as Int_Fall_Due,
                           sum(NVL(yr_end_bal.Rec_falldue_prin, 0) +
                               NVL(yr_end_bal.Rec_falldue_int, 0)) as Total_Fall_due,
                           sum(NVL(yr_end_bal.Rec_overdue_prin, 0)) as Prin_Overdue,
                           sum(NVL(yr_end_bal.Rec_overdue_int, 0)) as In_Overdue,
                           sum(NVL(yr_end_bal.Rec_overdue_prin, 0) +
                               NVL(yr_end_bal.Rec_overdue_int, 0)) as Ttl_Overdue,
                           sum(NVL(yr_end_bal.Rec_falldue_prin, 0) +
                               NVL(yr_end_bal.Rec_falldue_int, 0) +
                               NVL(yr_end_bal.Rec_overdue_prin, 0) +
                               NVL(yr_end_bal.Rec_overdue_int, 0)) as Toral_Due
                    
                      from tmp_rpt_bal@govdb yr_end_bal, loan_mas@govdb
                     where loan_mas.loan_active = 'Y'
                       and yr_end_bal.loc_code = loan_mas.loc_code
                       and yr_end_bal.loan_code = loan_mas.loan_code
                       and loan_mas.loan_type = p_type
                       and loan_mas.loc_code = p_branch_code
                       and yr_end_bal.FIN_YEAR = p_fin_year) loop
        
          w_RecoveryFrom_ODFD.PRIN_FALL_DUE  := idx.prin_fall_due;
          w_RecoveryFrom_ODFD.INT_FALL_DUE   := idx.int_fall_due;
          w_RecoveryFrom_ODFD.TOTAL_FALL_DUE := idx.total_fall_due;
          w_RecoveryFrom_ODFD.PRIN_OVERDUE   := idx.prin_overdue;
          w_RecoveryFrom_ODFD.IN_OVERDUE     := idx.in_overdue;
          w_RecoveryFrom_ODFD.TTL_OVERDUE    := idx.ttl_overdue;
          w_RecoveryFrom_ODFD.TORAL_DUE      := idx.toral_due;
          pipe row(w_RecoveryFrom_ODFD);
        end loop;
      end if;
    
    end if;
  
  end fn_get_RecoveryFrom_ODFD;

  function fn_get_Overdue_data(p_branch_code in varchar2,
                               p_product     in varchar2,
                               p_type        in varchar2,
                               p_nature      in varchar2,
                               p_fin_year    in varchar2,
                               p_printType   in varchar2)
    return v_Overdue_installment
    pipelined is
    w_Overdue_installment Overdue_installment;
  begin
  
    select m.brn_name || ' (' || m.brn_code || ')'
      into w_Overdue_installment.Branch_Name
      from prms_mbranch m
     where m.brn_code = p_branch_code;
  
    w_Overdue_installment.Report_header := ' Number of Overdue or Advance Installment [' ||
                                           p_nature ||
                                           '] for the year of : ' ||
                                           p_fin_year;
  
    select decode(p_product,
                  '0',
                  'Deffered Loan',
                  '1',
                  'Nagarbondhu',
                  '2',
                  'Probashbondhu',
                  '3',
                  'Pallima',
                  '4',
                  'Abason Unnoyon',
                  '5',
                  'Abason Meramot',
                  '6',
                  'Flat Registration Reen',
                  '7',
                  'Krishok Abasan Reen',
                  '8',
                  'Govt. Loan',
                  '9',
                  'Housing Equipment Loan',
                  'Zero Equity House Loan') || ' (' || p_product || ')'
      into w_Overdue_installment.Product
      from dual;
  
    if p_product = '0' then
      select decode(p_type, '1', 'General', '2', 'Multi')
        into w_Overdue_installment.ProductType
        from dual;
    else
      select decode(p_type, '1', 'Single', '2', 'Group', '3', 'Flat')
        into w_Overdue_installment.ProductType
        from dual;
    end if;
  
    if p_nature = 'OLD' then
      if p_printType = 'F' then
        for idx in (select m.loan_code,
                           m.name1,
                           k.ln_criteria,
                           k.cum_prin_bal + k.cum_int_bal Balance,
                           -1 * (cum_prin_inst_ov + cum_int_inst_ov) Overdue,
                           m.PRIN_INST + m.INT_INST Installment,
                           -1 * round(case m.PRIN_INST + m.INT_INST
                                        when 0 then
                                         0
                                        else
                                         (cum_prin_inst_ov + cum_int_inst_ov) /
                                         (m.PRIN_INST + m.INT_INST)
                                      end) No_of_OD_AD
                    
                      from yr_end_bal@olddb k, loan_mas@olddb m
                     where m.loan_active = 'Y'
                       and k.loc_code = m.loc_code
                       and k.loan_code = m.loan_code
                       and substr(m.loan_code, 1, 1) = p_type
                       and substr(m.loan_code, 13, 1) = p_product
                       and m.loc_code = p_branch_code
                       and k.FIN_YEAR = p_fin_year) loop
          w_Overdue_installment.LOAN_CODE   := idx.loan_code;
          w_Overdue_installment.NAME1       := idx.name1;
          w_Overdue_installment.LN_CRITERIA := idx.ln_criteria;
          w_Overdue_installment.BALANCE     := idx.balance;
          w_Overdue_installment.OVERDUE     := idx.overdue;
          w_Overdue_installment.INSTALLMENT := idx.installment;
          w_Overdue_installment.NO_OF_OD_AD := idx.no_of_od_ad;
          pipe row(w_Overdue_installment);
        end loop;
      else
        for idx in (select m.loan_code,
                           m.name1,
                           k.ln_criteria,
                           k.cum_prin_bal + k.cum_int_bal Balance,
                           -1 * (cum_prin_inst_ov + cum_int_inst_ov) Overdue,
                           m.PRIN_INST + m.INT_INST Installment,
                           -1 * round(case m.PRIN_INST + m.INT_INST
                                        when 0 then
                                         0
                                        else
                                         (cum_prin_inst_ov + cum_int_inst_ov) /
                                         (m.PRIN_INST + m.INT_INST)
                                      end) No_of_OD_AD
                    
                      from tmp_rpt_bal@olddb k, loan_mas@olddb m
                     where m.loan_active = 'Y'
                       and k.loc_code = m.loc_code
                       and k.loan_code = m.loan_code
                       and substr(m.loan_code, 1, 1) = p_type
                       and substr(m.loan_code, 13, 1) = p_product
                       and m.loc_code = p_branch_code
                       and k.FIN_YEAR = p_fin_year) loop
          w_Overdue_installment.LOAN_CODE   := idx.loan_code;
          w_Overdue_installment.NAME1       := idx.name1;
          w_Overdue_installment.LN_CRITERIA := idx.ln_criteria;
          w_Overdue_installment.BALANCE     := idx.balance;
          w_Overdue_installment.OVERDUE     := idx.overdue;
          w_Overdue_installment.INSTALLMENT := idx.installment;
          w_Overdue_installment.NO_OF_OD_AD := idx.no_of_od_ad;
          pipe row(w_Overdue_installment);
        end loop;
      end if;
    elsif p_nature = 'GOV' then
      if p_printType = 'F' then
        for idx in (select m.loan_code,
                           m.name1,
                           k.ln_criteria,
                           k.cum_prin_bal + k.cum_int_bal Balance,
                           -1 * (cum_prin_inst_ov + cum_int_inst_ov) Overdue,
                           m.PRIN_INST + m.INT_INST Installment,
                           -1 * round(case m.PRIN_INST + m.INT_INST
                                        when 0 then
                                         0
                                        else
                                         (cum_prin_inst_ov + cum_int_inst_ov) /
                                         (m.PRIN_INST + m.INT_INST)
                                      end) No_of_OD_AD
                    
                      from yr_end_bal@govdb k, loan_mas@govdb m
                     where m.loan_active = 'Y'
                       and k.loc_code = m.loc_code
                       and k.loan_code = m.loan_code
                       and substr(m.loan_code, 1, 1) = p_type
                       and substr(m.loan_code, 13, 1) = p_product
                       and m.loc_code = p_branch_code
                       and k.FIN_YEAR = p_fin_year) loop
          w_Overdue_installment.LOAN_CODE   := idx.loan_code;
          w_Overdue_installment.NAME1       := idx.name1;
          w_Overdue_installment.LN_CRITERIA := idx.ln_criteria;
          w_Overdue_installment.BALANCE     := idx.balance;
          w_Overdue_installment.OVERDUE     := idx.overdue;
          w_Overdue_installment.INSTALLMENT := idx.installment;
          w_Overdue_installment.NO_OF_OD_AD := idx.no_of_od_ad;
          pipe row(w_Overdue_installment);
        end loop;
      else
        for idx in (select m.loan_code,
                           m.name1,
                           k.ln_criteria,
                           k.cum_prin_bal + k.cum_int_bal Balance,
                           -1 * (cum_prin_inst_ov + cum_int_inst_ov) Overdue,
                           m.PRIN_INST + m.INT_INST Installment,
                           -1 * round(case m.PRIN_INST + m.INT_INST
                                        when 0 then
                                         0
                                        else
                                         (cum_prin_inst_ov + cum_int_inst_ov) /
                                         (m.PRIN_INST + m.INT_INST)
                                      end) No_of_OD_AD
                    
                      from tmp_rpt_bal@govdb k, loan_mas@govdb m
                     where m.loan_active = 'Y'
                       and k.loc_code = m.loc_code
                       and k.loan_code = m.loan_code
                       and substr(m.loan_code, 1, 1) = p_type
                       and substr(m.loan_code, 13, 1) = p_product
                       and m.loc_code = p_branch_code
                       and k.FIN_YEAR = p_fin_year) loop
          w_Overdue_installment.LOAN_CODE   := idx.loan_code;
          w_Overdue_installment.NAME1       := idx.name1;
          w_Overdue_installment.LN_CRITERIA := idx.ln_criteria;
          w_Overdue_installment.BALANCE     := idx.balance;
          w_Overdue_installment.OVERDUE     := idx.overdue;
          w_Overdue_installment.INSTALLMENT := idx.installment;
          w_Overdue_installment.NO_OF_OD_AD := idx.no_of_od_ad;
          pipe row(w_Overdue_installment);
        end loop;
      end if;
    elsif p_nature = 'EMI' then
      if p_printType = 'F' then
        for idx in (select m.loan_code,
                           m.name1,
                           k.ln_criteria,
                           k.cum_prin_bal + k.cum_int_bal Balance,
                           -1 * (cum_prin_inst_ov + cum_n_int_inst_ov) Overdue,
                           m.PRIN_INST + m.INT_INST Installment,
                           -1 *
                           round(case m.PRIN_INST + m.INT_INST
                                   when 0 then
                                    0
                                   else
                                    (cum_prin_inst_ov + cum_n_int_inst_ov) /
                                    (m.PRIN_INST + m.INT_INST)
                                 end) No_of_OD_AD
                    
                      from yr_end_bal@emidb k, loan_mas@emidb m
                     where m.loan_active = 'Y'
                       and k.loc_code = m.loc_code
                       and k.loan_code = m.loan_code
                       and substr(m.loan_code, 1, 1) = p_type
                       and substr(m.loan_code, 13, 1) = p_product
                       and m.loc_code = p_branch_code
                       and k.FIN_YEAR = p_fin_year) loop
          w_Overdue_installment.LOAN_CODE   := idx.loan_code;
          w_Overdue_installment.NAME1       := idx.name1;
          w_Overdue_installment.LN_CRITERIA := idx.ln_criteria;
          w_Overdue_installment.BALANCE     := idx.balance;
          w_Overdue_installment.OVERDUE     := idx.overdue;
          w_Overdue_installment.INSTALLMENT := idx.installment;
          w_Overdue_installment.NO_OF_OD_AD := idx.no_of_od_ad;
          pipe row(w_Overdue_installment);
        end loop;
      else
        for idx in (select m.loan_code,
                           m.name1,
                           k.ln_criteria,
                           k.cum_prin_bal + k.cum_int_bal Balance,
                           -1 * (cum_prin_inst_ov + cum_n_int_inst_ov) Overdue,
                           m.PRIN_INST + m.INT_INST Installment,
                           -1 *
                           round(case m.PRIN_INST + m.INT_INST
                                   when 0 then
                                    0
                                   else
                                    (cum_prin_inst_ov + cum_n_int_inst_ov) /
                                    (m.PRIN_INST + m.INT_INST)
                                 end) No_of_OD_AD
                    
                      from tmp_rpt_bal@emidb k, loan_mas@emidb m
                     where m.loan_active = 'Y'
                       and k.loc_code = m.loc_code
                       and k.loan_code = m.loan_code
                       and substr(m.loan_code, 1, 1) = p_type
                       and substr(m.loan_code, 13, 1) = p_product
                       and m.loc_code = p_branch_code
                       and k.FIN_YEAR = p_fin_year) loop
          w_Overdue_installment.LOAN_CODE   := idx.loan_code;
          w_Overdue_installment.NAME1       := idx.name1;
          w_Overdue_installment.LN_CRITERIA := idx.ln_criteria;
          w_Overdue_installment.BALANCE     := idx.balance;
          w_Overdue_installment.OVERDUE     := idx.overdue;
          w_Overdue_installment.INSTALLMENT := idx.installment;
          w_Overdue_installment.NO_OF_OD_AD := idx.no_of_od_ad;
          pipe row(w_Overdue_installment);
        end loop;
      end if;
    
    elsif p_nature = 'OCR' then
      if p_printType = 'F' then
        for idx in (select m.loan_code,
                           m.name1,
                           k.ln_criteria,
                           k.cum_prin_bal + k.cum_int_bal Balance,
                           -1 * (cum_prin_inst_ov + cum_n_int_inst_ov) Overdue,
                           m.PRIN_INST + m.INT_INST Installment,
                           -1 *
                           round(case m.PRIN_INST + m.INT_INST
                                   when 0 then
                                    0
                                   else
                                    (cum_prin_inst_ov + cum_n_int_inst_ov) /
                                    (m.PRIN_INST + m.INT_INST)
                                 end) No_of_OD_AD
                    
                      from yr_end_bal@ocrdb k, loan_mas@ocrdb m
                     where m.loan_active = 'Y'
                       and k.loc_code = m.loc_code
                       and k.loan_code = m.loan_code
                       and substr(m.loan_code, 1, 1) = p_type
                       and substr(m.loan_code, 13, 1) = p_product
                       and m.loc_code = p_branch_code
                       and k.FIN_YEAR = p_fin_year) loop
          w_Overdue_installment.LOAN_CODE   := idx.loan_code;
          w_Overdue_installment.NAME1       := idx.name1;
          w_Overdue_installment.LN_CRITERIA := idx.ln_criteria;
          w_Overdue_installment.BALANCE     := idx.balance;
          w_Overdue_installment.OVERDUE     := idx.overdue;
          w_Overdue_installment.INSTALLMENT := idx.installment;
          w_Overdue_installment.NO_OF_OD_AD := idx.no_of_od_ad;
          pipe row(w_Overdue_installment);
        end loop;
      else
        for idx in (select m.loan_code,
                           m.name1,
                           k.ln_criteria,
                           k.cum_prin_bal + k.cum_int_bal Balance,
                           -1 * (cum_prin_inst_ov + cum_n_int_inst_ov) Overdue,
                           m.PRIN_INST + m.INT_INST Installment,
                           -1 *
                           round(case m.PRIN_INST + m.INT_INST
                                   when 0 then
                                    0
                                   else
                                    (cum_prin_inst_ov + cum_n_int_inst_ov) /
                                    (m.PRIN_INST + m.INT_INST)
                                 end) No_of_OD_AD
                    
                      from tmp_rpt_bal@ocrdb k, loan_mas@ocrdb m
                     where m.loan_active = 'Y'
                       and k.loc_code = m.loc_code
                       and k.loan_code = m.loan_code
                       and substr(m.loan_code, 1, 1) = p_type
                       and substr(m.loan_code, 13, 1) = p_product
                       and m.loc_code = p_branch_code
                       and k.FIN_YEAR = p_fin_year) loop
          w_Overdue_installment.LOAN_CODE   := idx.loan_code;
          w_Overdue_installment.NAME1       := idx.name1;
          w_Overdue_installment.LN_CRITERIA := idx.ln_criteria;
          w_Overdue_installment.BALANCE     := idx.balance;
          w_Overdue_installment.OVERDUE     := idx.overdue;
          w_Overdue_installment.INSTALLMENT := idx.installment;
          w_Overdue_installment.NO_OF_OD_AD := idx.no_of_od_ad;
          pipe row(w_Overdue_installment);
        end loop;
      end if;
    elsif p_nature = 'ISF' then
      if p_printType = 'F' then
        for idx in (select m.loan_code,
                           m.name1,
                           k.ln_criteria,
                           k.cum_prin_bal + k.cum_int_bal Balance,
                           -1 * (cum_prin_inst_ov + cum_n_int_inst_ov) Overdue,
                           m.PRIN_INST + m.INT_INST Installment,
                           -1 *
                           round(case m.PRIN_INST + m.INT_INST
                                   when 0 then
                                    0
                                   else
                                    (cum_prin_inst_ov + cum_n_int_inst_ov) /
                                    (m.PRIN_INST + m.INT_INST)
                                 end) No_of_OD_AD
                    
                      from yr_end_bal@isfdb k, loan_mas@isfdb m
                     where m.loan_active = 'Y'
                       and k.loc_code = m.loc_code
                       and k.loan_code = m.loan_code
                       and substr(m.loan_code, 1, 1) = p_type
                       and substr(m.loan_code, 13, 1) = p_product
                       and m.loc_code = p_branch_code
                       and k.FIN_YEAR = p_fin_year) loop
          w_Overdue_installment.LOAN_CODE   := idx.loan_code;
          w_Overdue_installment.NAME1       := idx.name1;
          w_Overdue_installment.LN_CRITERIA := idx.ln_criteria;
          w_Overdue_installment.BALANCE     := idx.balance;
          w_Overdue_installment.OVERDUE     := idx.overdue;
          w_Overdue_installment.INSTALLMENT := idx.installment;
          w_Overdue_installment.NO_OF_OD_AD := idx.no_of_od_ad;
          pipe row(w_Overdue_installment);
        end loop;
      else
        for idx in (select m.loan_code,
                           m.name1,
                           k.ln_criteria,
                           k.cum_prin_bal + k.cum_int_bal Balance,
                           -1 * (cum_prin_inst_ov + cum_n_int_inst_ov) Overdue,
                           m.PRIN_INST + m.INT_INST Installment,
                           -1 *
                           round(case m.PRIN_INST + m.INT_INST
                                   when 0 then
                                    0
                                   else
                                    (cum_prin_inst_ov + cum_n_int_inst_ov) /
                                    (m.PRIN_INST + m.INT_INST)
                                 end) No_of_OD_AD
                    
                      from tmp_rpt_bal@isfdb k, loan_mas@isfdb m
                     where m.loan_active = 'Y'
                       and k.loc_code = m.loc_code
                       and k.loan_code = m.loan_code
                       and substr(m.loan_code, 1, 1) = p_type
                       and substr(m.loan_code, 13, 1) = p_product
                       and m.loc_code = p_branch_code
                       and k.FIN_YEAR = p_fin_year) loop
          w_Overdue_installment.LOAN_CODE   := idx.loan_code;
          w_Overdue_installment.NAME1       := idx.name1;
          w_Overdue_installment.LN_CRITERIA := idx.ln_criteria;
          w_Overdue_installment.BALANCE     := idx.balance;
          w_Overdue_installment.OVERDUE     := idx.overdue;
          w_Overdue_installment.INSTALLMENT := idx.installment;
          w_Overdue_installment.NO_OF_OD_AD := idx.no_of_od_ad;
          pipe row(w_Overdue_installment);
        end loop;
      end if;
    end if;
  
  end fn_get_Overdue_data;

  function fn_get_InterestWiseRecovery(p_branch_code in varchar2,
                                       p_product     in varchar2,
                                       p_type        in varchar2,
                                       p_nature      in varchar2,
                                       p_fin_year    in varchar2,
                                       p_printType   in varchar2)
    return v_InterestWiseRecov
    pipelined is
    w_InterestWiseRecov InterestWiseRecov;
  begin
  
    select m.brn_name || ' (' || m.brn_code || ')'
      into w_InterestWiseRecov.Branch_Name
      from prms_mbranch m
     where m.brn_code = p_branch_code;
  
    w_InterestWiseRecov.Report_header := 'Interest Wise Recoverable Amount Statement  [' ||
                                         p_nature || '] for the year of : ' ||
                                         p_fin_year;
  
    select decode(p_product,
                  '0',
                  'Deffered Loan',
                  '1',
                  'Nagarbondhu',
                  '2',
                  'Probashbondhu',
                  '3',
                  'Pallima',
                  '4',
                  'Abason Unnoyon',
                  '5',
                  'Abason Meramot',
                  '6',
                  'Flat Registration Reen',
                  '7',
                  'Krishok Abasan Reen',
                  '8',
                  'Govt. Loan',
                  '9',
                  'Housing Equipment Loan',
                  'Zero Equity House Loan') || ' (' || p_product || ')'
      into w_InterestWiseRecov.Product
      from dual;
  
    if p_product = '0' then
      select decode(p_type, '1', 'General', '2', 'Multi')
        into w_InterestWiseRecov.ProductType
        from dual;
    else
      select decode(p_type, '1', 'Single', '2', 'Group', '3', 'Flat')
        into w_InterestWiseRecov.ProductType
        from dual;
    end if;
  
    if p_nature = 'OLD' then
      if p_printType = 'F' then
      
        for ix in (SELECT lm.int_rate,
                          'Overdue Amount   as on : ' || '30/06/' ||
                          substr(p_fin_year, 6, 4) AS OVERDUE_LVL,
                          SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                          NVL(yr.cum_int_inst_ov, 0)),
                                     -1,
                                     0,
                                     NVL(yr.cum_prin_inst_ov, 0))) AS cum_prin_inst_ov, -- column # 2   
                          SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                          NVL(yr.cum_int_inst_ov, 0)),
                                     -1,
                                     0,
                                     NVL(yr.cum_n_int_inst_ov, 0))) AS cum_int_inst_ov, -- column # 3  
                          SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                          NVL(yr.cum_int_inst_ov, 0)),
                                     -1,
                                     0,
                                     NVL(yr.cum_lump_inst, 0))) AS cur_idcp_amt, --  column # 4 
                          SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                          NVL(yr.cum_int_inst_ov, 0)),
                                     -1,
                                     0,
                                     NVL(yr.cum_pen_int_amt, 0))) AS cum_pen_int_amt, -- column # 5
                          SUM((DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                           NVL(yr.cum_int_inst_ov, 0)),
                                      -1,
                                      0,
                                      NVL(yr.cum_prin_inst_ov, 0)) +
                              DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                           NVL(yr.cum_int_inst_ov, 0)),
                                      -1,
                                      0,
                                      NVL(yr.cum_n_int_inst_ov, 0)) +
                              DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                           NVL(yr.cum_int_inst_ov, 0)),
                                      -1,
                                      0,
                                      NVL(yr.cum_lump_inst, 0)) +
                              DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                           NVL(yr.cum_int_inst_ov, 0)),
                                      -1,
                                      0,
                                      NVL(yr.cum_pen_int_amt, 0)))) AS q_total, -- column # 6 
                          ('FallDue Amount (Recoverable  during) : ' ||
                          substr(p_fin_year, 6, 4) || '-' ||
                          to_char(to_number(substr(p_fin_year, 6, 4) + 1))) AS RECOVERABLE_LVL,
                          SUM(NVL(yr.Fur_prin_fall_due, 0)) AS cur_prin_real, --  column # 7 
                          SUM(NVL(yr.Fur_int_fall_due, 0)) AS cur_int_real, --  column # 8 
                          SUM(NVL(yr.Fur_prin_fall_due, 0) +
                              NVL(yr.Fur_int_fall_due, 0)) AS r_total, --  column # 9 
                          ((SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                            NVL(yr.cum_int_inst_ov, 0)),
                                       -1,
                                       0,
                                       NVL(yr.cum_prin_inst_ov, 0)))) + --   +2 
                          (SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                            NVL(yr.cum_int_inst_ov, 0)),
                                       -1,
                                       0,
                                       NVL(yr.cum_n_int_inst_ov, 0)))) + --   +3
                          (SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                            NVL(yr.cum_int_inst_ov, 0)),
                                       -1,
                                       0,
                                       NVL(yr.cum_lump_inst, 0)))) + --    +4 
                          (SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                            NVL(yr.cum_int_inst_ov, 0)),
                                       -1,
                                       0,
                                       NVL(yr.cum_pen_int_amt, 0)))) + --   +5
                          (SUM(NVL(yr.Fur_prin_fall_due, 0))) + --  +7 
                          (SUM(NVL(yr.Fur_int_fall_due, 0)))) AS QR_TOTAL --  +8 ,                   column # 10= (2+3+4+5+7+8)                       
                     FROM yr_end_bal@olddb yr, loan_mas@olddb lm
                    WHERE lm.LOAN_ACTIVE = 'Y'
                      AND lm.loc_code = yr.loc_code
                      AND yr.loan_code = lm.loan_code
                      AND lm.loan_type = p_type
                      AND lm.loc_code = p_branch_code
                      AND yr.fin_year = p_fin_year
                    GROUP BY yr.loc_code, lm.loan_type, lm.int_rate
                    ORDER BY yr.loc_code) loop
        
          w_InterestWiseRecov.INT_RATE         := ix.int_rate;
          w_InterestWiseRecov.OVERDUE_LVL      := ix.OVERDUE_LVL;
          w_InterestWiseRecov.CUM_PRIN_INST_OV := ix.cum_prin_inst_ov;
          w_InterestWiseRecov.CUM_INT_INST_OV  := ix.cum_int_inst_ov;
          w_InterestWiseRecov.CUR_IDCP_AMT     := ix.cur_idcp_amt;
          w_InterestWiseRecov.CUM_PEN_INT_AMT  := ix.cum_pen_int_amt;
          w_InterestWiseRecov.Q_TOTAL          := ix.q_total;
          w_InterestWiseRecov.RECOVERABLE_LVL  := ix.RECOVERABLE_LVL;
          w_InterestWiseRecov.CUR_PRIN_REAL    := ix.cur_prin_real;
          w_InterestWiseRecov.CUR_INT_REAL     := ix.cur_int_real;
          w_InterestWiseRecov.R_TOTAL          := ix.r_total;
          w_InterestWiseRecov.QR_TOTAL         := ix.QR_TOTAL;
        
          pipe row(w_InterestWiseRecov);
        end loop;
      else
        for ix in (SELECT lm.int_rate,
                          'Overdue Amount   as on : ' || '30/06/' ||
                          substr(p_fin_year, 6, 4) AS OVERDUE_LVL,
                          SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                          NVL(yr.cum_int_inst_ov, 0)),
                                     -1,
                                     0,
                                     NVL(yr.cum_prin_inst_ov, 0))) AS cum_prin_inst_ov, -- column # 2   
                          SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                          NVL(yr.cum_int_inst_ov, 0)),
                                     -1,
                                     0,
                                     NVL(yr.cum_n_int_inst_ov, 0))) AS cum_int_inst_ov, -- column # 3  
                          SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                          NVL(yr.cum_int_inst_ov, 0)),
                                     -1,
                                     0,
                                     NVL(yr.cum_lump_inst, 0))) AS cur_idcp_amt, --  column # 4 
                          SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                          NVL(yr.cum_int_inst_ov, 0)),
                                     -1,
                                     0,
                                     NVL(yr.cum_pen_int_amt, 0))) AS cum_pen_int_amt, -- column # 5
                          SUM((DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                           NVL(yr.cum_int_inst_ov, 0)),
                                      -1,
                                      0,
                                      NVL(yr.cum_prin_inst_ov, 0)) +
                              DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                           NVL(yr.cum_int_inst_ov, 0)),
                                      -1,
                                      0,
                                      NVL(yr.cum_n_int_inst_ov, 0)) +
                              DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                           NVL(yr.cum_int_inst_ov, 0)),
                                      -1,
                                      0,
                                      NVL(yr.cum_lump_inst, 0)) +
                              DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                           NVL(yr.cum_int_inst_ov, 0)),
                                      -1,
                                      0,
                                      NVL(yr.cum_pen_int_amt, 0)))) AS q_total, -- column # 6 
                          ('FallDue Amount (Recoverable  during) : ' ||
                          substr(p_fin_year, 6, 4) || '-' ||
                          to_char(to_number(substr(p_fin_year, 6, 4) + 1))) AS RECOVERABLE_LVL,
                          SUM(NVL(yr.Fur_prin_fall_due, 0)) AS cur_prin_real, --  column # 7 
                          SUM(NVL(yr.Fur_int_fall_due, 0)) AS cur_int_real, --  column # 8 
                          SUM(NVL(yr.Fur_prin_fall_due, 0) +
                              NVL(yr.Fur_int_fall_due, 0)) AS r_total, --  column # 9 
                          ((SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                            NVL(yr.cum_int_inst_ov, 0)),
                                       -1,
                                       0,
                                       NVL(yr.cum_prin_inst_ov, 0)))) + --   +2 
                          (SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                            NVL(yr.cum_int_inst_ov, 0)),
                                       -1,
                                       0,
                                       NVL(yr.cum_n_int_inst_ov, 0)))) + --   +3
                          (SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                            NVL(yr.cum_int_inst_ov, 0)),
                                       -1,
                                       0,
                                       NVL(yr.cum_lump_inst, 0)))) + --    +4 
                          (SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                            NVL(yr.cum_int_inst_ov, 0)),
                                       -1,
                                       0,
                                       NVL(yr.cum_pen_int_amt, 0)))) + --   +5
                          (SUM(NVL(yr.Fur_prin_fall_due, 0))) + --  +7 
                          (SUM(NVL(yr.Fur_int_fall_due, 0)))) AS QR_TOTAL --  +8 ,                   column # 10= (2+3+4+5+7+8)                       
                     FROM tmp_rpt_bal@olddb yr, loan_mas@olddb lm
                    WHERE lm.LOAN_ACTIVE = 'Y'
                      AND lm.loc_code = yr.loc_code
                      AND yr.loan_code = lm.loan_code
                      AND lm.loan_type = p_type
                      AND lm.loc_code = p_branch_code
                      AND yr.fin_year = p_fin_year
                    GROUP BY yr.loc_code, lm.loan_type, lm.int_rate
                    ORDER BY yr.loc_code) loop
        
          w_InterestWiseRecov.INT_RATE         := ix.int_rate;
          w_InterestWiseRecov.OVERDUE_LVL      := ix.OVERDUE_LVL;
          w_InterestWiseRecov.CUM_PRIN_INST_OV := ix.cum_prin_inst_ov;
          w_InterestWiseRecov.CUM_INT_INST_OV  := ix.cum_int_inst_ov;
          w_InterestWiseRecov.CUR_IDCP_AMT     := ix.cur_idcp_amt;
          w_InterestWiseRecov.CUM_PEN_INT_AMT  := ix.cum_pen_int_amt;
          w_InterestWiseRecov.Q_TOTAL          := ix.q_total;
          w_InterestWiseRecov.RECOVERABLE_LVL  := ix.RECOVERABLE_LVL;
          w_InterestWiseRecov.CUR_PRIN_REAL    := ix.cur_prin_real;
          w_InterestWiseRecov.CUR_INT_REAL     := ix.cur_int_real;
          w_InterestWiseRecov.R_TOTAL          := ix.r_total;
          w_InterestWiseRecov.QR_TOTAL         := ix.QR_TOTAL;
        
          pipe row(w_InterestWiseRecov);
        end loop;
      end if;
    elsif p_nature = 'GOV' then
      if p_printType = 'F' then
      
        for ix in (SELECT lm.int_rate,
                          'Overdue Amount   as on : ' || '30/06/' ||
                          substr(p_fin_year, 6, 4) AS OVERDUE_LVL,
                          SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                          NVL(yr.cum_int_inst_ov, 0)),
                                     -1,
                                     0,
                                     NVL(yr.cum_prin_inst_ov, 0))) AS cum_prin_inst_ov, -- column # 2   
                          SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                          NVL(yr.cum_int_inst_ov, 0)),
                                     -1,
                                     0,
                                     NVL(yr.cum_n_int_inst_ov, 0))) AS cum_int_inst_ov, -- column # 3  
                          SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                          NVL(yr.cum_int_inst_ov, 0)),
                                     -1,
                                     0,
                                     NVL(yr.cum_lump_inst, 0))) AS cur_idcp_amt, --  column # 4 
                          SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                          NVL(yr.cum_int_inst_ov, 0)),
                                     -1,
                                     0,
                                     NVL(yr.cum_pen_int_amt, 0))) AS cum_pen_int_amt, -- column # 5
                          SUM((DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                           NVL(yr.cum_int_inst_ov, 0)),
                                      -1,
                                      0,
                                      NVL(yr.cum_prin_inst_ov, 0)) +
                              DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                           NVL(yr.cum_int_inst_ov, 0)),
                                      -1,
                                      0,
                                      NVL(yr.cum_n_int_inst_ov, 0)) +
                              DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                           NVL(yr.cum_int_inst_ov, 0)),
                                      -1,
                                      0,
                                      NVL(yr.cum_lump_inst, 0)) +
                              DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                           NVL(yr.cum_int_inst_ov, 0)),
                                      -1,
                                      0,
                                      NVL(yr.cum_pen_int_amt, 0)))) AS q_total, -- column # 6 
                          ('FallDue Amount (Recoverable  during) : ' ||
                          substr(p_fin_year, 6, 4) || '-' ||
                          to_char(to_number(substr(p_fin_year, 6, 4) + 1))) AS RECOVERABLE_LVL,
                          SUM(NVL(yr.Fur_prin_fall_due, 0)) AS cur_prin_real, --  column # 7 
                          SUM(NVL(yr.Fur_int_fall_due, 0)) AS cur_int_real, --  column # 8 
                          SUM(NVL(yr.Fur_prin_fall_due, 0) +
                              NVL(yr.Fur_int_fall_due, 0)) AS r_total, --  column # 9 
                          ((SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                            NVL(yr.cum_int_inst_ov, 0)),
                                       -1,
                                       0,
                                       NVL(yr.cum_prin_inst_ov, 0)))) + --   +2 
                          (SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                            NVL(yr.cum_int_inst_ov, 0)),
                                       -1,
                                       0,
                                       NVL(yr.cum_n_int_inst_ov, 0)))) + --   +3
                          (SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                            NVL(yr.cum_int_inst_ov, 0)),
                                       -1,
                                       0,
                                       NVL(yr.cum_lump_inst, 0)))) + --    +4 
                          (SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                            NVL(yr.cum_int_inst_ov, 0)),
                                       -1,
                                       0,
                                       NVL(yr.cum_pen_int_amt, 0)))) + --   +5
                          (SUM(NVL(yr.Fur_prin_fall_due, 0))) + --  +7 
                          (SUM(NVL(yr.Fur_int_fall_due, 0)))) AS QR_TOTAL --  +8 ,                   column # 10= (2+3+4+5+7+8)                       
                     FROM yr_end_bal@govdb yr, loan_mas@govdb lm
                    WHERE lm.LOAN_ACTIVE = 'Y'
                      AND lm.loc_code = yr.loc_code
                      AND yr.loan_code = lm.loan_code
                      AND lm.loan_type = p_type
                      AND lm.loc_code = p_branch_code
                      and substr(lm.loan_code, 13, 1) = p_product
                      AND yr.fin_year = p_fin_year
                    GROUP BY yr.loc_code, lm.loan_type, lm.int_rate
                    ORDER BY yr.loc_code) loop
        
          w_InterestWiseRecov.INT_RATE         := ix.int_rate;
          w_InterestWiseRecov.OVERDUE_LVL      := ix.OVERDUE_LVL;
          w_InterestWiseRecov.CUM_PRIN_INST_OV := ix.cum_prin_inst_ov;
          w_InterestWiseRecov.CUM_INT_INST_OV  := ix.cum_int_inst_ov;
          w_InterestWiseRecov.CUR_IDCP_AMT     := ix.cur_idcp_amt;
          w_InterestWiseRecov.CUM_PEN_INT_AMT  := ix.cum_pen_int_amt;
          w_InterestWiseRecov.Q_TOTAL          := ix.q_total;
          w_InterestWiseRecov.RECOVERABLE_LVL  := ix.RECOVERABLE_LVL;
          w_InterestWiseRecov.CUR_PRIN_REAL    := ix.cur_prin_real;
          w_InterestWiseRecov.CUR_INT_REAL     := ix.cur_int_real;
          w_InterestWiseRecov.R_TOTAL          := ix.r_total;
          w_InterestWiseRecov.QR_TOTAL         := ix.QR_TOTAL;
        
          pipe row(w_InterestWiseRecov);
        end loop;
      else
        for ix in (SELECT lm.int_rate,
                          'Overdue Amount   as on : ' || '30/06/' ||
                          substr(p_fin_year, 6, 4) AS OVERDUE_LVL,
                          SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                          NVL(yr.cum_int_inst_ov, 0)),
                                     -1,
                                     0,
                                     NVL(yr.cum_prin_inst_ov, 0))) AS cum_prin_inst_ov, -- column # 2   
                          SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                          NVL(yr.cum_int_inst_ov, 0)),
                                     -1,
                                     0,
                                     NVL(yr.cum_n_int_inst_ov, 0))) AS cum_int_inst_ov, -- column # 3  
                          SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                          NVL(yr.cum_int_inst_ov, 0)),
                                     -1,
                                     0,
                                     NVL(yr.cum_lump_inst, 0))) AS cur_idcp_amt, --  column # 4 
                          SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                          NVL(yr.cum_int_inst_ov, 0)),
                                     -1,
                                     0,
                                     NVL(yr.cum_pen_int_amt, 0))) AS cum_pen_int_amt, -- column # 5
                          SUM((DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                           NVL(yr.cum_int_inst_ov, 0)),
                                      -1,
                                      0,
                                      NVL(yr.cum_prin_inst_ov, 0)) +
                              DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                           NVL(yr.cum_int_inst_ov, 0)),
                                      -1,
                                      0,
                                      NVL(yr.cum_n_int_inst_ov, 0)) +
                              DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                           NVL(yr.cum_int_inst_ov, 0)),
                                      -1,
                                      0,
                                      NVL(yr.cum_lump_inst, 0)) +
                              DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                           NVL(yr.cum_int_inst_ov, 0)),
                                      -1,
                                      0,
                                      NVL(yr.cum_pen_int_amt, 0)))) AS q_total, -- column # 6 
                          ('FallDue Amount (Recoverable  during) : ' ||
                          substr(p_fin_year, 6, 4) || '-' ||
                          to_char(to_number(substr(p_fin_year, 6, 4) + 1))) AS RECOVERABLE_LVL,
                          SUM(NVL(yr.Fur_prin_fall_due, 0)) AS cur_prin_real, --  column # 7 
                          SUM(NVL(yr.Fur_int_fall_due, 0)) AS cur_int_real, --  column # 8 
                          SUM(NVL(yr.Fur_prin_fall_due, 0) +
                              NVL(yr.Fur_int_fall_due, 0)) AS r_total, --  column # 9 
                          ((SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                            NVL(yr.cum_int_inst_ov, 0)),
                                       -1,
                                       0,
                                       NVL(yr.cum_prin_inst_ov, 0)))) + --   +2 
                          (SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                            NVL(yr.cum_int_inst_ov, 0)),
                                       -1,
                                       0,
                                       NVL(yr.cum_n_int_inst_ov, 0)))) + --   +3
                          (SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                            NVL(yr.cum_int_inst_ov, 0)),
                                       -1,
                                       0,
                                       NVL(yr.cum_lump_inst, 0)))) + --    +4 
                          (SUM(DECODE(SIGN(NVL(yr.cum_prin_inst_ov, 0) +
                                            NVL(yr.cum_int_inst_ov, 0)),
                                       -1,
                                       0,
                                       NVL(yr.cum_pen_int_amt, 0)))) + --   +5
                          (SUM(NVL(yr.Fur_prin_fall_due, 0))) + --  +7 
                          (SUM(NVL(yr.Fur_int_fall_due, 0)))) AS QR_TOTAL --  +8 ,                   column # 10= (2+3+4+5+7+8)                       
                     FROM tmp_rpt_bal@govdb yr, loan_mas@govdb lm
                    WHERE lm.LOAN_ACTIVE = 'Y'
                      AND lm.loc_code = yr.loc_code
                      AND yr.loan_code = lm.loan_code
                      AND lm.loan_type = p_type
                      and substr(lm.loan_code, 13, 1) = p_product
                      AND lm.loc_code = p_branch_code
                      AND yr.fin_year = p_fin_year
                    GROUP BY yr.loc_code, lm.loan_type, lm.int_rate
                    ORDER BY yr.loc_code) loop
        
          w_InterestWiseRecov.INT_RATE         := ix.int_rate;
          w_InterestWiseRecov.OVERDUE_LVL      := ix.OVERDUE_LVL;
          w_InterestWiseRecov.CUM_PRIN_INST_OV := ix.cum_prin_inst_ov;
          w_InterestWiseRecov.CUM_INT_INST_OV  := ix.cum_int_inst_ov;
          w_InterestWiseRecov.CUR_IDCP_AMT     := ix.cur_idcp_amt;
          w_InterestWiseRecov.CUM_PEN_INT_AMT  := ix.cum_pen_int_amt;
          w_InterestWiseRecov.Q_TOTAL          := ix.q_total;
          w_InterestWiseRecov.RECOVERABLE_LVL  := ix.RECOVERABLE_LVL;
          w_InterestWiseRecov.CUR_PRIN_REAL    := ix.cur_prin_real;
          w_InterestWiseRecov.CUR_INT_REAL     := ix.cur_int_real;
          w_InterestWiseRecov.R_TOTAL          := ix.r_total;
          w_InterestWiseRecov.QR_TOTAL         := ix.QR_TOTAL;
        
          pipe row(w_InterestWiseRecov);
        end loop;
      end if;
    
    elsif p_nature = 'EMI' then
      if p_printType = 'F' then
      
        for ix in (SELECT lm.int_rate,
                          'Overdue Amount   as on : ' || '30/06/' ||
                          substr(p_fin_year, 6, 4) AS OVERDUE_LVL,
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 cum_prin_inst_ov
                                else
                                 0
                              end) AS cum_prin_inst_ov, -- column # 2   
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 cum_n_int_inst_ov
                                else
                                 0
                              end) AS cum_n_int_inst_ov, -- column # 3  
                          
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 NVL(yr.cum_lump_inst, 0)
                                else
                                 0
                              end) AS cur_idcp_amt, -- column # 5
                          
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 NVL(yr.cum_pen_int_amt, 0)
                                else
                                 0
                              end) AS cum_pen_int_amt, -- column # 5
                          
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 NVL(yr.cum_pen_int_amt, 0) +
                                 NVL(yr.cum_lump_inst, 0) + cum_prin_inst_ov +
                                 cum_n_int_inst_ov
                                else
                                 0
                              end) AS q_total, -- column # 6 
                          
                          ('FallDue Amount (Recoverable  during) : ' ||
                          substr(p_fin_year, 6, 4) || '-' ||
                          to_char(to_number(substr(p_fin_year, 6, 4) + 1))) AS RECOVERABLE_LVL,
                          SUM(NVL(yr.Fur_prin_fall_due, 0)) AS cur_prin_real, --  column # 7 
                          SUM(NVL(yr.Fur_int_fall_due, 0)) AS cur_int_real, --  column # 8 
                          SUM(NVL(yr.Fur_prin_fall_due, 0) +
                              NVL(yr.Fur_int_fall_due, 0)) AS r_total, --  column # 9 
                          (SUM(case
                                 when yr.repay_date is not null and
                                      cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                  NVL(yr.cum_pen_int_amt, 0) +
                                  NVL(yr.cum_lump_inst, 0) + cum_prin_inst_ov +
                                  cum_n_int_inst_ov
                                 else
                                  0
                               end) + --  +7 
                          (SUM(NVL(yr.Fur_int_fall_due, 0))) +
                          SUM(NVL(yr.Fur_prin_fall_due, 0))) AS QR_TOTAL --  +8 ,                   column # 10= (2+3+4+5+7+8)                       
                     FROM yr_end_bal@emidb yr, loan_mas@emidb lm
                    WHERE lm.LOAN_ACTIVE = 'Y'
                      AND lm.loc_code = yr.loc_code
                      AND yr.loan_code = lm.loan_code
                      AND lm.loan_type = p_type
                      AND lm.loc_code = p_branch_code
                      and substr(lm.loan_code, 13, 1) = p_product
                      AND yr.fin_year = p_fin_year
                    GROUP BY yr.loc_code, lm.loan_type, lm.int_rate
                    ORDER BY yr.loc_code) loop
        
          w_InterestWiseRecov.INT_RATE         := ix.int_rate;
          w_InterestWiseRecov.OVERDUE_LVL      := ix.OVERDUE_LVL;
          w_InterestWiseRecov.CUM_PRIN_INST_OV := ix.cum_prin_inst_ov;
          w_InterestWiseRecov.CUM_INT_INST_OV  := ix.cum_n_int_inst_ov;
          w_InterestWiseRecov.CUR_IDCP_AMT     := ix.cur_idcp_amt;
          w_InterestWiseRecov.CUM_PEN_INT_AMT  := ix.cum_pen_int_amt;
          w_InterestWiseRecov.Q_TOTAL          := ix.q_total;
          w_InterestWiseRecov.RECOVERABLE_LVL  := ix.RECOVERABLE_LVL;
          w_InterestWiseRecov.CUR_PRIN_REAL    := ix.cur_prin_real;
          w_InterestWiseRecov.CUR_INT_REAL     := ix.cur_int_real;
          w_InterestWiseRecov.R_TOTAL          := ix.r_total;
          w_InterestWiseRecov.QR_TOTAL         := ix.QR_TOTAL;
        
          pipe row(w_InterestWiseRecov);
        end loop;
      else
        for ix in (SELECT lm.int_rate,
                          'Overdue Amount   as on : ' || '30/06/' ||
                          substr(p_fin_year, 6, 4) AS OVERDUE_LVL,
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 cum_prin_inst_ov
                                else
                                 0
                              end) AS cum_prin_inst_ov, -- column # 2   
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 cum_n_int_inst_ov
                                else
                                 0
                              end) AS cum_n_int_inst_ov, -- column # 3  
                          
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 NVL(yr.cum_lump_inst, 0)
                                else
                                 0
                              end) AS cur_idcp_amt, -- column # 5
                          
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 NVL(yr.cum_pen_int_amt, 0)
                                else
                                 0
                              end) AS cum_pen_int_amt, -- column # 5
                          
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 NVL(yr.cum_pen_int_amt, 0) +
                                 NVL(yr.cum_lump_inst, 0) + cum_prin_inst_ov +
                                 cum_n_int_inst_ov
                                else
                                 0
                              end) AS q_total, -- column # 6 
                          
                          ('FallDue Amount (Recoverable  during) : ' ||
                          substr(p_fin_year, 6, 4) || '-' ||
                          to_char(to_number(substr(p_fin_year, 6, 4) + 1))) AS RECOVERABLE_LVL,
                          SUM(NVL(yr.Fur_prin_fall_due, 0)) AS cur_prin_real, --  column # 7 
                          SUM(NVL(yr.Fur_int_fall_due, 0)) AS cur_int_real, --  column # 8 
                          SUM(NVL(yr.Fur_prin_fall_due, 0) +
                              NVL(yr.Fur_int_fall_due, 0)) AS r_total, --  column # 9 
                          (SUM(case
                                 when yr.repay_date is not null and
                                      cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                  NVL(yr.cum_pen_int_amt, 0) +
                                  NVL(yr.cum_lump_inst, 0) + cum_prin_inst_ov +
                                  cum_n_int_inst_ov
                                 else
                                  0
                               end) + --  +7 
                          (SUM(NVL(yr.Fur_int_fall_due, 0))) +
                          SUM(NVL(yr.Fur_prin_fall_due, 0))) AS QR_TOTAL --  +8 ,                   column # 10= (2+3+4+5+7+8)                       
                     FROM tmp_rpt_bal@emidb yr, loan_mas@emidb lm
                    WHERE lm.LOAN_ACTIVE = 'Y'
                      AND lm.loc_code = yr.loc_code
                      AND yr.loan_code = lm.loan_code
                      AND lm.loan_type = p_type
                      AND lm.loc_code = p_branch_code
                      and substr(lm.loan_code, 13, 1) = p_product
                      AND yr.fin_year = p_fin_year
                    GROUP BY yr.loc_code, lm.loan_type, lm.int_rate
                    ORDER BY yr.loc_code) loop
        
          w_InterestWiseRecov.INT_RATE         := ix.int_rate;
          w_InterestWiseRecov.OVERDUE_LVL      := ix.OVERDUE_LVL;
          w_InterestWiseRecov.CUM_PRIN_INST_OV := ix.cum_prin_inst_ov;
          w_InterestWiseRecov.CUM_INT_INST_OV  := ix.cum_n_int_inst_ov;
          w_InterestWiseRecov.CUR_IDCP_AMT     := ix.cur_idcp_amt;
          w_InterestWiseRecov.CUM_PEN_INT_AMT  := ix.cum_pen_int_amt;
          w_InterestWiseRecov.Q_TOTAL          := ix.q_total;
          w_InterestWiseRecov.RECOVERABLE_LVL  := ix.RECOVERABLE_LVL;
          w_InterestWiseRecov.CUR_PRIN_REAL    := ix.cur_prin_real;
          w_InterestWiseRecov.CUR_INT_REAL     := ix.cur_int_real;
          w_InterestWiseRecov.R_TOTAL          := ix.r_total;
          w_InterestWiseRecov.QR_TOTAL         := ix.QR_TOTAL;
        
          pipe row(w_InterestWiseRecov);
        end loop;
      end if;
    
    elsif p_nature = 'OCR' then
      if p_printType = 'F' then
      
        for ix in (SELECT lm.int_rate,
                          'Overdue Amount   as on : ' || '30/06/' ||
                          substr(p_fin_year, 6, 4) AS OVERDUE_LVL,
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 cum_prin_inst_ov
                                else
                                 0
                              end) AS cum_prin_inst_ov, -- column # 2   
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 cum_n_int_inst_ov
                                else
                                 0
                              end) AS cum_n_int_inst_ov, -- column # 3  
                          
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 NVL(yr.cum_lump_inst, 0)
                                else
                                 0
                              end) AS cur_idcp_amt, -- column # 5
                          
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 NVL(yr.cum_pen_int_amt, 0)
                                else
                                 0
                              end) AS cum_pen_int_amt, -- column # 5
                          
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 NVL(yr.cum_pen_int_amt, 0) +
                                 NVL(yr.cum_lump_inst, 0) + cum_prin_inst_ov +
                                 cum_n_int_inst_ov
                                else
                                 0
                              end) AS q_total, -- column # 6 
                          
                          ('FallDue Amount (Recoverable  during) : ' ||
                          substr(p_fin_year, 6, 4) || '-' ||
                          to_char(to_number(substr(p_fin_year, 6, 4) + 1))) AS RECOVERABLE_LVL,
                          SUM(NVL(yr.Fur_prin_fall_due, 0)) AS cur_prin_real, --  column # 7 
                          SUM(NVL(yr.Fur_int_fall_due, 0)) AS cur_int_real, --  column # 8 
                          SUM(NVL(yr.Fur_prin_fall_due, 0) +
                              NVL(yr.Fur_int_fall_due, 0)) AS r_total, --  column # 9 
                          (SUM(case
                                 when yr.repay_date is not null and
                                      cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                  NVL(yr.cum_pen_int_amt, 0) +
                                  NVL(yr.cum_lump_inst, 0) + cum_prin_inst_ov +
                                  cum_n_int_inst_ov
                                 else
                                  0
                               end) + --  +7 
                          (SUM(NVL(yr.Fur_int_fall_due, 0))) +
                          SUM(NVL(yr.Fur_prin_fall_due, 0))) AS QR_TOTAL --  +8 ,                   column # 10= (2+3+4+5+7+8)                       
                     FROM yr_end_bal@ocrdb yr, loan_mas@ocrdb lm
                    WHERE lm.LOAN_ACTIVE = 'Y'
                      AND lm.loc_code = yr.loc_code
                      AND yr.loan_code = lm.loan_code
                      AND lm.loan_type = p_type
                      AND lm.loc_code = p_branch_code
                      and substr(lm.loan_code, 13, 1) = p_product
                      AND yr.fin_year = p_fin_year
                    GROUP BY yr.loc_code, lm.loan_type, lm.int_rate
                    ORDER BY yr.loc_code) loop
        
          w_InterestWiseRecov.INT_RATE         := ix.int_rate;
          w_InterestWiseRecov.OVERDUE_LVL      := ix.OVERDUE_LVL;
          w_InterestWiseRecov.CUM_PRIN_INST_OV := ix.cum_prin_inst_ov;
          w_InterestWiseRecov.CUM_INT_INST_OV  := ix.cum_n_int_inst_ov;
          w_InterestWiseRecov.CUR_IDCP_AMT     := ix.cur_idcp_amt;
          w_InterestWiseRecov.CUM_PEN_INT_AMT  := ix.cum_pen_int_amt;
          w_InterestWiseRecov.Q_TOTAL          := ix.q_total;
          w_InterestWiseRecov.RECOVERABLE_LVL  := ix.RECOVERABLE_LVL;
          w_InterestWiseRecov.CUR_PRIN_REAL    := ix.cur_prin_real;
          w_InterestWiseRecov.CUR_INT_REAL     := ix.cur_int_real;
          w_InterestWiseRecov.R_TOTAL          := ix.r_total;
          w_InterestWiseRecov.QR_TOTAL         := ix.QR_TOTAL;
        
          pipe row(w_InterestWiseRecov);
        end loop;
      else
        for ix in (SELECT lm.int_rate,
                          'Overdue Amount   as on : ' || '30/06/' ||
                          substr(p_fin_year, 6, 4) AS OVERDUE_LVL,
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 cum_prin_inst_ov
                                else
                                 0
                              end) AS cum_prin_inst_ov, -- column # 2   
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 cum_n_int_inst_ov
                                else
                                 0
                              end) AS cum_n_int_inst_ov, -- column # 3  
                          
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 NVL(yr.cum_lump_inst, 0)
                                else
                                 0
                              end) AS cur_idcp_amt, -- column # 5
                          
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 NVL(yr.cum_pen_int_amt, 0)
                                else
                                 0
                              end) AS cum_pen_int_amt, -- column # 5
                          
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 NVL(yr.cum_pen_int_amt, 0) +
                                 NVL(yr.cum_lump_inst, 0) + cum_prin_inst_ov +
                                 cum_n_int_inst_ov
                                else
                                 0
                              end) AS q_total, -- column # 6 
                          
                          ('FallDue Amount (Recoverable  during) : ' ||
                          substr(p_fin_year, 6, 4) || '-' ||
                          to_char(to_number(substr(p_fin_year, 6, 4) + 1))) AS RECOVERABLE_LVL,
                          SUM(NVL(yr.Fur_prin_fall_due, 0)) AS cur_prin_real, --  column # 7 
                          SUM(NVL(yr.Fur_int_fall_due, 0)) AS cur_int_real, --  column # 8 
                          SUM(NVL(yr.Fur_prin_fall_due, 0) +
                              NVL(yr.Fur_int_fall_due, 0)) AS r_total, --  column # 9 
                          (SUM(case
                                 when yr.repay_date is not null and
                                      cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                  NVL(yr.cum_pen_int_amt, 0) +
                                  NVL(yr.cum_lump_inst, 0) + cum_prin_inst_ov +
                                  cum_n_int_inst_ov
                                 else
                                  0
                               end) + --  +7 
                          (SUM(NVL(yr.Fur_int_fall_due, 0))) +
                          SUM(NVL(yr.Fur_prin_fall_due, 0))) AS QR_TOTAL --  +8 ,                   column # 10= (2+3+4+5+7+8)                       
                     FROM tmp_rpt_bal@ocrdb yr, loan_mas@ocrdb lm
                    WHERE lm.LOAN_ACTIVE = 'Y'
                      AND lm.loc_code = yr.loc_code
                      AND yr.loan_code = lm.loan_code
                      AND lm.loan_type = p_type
                      AND lm.loc_code = p_branch_code
                      and substr(lm.loan_code, 13, 1) = p_product
                      AND yr.fin_year = p_fin_year
                    GROUP BY yr.loc_code, lm.loan_type, lm.int_rate
                    ORDER BY yr.loc_code) loop
        
          w_InterestWiseRecov.INT_RATE         := ix.int_rate;
          w_InterestWiseRecov.OVERDUE_LVL      := ix.OVERDUE_LVL;
          w_InterestWiseRecov.CUM_PRIN_INST_OV := ix.cum_prin_inst_ov;
          w_InterestWiseRecov.CUM_INT_INST_OV  := ix.cum_n_int_inst_ov;
          w_InterestWiseRecov.CUR_IDCP_AMT     := ix.cur_idcp_amt;
          w_InterestWiseRecov.CUM_PEN_INT_AMT  := ix.cum_pen_int_amt;
          w_InterestWiseRecov.Q_TOTAL          := ix.q_total;
          w_InterestWiseRecov.RECOVERABLE_LVL  := ix.RECOVERABLE_LVL;
          w_InterestWiseRecov.CUR_PRIN_REAL    := ix.cur_prin_real;
          w_InterestWiseRecov.CUR_INT_REAL     := ix.cur_int_real;
          w_InterestWiseRecov.R_TOTAL          := ix.r_total;
          w_InterestWiseRecov.QR_TOTAL         := ix.QR_TOTAL;
        
          pipe row(w_InterestWiseRecov);
        end loop;
      end if;
    elsif p_nature = 'ISF' then
      if p_printType = 'F' then
      
        for ix in (SELECT lm.int_rate,
                          'Overdue Amount   as on : ' || '30/06/' ||
                          substr(p_fin_year, 6, 4) AS OVERDUE_LVL,
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 cum_prin_inst_ov
                                else
                                 0
                              end) AS cum_prin_inst_ov, -- column # 2   
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 cum_n_int_inst_ov
                                else
                                 0
                              end) AS cum_n_int_inst_ov, -- column # 3  
                          
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 NVL(yr.cum_lump_inst, 0)
                                else
                                 0
                              end) AS cur_idcp_amt, -- column # 5
                          
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 NVL(yr.cum_pen_int_amt, 0)
                                else
                                 0
                              end) AS cum_pen_int_amt, -- column # 5
                          
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 NVL(yr.cum_pen_int_amt, 0) +
                                 NVL(yr.cum_lump_inst, 0) + cum_prin_inst_ov +
                                 cum_n_int_inst_ov
                                else
                                 0
                              end) AS q_total, -- column # 6 
                          
                          ('FallDue Amount (Recoverable  during) : ' ||
                          substr(p_fin_year, 6, 4) || '-' ||
                          to_char(to_number(substr(p_fin_year, 6, 4) + 1))) AS RECOVERABLE_LVL,
                          SUM(NVL(yr.Fur_prin_fall_due, 0)) AS cur_prin_real, --  column # 7 
                          SUM(NVL(yr.Fur_int_fall_due, 0)) AS cur_int_real, --  column # 8 
                          SUM(NVL(yr.Fur_prin_fall_due, 0) +
                              NVL(yr.Fur_int_fall_due, 0)) AS r_total, --  column # 9 
                          (SUM(case
                                 when yr.repay_date is not null and
                                      cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                  NVL(yr.cum_pen_int_amt, 0) +
                                  NVL(yr.cum_lump_inst, 0) + cum_prin_inst_ov +
                                  cum_n_int_inst_ov
                                 else
                                  0
                               end) + --  +7 
                          (SUM(NVL(yr.Fur_int_fall_due, 0))) +
                          SUM(NVL(yr.Fur_prin_fall_due, 0))) AS QR_TOTAL --  +8 ,                   column # 10= (2+3+4+5+7+8)                       
                     FROM yr_end_bal@isfdb yr, loan_mas@isfdb lm
                    WHERE lm.LOAN_ACTIVE = 'Y'
                      AND lm.loc_code = yr.loc_code
                      AND yr.loan_code = lm.loan_code
                      AND lm.loan_type = p_type
                      AND lm.loc_code = p_branch_code
                      and substr(lm.loan_code, 13, 1) = p_product
                      AND yr.fin_year = p_fin_year
                    GROUP BY yr.loc_code, lm.loan_type, lm.int_rate
                    ORDER BY yr.loc_code) loop
        
          w_InterestWiseRecov.INT_RATE         := ix.int_rate;
          w_InterestWiseRecov.OVERDUE_LVL      := ix.OVERDUE_LVL;
          w_InterestWiseRecov.CUM_PRIN_INST_OV := ix.cum_prin_inst_ov;
          w_InterestWiseRecov.CUM_INT_INST_OV  := ix.cum_n_int_inst_ov;
          w_InterestWiseRecov.CUR_IDCP_AMT     := ix.cur_idcp_amt;
          w_InterestWiseRecov.CUM_PEN_INT_AMT  := ix.cum_pen_int_amt;
          w_InterestWiseRecov.Q_TOTAL          := ix.q_total;
          w_InterestWiseRecov.RECOVERABLE_LVL  := ix.RECOVERABLE_LVL;
          w_InterestWiseRecov.CUR_PRIN_REAL    := ix.cur_prin_real;
          w_InterestWiseRecov.CUR_INT_REAL     := ix.cur_int_real;
          w_InterestWiseRecov.R_TOTAL          := ix.r_total;
          w_InterestWiseRecov.QR_TOTAL         := ix.QR_TOTAL;
        
          pipe row(w_InterestWiseRecov);
        end loop;
      else
        for ix in (SELECT lm.int_rate,
                          'Overdue Amount   as on : ' || '30/06/' ||
                          substr(p_fin_year, 6, 4) AS OVERDUE_LVL,
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 cum_prin_inst_ov
                                else
                                 0
                              end) AS cum_prin_inst_ov, -- column # 2   
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 cum_n_int_inst_ov
                                else
                                 0
                              end) AS cum_n_int_inst_ov, -- column # 3  
                          
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 NVL(yr.cum_lump_inst, 0)
                                else
                                 0
                              end) AS cur_idcp_amt, -- column # 5
                          
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 NVL(yr.cum_pen_int_amt, 0)
                                else
                                 0
                              end) AS cum_pen_int_amt, -- column # 5
                          
                          SUM(case
                                when yr.repay_date is not null and
                                     cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                 NVL(yr.cum_pen_int_amt, 0) +
                                 NVL(yr.cum_lump_inst, 0) + cum_prin_inst_ov +
                                 cum_n_int_inst_ov
                                else
                                 0
                              end) AS q_total, -- column # 6 
                          
                          ('FallDue Amount (Recoverable  during) : ' ||
                          substr(p_fin_year, 6, 4) || '-' ||
                          to_char(to_number(substr(p_fin_year, 6, 4) + 1))) AS RECOVERABLE_LVL,
                          SUM(NVL(yr.Fur_prin_fall_due, 0)) AS cur_prin_real, --  column # 7 
                          SUM(NVL(yr.Fur_int_fall_due, 0)) AS cur_int_real, --  column # 8 
                          SUM(NVL(yr.Fur_prin_fall_due, 0) +
                              NVL(yr.Fur_int_fall_due, 0)) AS r_total, --  column # 9 
                          (SUM(case
                                 when yr.repay_date is not null and
                                      cum_prin_inst_ov + cum_n_int_inst_ov > 0 then
                                  NVL(yr.cum_pen_int_amt, 0) +
                                  NVL(yr.cum_lump_inst, 0) + cum_prin_inst_ov +
                                  cum_n_int_inst_ov
                                 else
                                  0
                               end) + --  +7 
                          (SUM(NVL(yr.Fur_int_fall_due, 0))) +
                          SUM(NVL(yr.Fur_prin_fall_due, 0))) AS QR_TOTAL --  +8 ,                   column # 10= (2+3+4+5+7+8)                       
                     FROM tmp_rpt_bal@isfdb yr, loan_mas@isfdb lm
                    WHERE lm.LOAN_ACTIVE = 'Y'
                      AND lm.loc_code = yr.loc_code
                      AND yr.loan_code = lm.loan_code
                      AND lm.loan_type = p_type
                      AND lm.loc_code = p_branch_code
                      and substr(lm.loan_code, 13, 1) = p_product
                      AND yr.fin_year = p_fin_year
                    GROUP BY yr.loc_code, lm.loan_type, lm.int_rate
                    ORDER BY yr.loc_code) loop
        
          w_InterestWiseRecov.INT_RATE         := ix.int_rate;
          w_InterestWiseRecov.OVERDUE_LVL      := ix.OVERDUE_LVL;
          w_InterestWiseRecov.CUM_PRIN_INST_OV := ix.cum_prin_inst_ov;
          w_InterestWiseRecov.CUM_INT_INST_OV  := ix.cum_n_int_inst_ov;
          w_InterestWiseRecov.CUR_IDCP_AMT     := ix.cur_idcp_amt;
          w_InterestWiseRecov.CUM_PEN_INT_AMT  := ix.cum_pen_int_amt;
          w_InterestWiseRecov.Q_TOTAL          := ix.q_total;
          w_InterestWiseRecov.RECOVERABLE_LVL  := ix.RECOVERABLE_LVL;
          w_InterestWiseRecov.CUR_PRIN_REAL    := ix.cur_prin_real;
          w_InterestWiseRecov.CUR_INT_REAL     := ix.cur_int_real;
          w_InterestWiseRecov.R_TOTAL          := ix.r_total;
          w_InterestWiseRecov.QR_TOTAL         := ix.QR_TOTAL;
        
          pipe row(w_InterestWiseRecov);
        end loop;
      end if;
    
    end if;
  
  end fn_get_InterestWiseRecovery;
  function fn_get_classification_account(p_branch_code in varchar2,
                                         p_product     in varchar2,
                                         p_type        in varchar2,
                                         p_nature      in varchar2,
                                         p_fin_year    in varchar2,
                                         p_printType   in varchar2)
    return v_classificationAccount
    pipelined is
    w_classificationAccount classificationAccount;
  begin
  
    select m.brn_name || ' (' || m.brn_code || ')'
      into w_classificationAccount.Branch_Name
      from prms_mbranch m
     where m.brn_code = p_branch_code;
  
    w_classificationAccount.Report_header := 'Loan classification report [' ||
                                             p_nature ||
                                             '] for the year of : ' ||
                                             p_fin_year;
  
    select decode(p_product,
                  '0',
                  'Deffered Loan',
                  '1',
                  'Nagarbondhu',
                  '2',
                  'Probashbondhu',
                  '3',
                  'Pallima',
                  '4',
                  'Abason Unnoyon',
                  '5',
                  'Abason Meramot',
                  '6',
                  'Flat Registration Reen',
                  '7',
                  'Krishok Abasan Reen',
                  '8',
                  'Govt. Loan',
                  '9',
                  'Housing Equipment Loan',
                  'Zero Equity House Loan') || ' (' || p_product || ')'
      into w_classificationAccount.Product
      from dual;
  
    if p_product = '0' then
      select decode(p_type, '1', 'General', '2', 'Multi')
        into w_classificationAccount.ProductType
        from dual;
    else
      select decode(p_type, '1', 'Single', '2', 'Group', '3', 'Flat')
        into w_classificationAccount.ProductType
        from dual;
    end if;
  
    if p_nature = 'GOV' then
      if p_printType = 'F' then
        for idx in (select y.loan_code,
                           m.name1,
                           y.LN_CRITERIA,
                           y.PREV_LN_CRITERIA,
                           CUM_PRIN_BAL + CUM_INT_BAL out_stat_bal,
                           CUR_INTCRGDEF_B deffered,
                           CUR_INT_REAL + CUR_PEN_REAL int_recovery,
                           CUR_INTSUSDEF_F int_sus_deffered,
                           CUR_INTSUSREC_G int_sus_recovery,
                           CUR_INTSUSDEF_F + CUR_INTSUSREC_G int_sus_total,
                           CUR_PROVISION_K provision,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  'S',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  0) AS resc_deffered,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  'S',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  0) AS resc_recovery,
                           CUR_INT_CHARGE + CUR_PEN_CHARGED+cur_idcp_amt resc_int_chrg,
                           CUR_PRIN_REAL + CUR_INT_REAL + CUR_PEN_REAL +
                           CUR_LUMP_REAL Tot_Recovery
                      from yr_end_bal@govdb y
                      join loan_mas@govdb m
                        on (y.loc_code = m.loc_code and
                           y.loan_code = m.loan_code)
                     where fin_year = p_fin_year
                       and y.loc_code = p_branch_code
                          --    and m.loan_active = 'Y'
                       and substr(y.loan_code, 1, 1) = p_type
                       and substr(y.loan_code, 13, 1) = p_product) loop
        
          w_classificationAccount.LOAN_CODE        := idx.loan_code;
          w_classificationAccount.Borrower_name    := idx.name1;
          w_classificationAccount.LN_CRITERIA      := idx.ln_criteria;
          w_classificationAccount.PREV_LN_CRITERIA := idx.prev_ln_criteria;
          w_classificationAccount.OUT_STAT_BAL     := idx.out_stat_bal;
          w_classificationAccount.DEFFERED         := idx.deffered;
          w_classificationAccount.INT_RECOVERY     := idx.int_recovery;
          w_classificationAccount.INT_SUS_DEFFERED := idx.int_sus_deffered;
          w_classificationAccount.INT_SUS_RECOVERY := idx.int_sus_recovery;
          w_classificationAccount.INT_SUS_TOTAL    := idx.int_sus_total;
          w_classificationAccount.PROVISION        := idx.provision;
          w_classificationAccount.RESC_DEFFERED    := idx.resc_deffered;
          w_classificationAccount.RESC_RECOVERY    := idx.resc_recovery;
          w_classificationAccount.RESC_INT_CHRG    := idx.resc_int_chrg;
          w_classificationAccount.TOT_RECOVERY     := idx.tot_recovery;
        
          pipe row(w_classificationAccount);
        
        end loop;
      else
        for idx in (select y.loan_code,
                           y.LN_CRITERIA,
                           m.name1,
                           y.PREV_LN_CRITERIA,
                           CUM_PRIN_BAL + CUM_INT_BAL out_stat_bal,
                           CUR_INTCRGDEF_B deffered,
                           CUR_INT_REAL + CUR_PEN_REAL int_recovery,
                           CUR_INTSUSDEF_F int_sus_deffered,
                           CUR_INTSUSREC_G int_sus_recovery,
                           CUR_INTSUSDEF_F + CUR_INTSUSREC_G int_sus_total,
                           CUR_PROVISION_K provision,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  'S',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  0) AS resc_deffered,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  'S',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  0) AS resc_recovery,
                           CUR_INT_CHARGE + CUR_PEN_CHARGED+cur_idcp_amt resc_int_chrg,
                           CUR_PRIN_REAL + CUR_INT_REAL + CUR_PEN_REAL +
                           CUR_LUMP_REAL Tot_Recovery
                      from tmp_rpt_bal@govdb y
                      join loan_mas@govdb m
                        on (y.loc_code = m.loc_code and
                           y.loan_code = m.loan_code)
                     where fin_year = p_fin_year
                       and y.loc_code = p_branch_code
                          --   and m.loan_active = 'Y'
                       and substr(y.loan_code, 1, 1) = p_type
                       and substr(y.loan_code, 13, 1) = p_product) loop
          w_classificationAccount.LOAN_CODE        := idx.loan_code;
          w_classificationAccount.Borrower_name    := idx.name1;
          w_classificationAccount.LN_CRITERIA      := idx.ln_criteria;
          w_classificationAccount.PREV_LN_CRITERIA := idx.prev_ln_criteria;
          w_classificationAccount.OUT_STAT_BAL     := idx.out_stat_bal;
          w_classificationAccount.DEFFERED         := idx.deffered;
          w_classificationAccount.INT_RECOVERY     := idx.int_recovery;
          w_classificationAccount.INT_SUS_DEFFERED := idx.int_sus_deffered;
          w_classificationAccount.INT_SUS_RECOVERY := idx.int_sus_recovery;
          w_classificationAccount.INT_SUS_TOTAL    := idx.int_sus_total;
          w_classificationAccount.PROVISION        := idx.provision;
          w_classificationAccount.RESC_DEFFERED    := idx.resc_deffered;
          w_classificationAccount.RESC_RECOVERY    := idx.resc_recovery;
          w_classificationAccount.RESC_INT_CHRG    := idx.resc_int_chrg;
          w_classificationAccount.TOT_RECOVERY     := idx.tot_recovery;
          pipe row(w_classificationAccount);
        
        end loop;
      
      end if;
    elsif p_nature = 'OLD' then
      if p_printType = 'F' then
        for idx in (select y.loan_code,
                           m.name1,
                           y.LN_CRITERIA,
                           y.PREV_LN_CRITERIA,
                           CUM_PRIN_BAL + CUM_INT_BAL out_stat_bal,
                           CUR_INTCRGDEF_B deffered,
                           CUR_INT_REAL + CUR_PEN_REAL int_recovery,
                           CUR_INTSUSDEF_F int_sus_deffered,
                           CUR_INTSUSREC_G int_sus_recovery,
                           CUR_INTSUSDEF_F + CUR_INTSUSREC_G int_sus_total,
                           CUR_PROVISION_K provision,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  'S',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  0) AS resc_deffered,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  'S',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  0) AS resc_recovery,
                           CUR_INT_CHARGE + CUR_PEN_CHARGED + cur_idcp_amt resc_int_chrg,
                           CUR_PRIN_REAL + CUR_INT_REAL + CUR_PEN_REAL +
                           CUR_LUMP_REAL Tot_Recovery
                      from yr_end_bal@olddb y
                      join loan_mas@olddb m
                        on (y.loc_code = m.loc_code and
                           y.loan_code = m.loan_code)
                     where fin_year = p_fin_year
                       and y.loc_code = p_branch_code
                          --   and m.loan_active = 'Y'
                       and substr(y.loan_code, 1, 1) = p_type) loop
        
          w_classificationAccount.LOAN_CODE := idx.loan_code;
          /*  begin
          select m.name1
            into w_classificationAccount.Borrower_name
            from loan_mas@olddb m
           where m.loc_code = p_branch_code
             and m.loan_code = idx.loan_code;
          exception when others then 
              w_classificationAccount.Borrower_name:=' * '; 
          end;*/
          w_classificationAccount.Borrower_name    := idx.name1;
          w_classificationAccount.LN_CRITERIA      := idx.ln_criteria;
          w_classificationAccount.PREV_LN_CRITERIA := idx.prev_ln_criteria;
          w_classificationAccount.OUT_STAT_BAL     := idx.out_stat_bal;
          w_classificationAccount.DEFFERED         := idx.deffered;
          w_classificationAccount.INT_RECOVERY     := idx.int_recovery;
          w_classificationAccount.INT_SUS_DEFFERED := idx.int_sus_deffered;
          w_classificationAccount.INT_SUS_RECOVERY := idx.int_sus_recovery;
          w_classificationAccount.INT_SUS_TOTAL    := idx.int_sus_total;
          w_classificationAccount.PROVISION        := idx.provision;
          w_classificationAccount.RESC_DEFFERED    := idx.resc_deffered;
          w_classificationAccount.RESC_RECOVERY    := idx.resc_recovery;
          w_classificationAccount.RESC_INT_CHRG    := idx.resc_int_chrg;
          w_classificationAccount.TOT_RECOVERY     := idx.tot_recovery;
        
          pipe row(w_classificationAccount);
        
        end loop;
      else
        for idx in (select y.loan_code,
                           y.LN_CRITERIA,
                           m.name1,
                           y.PREV_LN_CRITERIA,
                           CUM_PRIN_BAL + CUM_INT_BAL out_stat_bal,
                           CUR_INTCRGDEF_B deffered,
                           CUR_INT_REAL + CUR_PEN_REAL int_recovery,
                           CUR_INTSUSDEF_F int_sus_deffered,
                           CUR_INTSUSREC_G int_sus_recovery,
                           CUR_INTSUSDEF_F + CUR_INTSUSREC_G int_sus_total,
                           CUR_PROVISION_K provision,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  'S',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  0) AS resc_deffered,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  'S',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  0) AS resc_recovery,
                           CUR_INT_CHARGE + CUR_PEN_CHARGED resc_int_chrg,
                           CUR_PRIN_REAL + CUR_INT_REAL + CUR_PEN_REAL +
                           CUR_LUMP_REAL Tot_Recovery
                      from tmp_rpt_bal@olddb y
                      join loan_mas@olddb m
                        on (y.loc_code = m.loc_code and
                           y.loan_code = m.loan_code)
                     where fin_year = p_fin_year
                       and y.loc_code = p_branch_code
                          --   and m.loan_active = 'Y'
                       and substr(y.loan_code, 1, 1) = p_type) loop
          w_classificationAccount.LOAN_CODE        := idx.loan_code;
          w_classificationAccount.Borrower_name    := idx.name1;
          w_classificationAccount.LN_CRITERIA      := idx.ln_criteria;
          w_classificationAccount.PREV_LN_CRITERIA := idx.prev_ln_criteria;
          w_classificationAccount.OUT_STAT_BAL     := idx.out_stat_bal;
          w_classificationAccount.DEFFERED         := idx.deffered;
          w_classificationAccount.INT_RECOVERY     := idx.int_recovery;
          w_classificationAccount.INT_SUS_DEFFERED := idx.int_sus_deffered;
          w_classificationAccount.INT_SUS_RECOVERY := idx.int_sus_recovery;
          w_classificationAccount.INT_SUS_TOTAL    := idx.int_sus_total;
          w_classificationAccount.PROVISION        := idx.provision;
          w_classificationAccount.RESC_DEFFERED    := idx.resc_deffered;
          w_classificationAccount.RESC_RECOVERY    := idx.resc_recovery;
          w_classificationAccount.RESC_INT_CHRG    := idx.resc_int_chrg;
          w_classificationAccount.TOT_RECOVERY     := idx.tot_recovery;
          pipe row(w_classificationAccount);
        
        end loop;
      
      end if;
    elsif p_nature = 'EMI' then
      if p_printType = 'F' then
        for idx in (select y.loan_code,
                           m.name1,
                           y.LN_CRITERIA,
                           y.PREV_LN_CRITERIA,
                           CUM_PRIN_BAL + CUM_INT_BAL out_stat_bal,
                           CUR_INTCRGDEF_B deffered,
                           CUR_INT_REAL + CUR_PEN_REAL int_recovery,
                           
                           NVL(y.cur_intsusdef_f, 0) AS int_sus_deffered,
                           decode(y.ln_criteria,
                                  'SS',
                                  NVL(y.cum_int_bal, 0),
                                  'DF',
                                  NVL(y.cum_int_bal, 0),
                                  'BD',
                                  NVL(y.cum_int_bal, 0),
                                  0) AS int_sus_recovery,
                           decode(y.ln_criteria,
                                  'SS',
                                  NVL(y.cum_int_bal, 0),
                                  'DF',
                                  NVL(y.cum_int_bal, 0),
                                  'BD',
                                  NVL(y.cum_int_bal, 0),
                                  0) AS int_sus_total,
                           
                           CUR_PROVISION_K provision,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  'S',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  0) AS resc_deffered,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  'S',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  0) AS resc_recovery,
                           CUR_INT_CHARGE + CUR_PEN_CHARGED + cur_idcp_amt resc_int_chrg,
                           nvl((SELECT sum(nvl(r.real_amt, 0))
                                 FROM transaction@emidb r
                                WHERE r.loc_code = y.loc_code
                                  and r.loan_code = y.loan_code
                                  and r.fin_year = p_fin_year
                                  and r.trans_type = 'M'),
                               0) Tot_Recovery
                      from yr_end_bal@emidb y
                      join loan_mas@emidb m
                        on (y.loc_code = m.loc_code and
                           y.loan_code = m.loan_code)
                     where fin_year = p_fin_year
                       and y.loc_code = p_branch_code
                          --  and m.loan_active = 'Y'
                       and substr(y.loan_code, 1, 1) = p_type
                       and substr(y.loan_code, 13, 1) = p_product) loop
        
          w_classificationAccount.LOAN_CODE        := idx.loan_code;
          w_classificationAccount.Borrower_name    := idx.name1;
          w_classificationAccount.LN_CRITERIA      := idx.ln_criteria;
          w_classificationAccount.PREV_LN_CRITERIA := idx.prev_ln_criteria;
          w_classificationAccount.OUT_STAT_BAL     := idx.out_stat_bal;
          w_classificationAccount.DEFFERED         := idx.deffered;
          w_classificationAccount.INT_RECOVERY     := idx.int_recovery;
          w_classificationAccount.INT_SUS_DEFFERED := idx.int_sus_deffered;
          w_classificationAccount.INT_SUS_RECOVERY := idx.int_sus_recovery;
          w_classificationAccount.INT_SUS_TOTAL    := idx.int_sus_total;
          w_classificationAccount.PROVISION        := idx.provision;
          w_classificationAccount.RESC_DEFFERED    := idx.resc_deffered;
          w_classificationAccount.RESC_RECOVERY    := idx.resc_recovery;
          w_classificationAccount.RESC_INT_CHRG    := idx.resc_int_chrg;
          w_classificationAccount.TOT_RECOVERY     := idx.tot_recovery;
        
          pipe row(w_classificationAccount);
        
        end loop;
      else
        for idx in (select y.loan_code,
                           y.LN_CRITERIA,
                           m.name1,
                           y.PREV_LN_CRITERIA,
                           CUM_PRIN_BAL + CUM_INT_BAL out_stat_bal,
                           CUR_INTCRGDEF_B deffered,
                           CUR_INT_REAL + CUR_PEN_REAL int_recovery,
                           NVL(y.cur_intsusdef_f, 0) AS int_sus_deffered,
                           decode(y.ln_criteria,
                                  'SS',
                                  NVL(y.cum_int_bal, 0),
                                  'DF',
                                  NVL(y.cum_int_bal, 0),
                                  'BD',
                                  NVL(y.cum_int_bal, 0),
                                  0) AS int_sus_recovery,
                           decode(y.ln_criteria,
                                  'SS',
                                  NVL(y.cum_int_bal, 0),
                                  'DF',
                                  NVL(y.cum_int_bal, 0),
                                  'BD',
                                  NVL(y.cum_int_bal, 0),
                                  0) AS int_sus_total,
                           CUR_PROVISION_K provision,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  'S',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  0) AS resc_deffered,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  'S',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  0) AS resc_recovery,
                           CUR_INT_CHARGE + CUR_PEN_CHARGED + cur_idcp_amt resc_int_chrg,
                           nvl((SELECT sum(nvl(r.real_amt, 0))
                                 FROM rpt_to_date@emidb r
                                WHERE r.loc_code = y.loc_code
                                  and r.loan_code = y.loan_code
                                  and r.fin_year = p_fin_year
                                  and r.trans_type = 'M'),
                               0) Tot_Recovery
                      from tmp_rpt_bal@emidb y
                      join loan_mas@emidb m
                        on (y.loc_code = m.loc_code and
                           y.loan_code = m.loan_code)
                     where fin_year = p_fin_year
                       and y.loc_code = p_branch_code
                          -- and m.loan_active = 'Y'
                       and substr(y.loan_code, 1, 1) = p_type
                       and substr(y.loan_code, 13, 1) = p_product) loop
          w_classificationAccount.LOAN_CODE        := idx.loan_code;
          w_classificationAccount.Borrower_name    := idx.name1;
          w_classificationAccount.LN_CRITERIA      := idx.ln_criteria;
          w_classificationAccount.PREV_LN_CRITERIA := idx.prev_ln_criteria;
          w_classificationAccount.OUT_STAT_BAL     := idx.out_stat_bal;
          w_classificationAccount.DEFFERED         := idx.deffered;
          w_classificationAccount.INT_RECOVERY     := idx.int_recovery;
          w_classificationAccount.INT_SUS_DEFFERED := idx.int_sus_deffered;
          w_classificationAccount.INT_SUS_RECOVERY := idx.int_sus_recovery;
          w_classificationAccount.INT_SUS_TOTAL    := idx.int_sus_total;
          w_classificationAccount.PROVISION        := idx.provision;
          w_classificationAccount.RESC_DEFFERED    := idx.resc_deffered;
          w_classificationAccount.RESC_RECOVERY    := idx.resc_recovery;
          w_classificationAccount.RESC_INT_CHRG    := idx.resc_int_chrg;
          w_classificationAccount.TOT_RECOVERY     := idx.tot_recovery;
          pipe row(w_classificationAccount);
        
        end loop;
      
      end if;
    elsif p_nature = 'OCR' then
      if p_printType = 'F' then
        for idx in (select y.loan_code,
                           m.name1,
                           y.LN_CRITERIA,
                           y.PREV_LN_CRITERIA,
                           CUM_PRIN_BAL + CUM_INT_BAL out_stat_bal,
                           CUR_INTCRGDEF_B deffered,
                           CUR_INT_REAL + CUR_PEN_REAL int_recovery,
                           NVL(y.cur_intsusdef_f, 0) AS int_sus_deffered,
                           decode(y.ln_criteria,
                                  'SS',
                                  NVL(y.cum_int_bal, 0),
                                  'DF',
                                  NVL(y.cum_int_bal, 0),
                                  'BD',
                                  NVL(y.cum_int_bal, 0),
                                  0) AS int_sus_recovery,
                           decode(y.ln_criteria,
                                  'SS',
                                  NVL(y.cum_int_bal, 0),
                                  'DF',
                                  NVL(y.cum_int_bal, 0),
                                  'BD',
                                  NVL(y.cum_int_bal, 0),
                                  0) AS int_sus_total,
                           CUR_PROVISION_K provision,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  'S',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  0) AS resc_deffered,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  'S',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  0) AS resc_recovery,
                           CUR_INT_CHARGE + CUR_PEN_CHARGED + cur_idcp_amt resc_int_chrg,
                           nvl((SELECT sum(nvl(r.real_amt, 0))
                                 FROM transaction@ocrdb r
                                WHERE r.loc_code = y.loc_code
                                  and r.loan_code = y.loan_code
                                  and r.fin_year = p_fin_year
                                  and r.trans_type = 'M'),
                               0) Tot_Recovery
                      from yr_end_bal@ocrdb y
                      join loan_mas@ocrdb m
                        on (y.loc_code = m.loc_code and
                           y.loan_code = m.loan_code)
                     where fin_year = p_fin_year
                       and y.loc_code = p_branch_code
                          --    and m.loan_active = 'Y'
                       and substr(y.loan_code, 1, 1) = p_type
                       and substr(y.loan_code, 13, 1) = p_product) loop
        
          w_classificationAccount.LOAN_CODE        := idx.loan_code;
          w_classificationAccount.Borrower_name    := idx.name1;
          w_classificationAccount.LN_CRITERIA      := idx.ln_criteria;
          w_classificationAccount.PREV_LN_CRITERIA := idx.prev_ln_criteria;
          w_classificationAccount.OUT_STAT_BAL     := idx.out_stat_bal;
          w_classificationAccount.DEFFERED         := idx.deffered;
          w_classificationAccount.INT_RECOVERY     := idx.int_recovery;
          w_classificationAccount.INT_SUS_DEFFERED := idx.int_sus_deffered;
          w_classificationAccount.INT_SUS_RECOVERY := idx.int_sus_recovery;
          w_classificationAccount.INT_SUS_TOTAL    := idx.int_sus_total;
          w_classificationAccount.PROVISION        := idx.provision;
          w_classificationAccount.RESC_DEFFERED    := idx.resc_deffered;
          w_classificationAccount.RESC_RECOVERY    := idx.resc_recovery;
          w_classificationAccount.RESC_INT_CHRG    := idx.resc_int_chrg;
          w_classificationAccount.TOT_RECOVERY     := idx.tot_recovery;
        
          pipe row(w_classificationAccount);
        
        end loop;
      else
        for idx in (select y.loan_code,
                           y.LN_CRITERIA,
                           m.name1,
                           y.PREV_LN_CRITERIA,
                           CUM_PRIN_BAL + CUM_INT_BAL out_stat_bal,
                           CUR_INTCRGDEF_B deffered,
                           CUR_INT_REAL + CUR_PEN_REAL int_recovery,
                           NVL(y.cur_intsusdef_f, 0) AS int_sus_deffered,
                           decode(y.ln_criteria,
                                  'SS',
                                  NVL(y.cum_int_bal, 0),
                                  'DF',
                                  NVL(y.cum_int_bal, 0),
                                  'BD',
                                  NVL(y.cum_int_bal, 0),
                                  0) AS int_sus_recovery,
                           decode(y.ln_criteria,
                                  'SS',
                                  NVL(y.cum_int_bal, 0),
                                  'DF',
                                  NVL(y.cum_int_bal, 0),
                                  'BD',
                                  NVL(y.cum_int_bal, 0),
                                  0) AS int_sus_total,
                           CUR_PROVISION_K provision,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  'S',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  0) AS resc_deffered,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  'S',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  0) AS resc_recovery,
                           CUR_INT_CHARGE + CUR_PEN_CHARGED + cur_idcp_amt resc_int_chrg,
                           nvl((SELECT sum(nvl(r.real_amt, 0))
                                 FROM rpt_to_date@ocrdb r
                                WHERE r.loc_code = y.loc_code
                                  and r.loan_code = y.loan_code
                                  and r.fin_year = p_fin_year
                                  and r.trans_type = 'M'),
                               0) tot_recovery
                      from tmp_rpt_bal@ocrdb y
                      join loan_mas@ocrdb m
                        on (y.loc_code = m.loc_code and
                           y.loan_code = m.loan_code)
                     where fin_year = p_fin_year
                       and y.loc_code = p_branch_code
                          --  and m.loan_active = 'Y'
                       and substr(y.loan_code, 1, 1) = p_type
                       and substr(y.loan_code, 13, 1) = p_product) loop
          w_classificationAccount.LOAN_CODE        := idx.loan_code;
          w_classificationAccount.Borrower_name    := idx.name1;
          w_classificationAccount.LN_CRITERIA      := idx.ln_criteria;
          w_classificationAccount.PREV_LN_CRITERIA := idx.prev_ln_criteria;
          w_classificationAccount.OUT_STAT_BAL     := idx.out_stat_bal;
          w_classificationAccount.DEFFERED         := idx.deffered;
          w_classificationAccount.INT_RECOVERY     := idx.int_recovery;
          w_classificationAccount.INT_SUS_DEFFERED := idx.int_sus_deffered;
          w_classificationAccount.INT_SUS_RECOVERY := idx.int_sus_recovery;
          w_classificationAccount.INT_SUS_TOTAL    := idx.int_sus_total;
          w_classificationAccount.PROVISION        := idx.provision;
          w_classificationAccount.RESC_DEFFERED    := idx.resc_deffered;
          w_classificationAccount.RESC_RECOVERY    := idx.resc_recovery;
          w_classificationAccount.RESC_INT_CHRG    := idx.resc_int_chrg;
          w_classificationAccount.TOT_RECOVERY     := idx.tot_recovery;
          pipe row(w_classificationAccount);
        
        end loop;
      
      end if;
    elsif p_nature = 'ISF' then
      if p_printType = 'F' then
        for idx in (select y.loan_code,
                           m.name1,
                           y.LN_CRITERIA,
                           y.PREV_LN_CRITERIA,
                           CUM_PRIN_BAL + CUM_INT_BAL out_stat_bal,
                           CUR_INTCRGDEF_B deffered,
                           CUR_INT_REAL + CUR_PEN_REAL int_recovery,
                           NVL(y.cur_intsusdef_f, 0) AS int_sus_deffered,
                           decode(y.ln_criteria,
                                  'SS',
                                  NVL(y.cum_int_bal, 0),
                                  'DF',
                                  NVL(y.cum_int_bal, 0),
                                  'BD',
                                  NVL(y.cum_int_bal, 0),
                                  0) AS int_sus_recovery,
                           decode(y.ln_criteria,
                                  'SS',
                                  NVL(y.cum_int_bal, 0),
                                  'DF',
                                  NVL(y.cum_int_bal, 0),
                                  'BD',
                                  NVL(y.cum_int_bal, 0),
                                  0) AS int_sus_total,
                           CUR_PROVISION_K provision,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  'S',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  0) AS resc_deffered,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  'S',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  0) AS resc_recovery,
                           CUR_INT_CHARGE + CUR_PEN_CHARGED + cur_idcp_amt resc_int_chrg,
                           nvl((SELECT sum(nvl(r.real_amt, 0))
                                 FROM transaction@isfdb r
                                WHERE r.loc_code = y.loc_code
                                  and r.loan_code = y.loan_code
                                  and r.fin_year = p_fin_year
                                  and r.trans_type = 'M'),
                               0) Tot_Recovery
                      from yr_end_bal@isfdb y
                      join loan_mas@isfdb m
                        on (y.loc_code = m.loc_code and
                           y.loan_code = m.loan_code)
                     where fin_year = p_fin_year
                       and y.loc_code = p_branch_code
                          -- and m.loan_active = 'Y'
                       and substr(y.loan_code, 1, 1) = p_type
                       and substr(y.loan_code, 13, 1) = p_product) loop
        
          w_classificationAccount.LOAN_CODE        := idx.loan_code;
          w_classificationAccount.Borrower_name    := idx.name1;
          w_classificationAccount.LN_CRITERIA      := idx.ln_criteria;
          w_classificationAccount.PREV_LN_CRITERIA := idx.prev_ln_criteria;
          w_classificationAccount.OUT_STAT_BAL     := idx.out_stat_bal;
          w_classificationAccount.DEFFERED         := idx.deffered;
          w_classificationAccount.INT_RECOVERY     := idx.int_recovery;
          w_classificationAccount.INT_SUS_DEFFERED := idx.int_sus_deffered;
          w_classificationAccount.INT_SUS_RECOVERY := idx.int_sus_recovery;
          w_classificationAccount.INT_SUS_TOTAL    := idx.int_sus_total;
          w_classificationAccount.PROVISION        := idx.provision;
          w_classificationAccount.RESC_DEFFERED    := idx.resc_deffered;
          w_classificationAccount.RESC_RECOVERY    := idx.resc_recovery;
          w_classificationAccount.RESC_INT_CHRG    := idx.resc_int_chrg;
          w_classificationAccount.TOT_RECOVERY     := idx.tot_recovery;
        
          pipe row(w_classificationAccount);
        
        end loop;
      else
        for idx in (select y.loan_code,
                           y.LN_CRITERIA,
                           m.name1,
                           y.PREV_LN_CRITERIA,
                           CUM_PRIN_BAL + CUM_INT_BAL out_stat_bal,
                           CUR_INTCRGDEF_B deffered,
                           CUR_INT_REAL + CUR_PEN_REAL int_recovery,
                           NVL(y.cur_intsusdef_f, 0) AS int_sus_deffered,
                           decode(y.ln_criteria,
                                  'SS',
                                  NVL(y.cum_int_bal, 0),
                                  'DF',
                                  NVL(y.cum_int_bal, 0),
                                  'BD',
                                  NVL(y.cum_int_bal, 0),
                                  0) AS int_sus_recovery,
                           decode(y.ln_criteria,
                                  'SS',
                                  NVL(y.cum_int_bal, 0),
                                  'DF',
                                  NVL(y.cum_int_bal, 0),
                                  'BD',
                                  NVL(y.cum_int_bal, 0),
                                  0) AS int_sus_total,
                           CUR_PROVISION_K provision,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  'S',
                                  NVL(y.cur_intsusdef_f1, 0),
                                  0) AS resc_deffered,
                           decode(y.resc_type,
                                  'R',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  'S',
                                  NVL(y.cur_intsusrec_g1, 0),
                                  0) AS resc_recovery,
                           CUR_INT_CHARGE + CUR_PEN_CHARGED + cur_idcp_amt resc_int_chrg,
                           nvl((SELECT sum(nvl(r.real_amt, 0))
                                 FROM rpt_to_date@isfdb r
                                WHERE r.loc_code = y.loc_code
                                  and r.loan_code = y.loan_code
                                  and r.fin_year = p_fin_year
                                  and r.trans_type = 'M'),
                               0) tot_recovery
                      from tmp_rpt_bal@isfdb y
                      join loan_mas@isfdb m
                        on (y.loc_code = m.loc_code and
                           y.loan_code = m.loan_code)
                     where fin_year = p_fin_year
                       and y.loc_code = p_branch_code
                          --  and m.loan_active = 'Y'
                       and substr(y.loan_code, 1, 1) = p_type
                       and substr(y.loan_code, 13, 1) = p_product) loop
          w_classificationAccount.LOAN_CODE        := idx.loan_code;
          w_classificationAccount.Borrower_name    := idx.name1;
          w_classificationAccount.LN_CRITERIA      := idx.ln_criteria;
          w_classificationAccount.PREV_LN_CRITERIA := idx.prev_ln_criteria;
          w_classificationAccount.OUT_STAT_BAL     := idx.out_stat_bal;
          w_classificationAccount.DEFFERED         := idx.deffered;
          w_classificationAccount.INT_RECOVERY     := idx.int_recovery;
          w_classificationAccount.INT_SUS_DEFFERED := idx.int_sus_deffered;
          w_classificationAccount.INT_SUS_RECOVERY := idx.int_sus_recovery;
          w_classificationAccount.INT_SUS_TOTAL    := idx.int_sus_total;
          w_classificationAccount.PROVISION        := idx.provision;
          w_classificationAccount.RESC_DEFFERED    := idx.resc_deffered;
          w_classificationAccount.RESC_RECOVERY    := idx.resc_recovery;
          w_classificationAccount.RESC_INT_CHRG    := idx.resc_int_chrg;
          w_classificationAccount.TOT_RECOVERY     := idx.tot_recovery;
          pipe row(w_classificationAccount);
        
        end loop;
      
      end if;
    end if;
  end fn_get_classification_account;

  function fn_get_voucher_data(p_branch_code in varchar2,
                               
                               p_from_date in date,
                               p_to_date   in date) return v_voucher
    pipelined is
    w_voucher voucher;
  begin
    select m.brn_name
      into w_voucher.Branch_name
      from prms_mbranch m
     where m.brn_code = p_branch_code;
    for id1 in (select loc_code,
                       loan_code,
                       vouch_no,
                       v_date,
                       purpose,
                       prn_debit,
                       prn_credit,
                       int_debit,
                       int_credit,
                       inc_debit,
                       inc_credit,
                       remarks,
                       decode(substr(v.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(v.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name,
                       'EMI' as product_nature
                  from voucher@emidb v
                 where v.loc_code = p_branch_code
                   AND v.v_date between p_from_date and p_to_date
                
                union
                
                select loc_code,
                       loan_code,
                       vouch_no,
                       v_date,
                       purpose,
                       prn_debit,
                       prn_credit,
                       int_debit,
                       int_credit,
                       inc_debit,
                       inc_credit,
                       remarks,
                       decode(substr(v.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(v.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name,
                       'ISF' as product_nature
                  from voucher@isfdb v
                 where v.loc_code = p_branch_code
                   AND v.v_date between p_from_date and p_to_date
                
                union
                select loc_code,
                       loan_code,
                       vouch_no,
                       v_date,
                       purpose,
                       prn_debit,
                       prn_credit,
                       int_debit,
                       int_credit,
                       inc_debit,
                       inc_credit,
                       remarks,
                       decode(substr(v.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(v.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name,
                       'OCR' as product_nature
                  from voucher@ocrdb v
                 where v.loc_code = p_branch_code
                   AND v.v_date between p_from_date and p_to_date
                
                UNION
                select loc_code,
                       loan_code,
                       vouch_no,
                       v_date,
                       purpose,
                       prn_debit,
                       prn_credit,
                       int_debit,
                       int_credit,
                       inc_debit,
                       inc_credit,
                       remarks,
                       decode(substr(v.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(v.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name,
                       'GOV' as product_nature
                  from voucher@govdb v
                 where v.loc_code = p_branch_code
                      
                   AND v.v_date between p_from_date and p_to_date
                
                union
                select loc_code,
                       loan_code,
                       vouch_no,
                       v_date,
                       purpose,
                       prn_debit,
                       prn_credit,
                       int_debit,
                       int_credit,
                       inc_debit,
                       inc_credit,
                       remarks,
                       decode(substr(v.loan_code, 1, 1),
                              '1',
                              'General',
                              '2',
                              'Multi') Type_name,
                       decode(substr(v.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name,
                       'OLD' as product_nature
                  from voucher@olddb v
                 where v.loc_code = p_branch_code
                   AND v.v_date between p_from_date and p_to_date) loop
    
      w_voucher.loc_code       := id1.loc_code;
      w_voucher.loan_code      := id1.loan_code;
      w_voucher.vouch_no       := id1.vouch_no;
      w_voucher.v_date         := id1.v_date;
      w_voucher.purpose        := id1.purpose;
      w_voucher.prn_debit      := id1.prn_debit;
      w_voucher.prn_credit     := id1.prn_credit;
      w_voucher.int_debit      := id1.int_debit;
      w_voucher.int_credit     := id1.int_credit;
      w_voucher.inc_debit      := id1.inc_debit;
      w_voucher.inc_credit     := id1.inc_credit;
      w_voucher.remarks        := id1.remarks;
      w_voucher.product_nature := id1.product_nature;
      pipe row(w_voucher);
    end loop;
  
  end fn_get_voucher_data;

  function fn_get_loan_info(p_branch_code in varchar2,
                            p_from_date   in date,
                            p_to_date     in date) return v_LoanInfo
    pipelined is
    w_LoanInfo LoanInfo;
  
  begin
  
    select m.brn_name
      into w_LoanInfo.Branch_name
      from prms_mbranch m
     where m.brn_code = p_branch_code;
    for id1 in (select LOAN_CODE,
                       LOC_CODE,
                       TO_CHAR(OPEN_DATE) OPEN_DATE,
                       NVL(SOURCE_LAND, ' ') SOURCE_LAND,
                       AREA_BUILD,
                       NO_FLOOR,
                       NO_UNIT,
                       SANC_DATE,
                       SANC_AMT,
                       INT_RATE,
                       NAME1,
                       NAME2,
                       F_NAME,
                       (M_ADD1 || M_ADD2 || M_ADD3) M_ADD1,
                       (S_ADD1 || S_ADD2 || S_ADD3) S_ADD1,
                       LOAN_PERIOD,
                       HB_EMPL,
                       MORT_DATE,
                       MORT_DESC,
                       GRATUITY,
                       GA_REBATE,
                       FLAT,
                       M_NAME,
                       TIN_NO,
                       H_NAME,
                       nvl(PHONE_RES, ' ') PHONE_RES,
                       nvl(PHONE_OFF, ' ') PHONE_OFF,
                       CELL_NO,
                       NID1,
                       NID2,
                       BANK_ACCOUNT_NO,
                       BANK_NAME,
                       PROFESSION,
                       REFIX,
                       'EMI' as product_nature,
                       'BHBFC Own Fund' as project_name,
                       decode(substr(m.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(m.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name,
                       d.dist_desc,
                       t.thana_desc
                  from loan_mas@emidb m
                  join lms_district d
                    on m.s_dist_code = d.dist_code
                  join lms_thana t
                    on (m.s_thana_code = t.thana_code and
                       m.s_dist_code = t.dist_code)
                 where m.loc_code = p_branch_code
                   and m.open_date between p_from_date and p_to_date
                
                union
                select LOAN_CODE,
                       LOC_CODE,
                       TO_CHAR(OPEN_DATE) OPEN_DATE,
                       NVL(SOURCE_LAND, ' ') SOURCE_LAND,
                       AREA_BUILD,
                       NO_FLOOR,
                       NO_UNIT,
                       SANC_DATE,
                       SANC_AMT,
                       INT_RATE,
                       NAME1,
                       NAME2,
                       F_NAME,
                       (M_ADD1 || M_ADD2 || M_ADD3) M_ADD1,
                       (S_ADD1 || S_ADD2 || S_ADD3) S_ADD1,
                       LOAN_PERIOD,
                       HB_EMPL,
                       MORT_DATE,
                       MORT_DESC,
                       GRATUITY,
                       GA_REBATE,
                       FLAT,
                       M_NAME,
                       TIN_NO,
                       H_NAME,
                       nvl(PHONE_RES, ' ') PHONE_RES,
                       nvl(PHONE_OFF, ' ') PHONE_OFF,
                       CELL_NO,
                       NID1,
                       NID2,
                       BANK_ACCOUNT_NO,
                       BANK_NAME,
                       PROFESSION,
                       REFIX,
                       'OCR' as product_nature,
                       'RUHR' as project_name,
                       decode(substr(m.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(m.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name,
                       d.dist_desc,
                       t.thana_desc
                  from loan_mas@ocrdb m
                  join lms_district d
                    on m.s_dist_code = d.dist_code
                  join lms_thana t
                    on (m.s_thana_code = t.thana_code and
                       m.s_dist_code = t.dist_code)
                 where m.loc_code = p_branch_code
                   and m.open_date between p_from_date and p_to_date
                
                union
                select LOAN_CODE,
                       LOC_CODE,
                       TO_CHAR(OPEN_DATE) OPEN_DATE,
                       NVL(SOURCE_LAND, ' ') SOURCE_LAND,
                       AREA_BUILD,
                       NO_FLOOR,
                       NO_UNIT,
                       SANC_DATE,
                       SANC_AMT,
                       INT_RATE,
                       NAME1,
                       NAME2,
                       F_NAME,
                       (M_ADD1 || M_ADD2 || M_ADD3) M_ADD1,
                       (S_ADD1 || S_ADD2 || S_ADD3) S_ADD1,
                       LOAN_PERIOD,
                       HB_EMPL,
                       MORT_DATE,
                       MORT_DESC,
                       GRATUITY,
                       GA_REBATE,
                       FLAT,
                       M_NAME,
                       TIN_NO,
                       H_NAME,
                       nvl(PHONE_RES, ' ') PHONE_RES,
                       nvl(PHONE_OFF, ' ') PHONE_OFF,
                       CELL_NO,
                       NID1,
                       NID2,
                       BANK_ACCOUNT_NO,
                       BANK_NAME,
                       PROFESSION,
                       REFIX,
                       'MON' as product_nature,
                       'Monzil' as project_name,
                       decode(substr(m.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(m.loan_code, 12, 2),
                              
                              '31',
                              'Probashbondhu (Monzil)',
                              '32',
                              'Pallima (Monzil)',
                              '33',
                              'Abason Unnoyon (Monzil)',
                              '34',
                              'Abason Meramot (Monzil)',
                              '36',
                              'Krishok Abasan Reen (Monzil)') Product_name,
                       d.dist_desc,
                       t.thana_desc
                  from loan_mas m
                  join lms_district d
                    on m.s_dist_code = d.dist_code
                  join lms_thana t
                    on (m.s_thana_code = t.thana_code and
                       m.s_dist_code = t.dist_code)
                 where m.loc_code = p_branch_code
                   and m.open_date between p_from_date and p_to_date
                
                UNION
                select LOAN_CODE,
                       LOC_CODE,
                       TO_CHAR(OPEN_DATE) OPEN_DATE,
                       NVL(SOURCE_LAND, ' ') SOURCE_LAND,
                       AREA_BUILD,
                       NO_FLOOR,
                       NO_UNIT,
                       SANC_DATE,
                       SANC_AMT,
                       INT_RATE,
                       NAME1,
                       NAME2,
                       F_NAME,
                       (M_ADD1 || M_ADD2 || M_ADD3) M_ADD1,
                       (S_ADD1 || S_ADD2 || S_ADD3) S_ADD1,
                       LOAN_PERIOD,
                       HB_EMPL,
                       MORT_DATE,
                       MORT_DESC,
                       GRATUITY,
                       GA_REBATE,
                       FLAT,
                       M_NAME,
                       TIN_NO,
                       H_NAME,
                       nvl(PHONE_RES, ' ') PHONE_RES,
                       nvl(PHONE_OFF, ' ') PHONE_OFF,
                       CELL_NO,
                       NID1,
                       NID2,
                       BANK_ACCOUNT_NO,
                       BANK_NAME,
                       PROFESSION,
                       REFIX,
                       'ISF' as product_nature,
                       'Rural and Peri Urban Housing Finance Project' as project_name,
                       decode(substr(m.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(m.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name,
                       d.dist_desc,
                       t.thana_desc
                  from loan_mas@isfdb m
                  join lms_district d
                    on m.s_dist_code = d.dist_code
                  join lms_thana t
                    on (m.s_thana_code = t.thana_code and
                       m.s_dist_code = t.dist_code)
                 where m.loc_code = p_branch_code
                   and m.open_date between p_from_date and p_to_date
                
                union
                select LOAN_CODE,
                       LOC_CODE,
                       TO_CHAR(OPEN_DATE) OPEN_DATE,
                       NVL(SOURCE_LAND, ' ') SOURCE_LAND,
                       AREA_BUILD,
                       NO_FLOOR,
                       NO_UNIT,
                       SANC_DATE,
                       SANC_AMT,
                       INT_RATE,
                       NAME1,
                       NAME2,
                       F_NAME,
                       (M_ADD1 || M_ADD2 || M_ADD3) M_ADD1,
                       (S_ADD1 || S_ADD2 || S_ADD3) S_ADD1,
                       LOAN_PERIOD,
                       HB_EMPL,
                       MORT_DATE,
                       MORT_DESC,
                       GRATUITY,
                       GA_REBATE,
                       FLAT,
                       M_NAME,
                       TIN_NO,
                       H_NAME,
                       nvl(PHONE_RES, ' ') PHONE_RES,
                       nvl(PHONE_OFF, ' ') PHONE_OFF,
                       CELL_NO,
                       NID1,
                       NID2,
                       BANK_ACCOUNT_NO,
                       BANK_NAME,
                       PROFESSION,
                       '' as refix,
                       'GOV' as product_nature,
                       'BHBFC Own Fund' as project_name,
                       decode(substr(m.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(m.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name,
                       d.dist_desc,
                       t.thana_desc
                  from loan_mas@govdb m
                  join lms_district d
                    on m.s_dist_code = d.dist_code
                  join lms_thana t
                    on (m.s_thana_code = t.thana_code and
                       m.s_dist_code = t.dist_code)
                 where m.loc_code = p_branch_code
                   and m.open_date between p_from_date and p_to_date) loop
    
      w_LoanInfo.product         := id1.product_name;
      w_LoanInfo.prod_type       := id1.type_name;
      w_LoanInfo.LOC_CODE        := id1.loc_code;
      w_LoanInfo.LOAN_CODE       := id1.loan_code;
      w_LoanInfo.name1           := id1.name1;
      w_LoanInfo.NAME2           := id1.name2;
      w_LoanInfo.F_NAME          := id1.f_name;
      w_LoanInfo.M_NAME          := id1.m_name;
      w_LoanInfo.H_NAME          := id1.h_name;
      w_LoanInfo.M_ADD1          := id1.m_add1;
      w_LoanInfo.S_ADD1          := id1.s_add1;
      w_LoanInfo.project_name    := id1.project_name;
      w_LoanInfo.CELL_NO         := id1.cell_no;
      w_LoanInfo.PHONE_RES       := id1.phone_res;
      w_LoanInfo.PHONE_OFF       := id1.phone_off;
      w_LoanInfo.OPEN_DATE       := id1.open_date;
      w_LoanInfo.SANC_AMT        := id1.sanc_amt;
      w_LoanInfo.SANC_DATE       := id1.sanc_date;
      w_LoanInfo.LOAN_PERIOD     := id1.loan_period;
      w_LoanInfo.INT_RATE        := id1.int_rate;
      w_LoanInfo.SOURCE_LAND     := id1.source_land;
      w_LoanInfo.FLAT            := id1.flat;
      w_LoanInfo.AREA_BUILD      := id1.area_build;
      w_LoanInfo.NO_FLOOR        := id1.no_floor;
      w_LoanInfo.NO_UNIT         := id1.no_unit;
      w_LoanInfo.HB_EMPL         := id1.hb_empl;
      w_LoanInfo.MORT_DATE       := id1.mort_date;
      w_LoanInfo.MORT_DESC       := id1.mort_desc;
      w_LoanInfo.GRATUITY        := id1.gratuity;
      w_LoanInfo.NID1            := id1.nid1;
      w_LoanInfo.NID2            := id1.nid2;
      w_LoanInfo.PROFESSION      := id1.profession;
      w_LoanInfo.BANK_ACCOUNT_NO := id1.bank_account_no;
      w_LoanInfo.BANK_NAME       := id1.bank_name;
      w_LoanInfo.GA_REBATE       := id1.ga_rebate;
      w_LoanInfo.TIN_NO          := id1.tin_no;
      w_LoanInfo.REFIX           := id1.refix;
      w_LoanInfo.DISTRICT        := id1.dist_desc;
      w_LoanInfo.THANA           := id1.thana_desc;
      w_LoanInfo.product_nature  := id1.product_nature;
      pipe row(w_LoanInfo);
    end loop;
  
  end fn_get_loan_info;

  function fn_fetch_reshedule_info(p_branch_code in varchar2,
                                   p_from_date   in date,
                                   p_to_date     in date)
    return v_reshedule_info
    pipelined is
  
    w_reshedule_Info reshedule_Info;
  begin
  
    select m.brn_name
      into w_reshedule_info.Branch_name
      from prms_mbranch m
     where m.brn_code = p_branch_code;
    for id1 in (select r.Loc_code,
                       r.LOAN_CODE,
                       r.reshedule_start_date,
                       r.reshedule_sl,
                       r.emi_amt,
                       r.overdue_int_repay_prd,
                       NULL AS PRIN_INST,
                       NULL AS INT_INST,
                       r.time_extension,
                       m.name1,
                       'EMI' as product_nature,
                       decode(substr(r.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(r.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name
                  from lms_reshedule@emidb r
                  join loan_mas@emidb m
                    on (m.loan_code = r.loan_code and
                       m.loc_code = r.loc_code)
                 where r.loc_code = p_branch_code
                   and r.reshedule_start_date between p_from_date and
                       p_to_date
                union
                select r.Loc_code,
                       r.LOAN_CODE,
                       r.reshedule_start_date,
                       r.reshedule_sl,
                       r.emi_amt,
                       r.overdue_int_repay_prd,
                       NULL AS PRIN_INST,
                       NULL AS INT_INST,
                       r.time_extension,
                       m.name1,
                       'ISF' as product_nature,
                       decode(substr(r.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       
                       decode(substr(r.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name
                  from lms_reshedule@isfdb r
                  join loan_mas@isfdb m
                    on (m.loan_code = r.loan_code and
                       m.loc_code = r.loc_code)
                 where r.loc_code = p_branch_code
                   and r.reshedule_start_date between p_from_date and
                       p_to_date
                union
                select r.Loc_code,
                       r.LOAN_CODE,
                       r.reshedule_start_date,
                       r.reshedule_sl,
                       r.emi_amt,
                       r.overdue_int_repay_prd,
                       NULL AS PRIN_INST,
                       NULL AS INT_INST,
                       r.time_extension,
                       m.name1,
                       'OCR' as product_nature,
                       decode(substr(r.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(r.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name
                  from lms_reshedule@ocrdb r
                  join loan_mas@ocrdb m
                    on (m.loan_code = r.loan_code and
                       m.loc_code = r.loc_code)
                 where r.loc_code = p_branch_code
                   and r.reshedule_start_date between p_from_date and
                       p_to_date
                UNION
                select r.Loc_code,
                       r.LOAN_CODE,
                       r.reshedule_start_date,
                       r.reshedule_sl,
                       NULL AS EMI_AMT,
                       NULL AS overdue_int_repay_prd,
                       r.PRIN_INST,
                       R.INT_INST,
                       r.time_extension,
                       m.name1,
                       'OLD' as product_nature,
                       decode(substr(r.loan_code, 1, 1),
                              '1',
                              'General',
                              'Multi') Type_name,
                       decode(substr(r.loan_code, 13, 1), '0', 'Deferred') Product_name
                  from lms_reshedule@olddb r
                  join loan_mas@olddb m
                    on (m.loan_code = r.loan_code and
                       m.loc_code = r.loc_code)
                 where r.loc_code = p_branch_code
                   and r.reshedule_start_date between p_from_date and
                       p_to_date) loop
    
      w_reshedule_info.product               := id1.product_name;
      w_reshedule_info.prod_type             := id1.type_name;
      w_reshedule_Info.product_nature        := id1.product_nature;
      w_reshedule_info.Borrower_name         := id1.name1;
      w_reshedule_info.LOC_CODE              := id1.loc_code;
      w_reshedule_info.LOAN_CODE             := id1.loan_code;
      w_reshedule_info.reshedule_start_date  := id1.reshedule_start_date;
      w_reshedule_info.reshedule_sl          := id1.reshedule_sl;
      w_reshedule_info.emi_amt               := id1.emi_amt;
      w_reshedule_info.prin_inst             := id1.prin_inst;
      w_reshedule_info.int_inst              := id1.int_inst;
      w_reshedule_info.overdue_int_repay_prd := id1.overdue_int_repay_prd;
      w_reshedule_info.time_extension        := id1.time_extension;
      pipe row(w_reshedule_info);
    end loop;
  
  end fn_fetch_reshedule_info;

  function fn_fetch_refix_info(p_branch    in varchar2,
                               p_from_date in date,
                               p_to_date   in date) return v_refix_info
    pipelined is
  
    w_refix_Info refix_Info;
    ---v_product_nature varchar2(5) := 'NF';
  begin
  
    select m.brn_name
      into w_refix_info.Branch_name
      from prms_mbranch m
     where m.brn_code = p_branch;
  
    for id1 in (select r.Loc_code,
                       r.LOAN_CODE,
                       r.effective_date,
                       r.rf_sl,
                       r.prin_inst,
                       r.int_inst,
                       r.int_rate,
                       m.name1,
                       'EMI' as product_nature,
                       decode(substr(r.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       
                       decode(substr(r.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name
                  from lms_refix@emidb r
                  join loan_mas@emidb m
                    on (m.loan_code = r.loan_code and
                       m.loc_code = r.loc_code)
                 where r.loc_code = p_branch
                   and r.EFFECTIVE_DATE between p_from_date and p_to_date
                union
                select r.Loc_code,
                       r.LOAN_CODE,
                       r.effective_date,
                       r.rf_sl,
                       r.prin_inst,
                       r.int_inst,
                       r.int_rate,
                       m.name1,
                       'ISF' as product_nature,
                       decode(substr(r.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       
                       decode(substr(r.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name
                  from lms_refix@isfdb r
                  join loan_mas@isfdb m
                    on (m.loan_code = r.loan_code and
                       m.loc_code = r.loc_code)
                 where r.loc_code = p_branch
                   and r.EFFECTIVE_DATE between p_from_date and p_to_date
                union
                select r.Loc_code,
                       r.LOAN_CODE,
                       r.effective_date,
                       r.rf_sl,
                       r.prin_inst,
                       r.int_inst,
                       r.int_rate,
                       m.name1,
                       'OCR' as product_nature,
                       decode(substr(r.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(r.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name
                  from lms_refix@ocrdb r
                  join loan_mas@ocrdb m
                    on (m.loan_code = r.loan_code and
                       m.loc_code = r.loc_code)
                 where r.loc_code = p_branch
                   and r.EFFECTIVE_DATE between p_from_date and p_to_date
                union
                select r.Loc_code,
                       r.LOAN_CODE,
                       r.effective_date,
                       r.rf_sl,
                       r.prin_inst,
                       r.int_inst,
                       r.int_rate,
                       m.name1,
                       'OLD' as product_nature,
                       decode(substr(r.loan_code, 1, 1),
                              '1',
                              'General',
                              'Multi') Type_name,
                       decode(substr(r.loan_code, 13, 1),
                              '0',
                              'Deferred',
                              'None') Product_name
                  from lms_refix@olddb r
                  join loan_mas@olddb m
                    on (m.loan_code = r.loan_code and
                       m.loc_code = r.loc_code)
                 where r.loc_code = p_branch
                   and r.EFFECTIVE_DATE between p_from_date and p_to_date
                union
                select r.Loc_code,
                       r.LOAN_CODE,
                       r.effective_date,
                       r.rf_sl,
                       r.prin_inst,
                       r.int_inst,
                       r.int_rate,
                       m.name1,
                       'GOV' as product_nature,
                       decode(substr(r.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(r.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name
                  from lms_refix@govdb r
                  join loan_mas@govdb m
                    on (m.loan_code = r.loan_code and
                       m.loc_code = r.loc_code)
                 where r.loc_code = p_branch
                   and r.EFFECTIVE_DATE between p_from_date and p_to_date
                union
                select r.Loc_code,
                       r.LOAN_CODE,
                       r.effective_date,
                       r.rf_sl,
                       r.prin_inst,
                       r.int_inst,
                       r.int_rate,
                       m.name1,
                       'MON' as product_nature,
                       decode(substr(r.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       decode(substr(r.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name
                  from lms_refix r
                  join loan_mas m
                    on (m.loan_code = r.loan_code and
                       m.loc_code = r.loc_code)
                 where r.loc_code = p_branch
                   and r.EFFECTIVE_DATE between p_from_date and p_to_date) loop
    
      w_refix_info.product := id1.product_name;
    
      w_refix_info.prod_type      := id1.type_name;
      w_refix_info.Borrower_name  := id1.name1;
      w_refix_info.LOC_CODE       := id1.loc_code;
      w_refix_info.LOAN_CODE      := id1.loan_code;
      w_refix_info.effective_date := id1.effective_date;
      w_refix_info.rf_sl          := id1.rf_sl;
      w_refix_info.prin_inst      := id1.prin_inst;
      w_refix_info.product_nature := id1.product_nature;
      w_refix_info.int_inst       := id1.int_inst;
      w_refix_info.int_rate       := id1.int_rate;
      pipe row(w_refix_info);
    end loop;
  
  end fn_fetch_refix_info;
  function fn_fetch_lawsuit_info(p_branch_code in varchar2,
                                 p_from_date   in date,
                                 p_to_date     in date) return v_lawsuit_info
    pipelined is
  
    w_lawsuit_Info   lawsuit_Info;
    v_name           varchar(100) := '';
    v_product_nature varchar2(5) := 'NF';
  begin
  
    select m.brn_name
      into w_lawsuit_info.Branch_name
      from prms_mbranch m
     where m.brn_code = p_branch_code;
  
    for id1 in (select r.Loc_code,
                       r.LOAN_CODE,
                       r.sl_no,
                       r.status,
                       r.l_file_date,
                       r.court_name,
                       r.lawsuit_no,
                       decode(substr(r.lawsuit_type, 1, 1),
                              'M',
                              'Misc Case',
                              'E',
                              'Execution Case',
                              'W',
                              'Writ Case',
                              'C',
                              'Civil Case',
                              'A',
                              'Appeal Case',
                              'R',
                              'Revision Case',
                              'I',
                              'Review Case',
                              'Others') lawsuit_type,
                       r.next_h_date,
                       r.remarks,
                       m.name1,
                       
                       decode(substr(r.loan_code, 1, 1),
                              '1',
                              'General',
                              '2',
                              'Multi') Type_name,
                       'OLD' as product_nature,
                       decode(substr(r.loan_code, 13, 1), '0', 'Deferred') Product_name
                  from lms_lawsuit r
                  join loan_mas@olddb m
                    on (m.loan_code = r.loan_code and
                       m.loc_code = r.loc_code)
                 where (r.loc_code = p_branch_code and
                       r.L_FILE_DATE between p_from_date and p_to_date)
                
                union
                select r.Loc_code,
                       r.LOAN_CODE,
                       r.sl_no,
                       r.status,
                       r.l_file_date,
                       r.court_name,
                       r.lawsuit_no,
                       decode(substr(r.lawsuit_type, 1, 1),
                              'M',
                              'Misc Case',
                              'E',
                              'Execution Case',
                              'W',
                              'Writ Case',
                              'C',
                              'Civil Case',
                              'A',
                              'Appeal Case',
                              'R',
                              'Revision Case',
                              'I',
                              'Review Case',
                              'Others') lawsuit_type,
                       r.next_h_date,
                       r.remarks,
                       m.name1,
                       
                       decode(substr(r.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       'EMI' as product_nature,
                       decode(substr(r.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name
                  from lms_lawsuit r
                  join loan_mas@emidb m
                    on (m.loan_code = r.loan_code and
                       m.loc_code = r.loc_code)
                 where (r.loc_code = p_branch_code and
                       r.L_FILE_DATE between p_from_date and p_to_date)
                
                union
                select r.Loc_code,
                       r.LOAN_CODE,
                       r.sl_no,
                       r.status,
                       r.l_file_date,
                       r.court_name,
                       r.lawsuit_no,
                       decode(substr(r.lawsuit_type, 1, 1),
                              'M',
                              'Misc Case',
                              'E',
                              'Execution Case',
                              'W',
                              'Writ Case',
                              'C',
                              'Civil Case',
                              'A',
                              'Appeal Case',
                              'R',
                              'Revision Case',
                              'I',
                              'Review Case',
                              'Others') lawsuit_type,
                       r.next_h_date,
                       r.remarks,
                       m.name1,
                       
                       decode(substr(r.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       'OCR' as product_nature,
                       decode(substr(r.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name
                  from lms_lawsuit r
                  join loan_mas@ocrdb m
                    on (m.loan_code = r.loan_code and
                       m.loc_code = r.loc_code)
                 where (r.loc_code = p_branch_code and
                       r.L_FILE_DATE between p_from_date and p_to_date)
                
                union
                select r.Loc_code,
                       r.LOAN_CODE,
                       r.sl_no,
                       r.status,
                       r.l_file_date,
                       r.court_name,
                       r.lawsuit_no,
                       decode(substr(r.lawsuit_type, 1, 1),
                              'M',
                              'Misc Case',
                              'E',
                              'Execution Case',
                              'W',
                              'Writ Case',
                              'C',
                              'Civil Case',
                              'A',
                              'Appeal Case',
                              'R',
                              'Revision Case',
                              'I',
                              'Review Case',
                              'Others') lawsuit_type,
                       r.next_h_date,
                       r.remarks,
                       m.name1,
                       
                       decode(substr(r.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       'ISF' as product_nature,
                       decode(substr(r.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name
                  from lms_lawsuit r
                  join loan_mas@isfdb m
                    on (m.loan_code = r.loan_code and
                       m.loc_code = r.loc_code)
                 where (r.loc_code = p_branch_code and
                       r.L_FILE_DATE between p_from_date and p_to_date)
                
                union
                select r.Loc_code,
                       r.LOAN_CODE,
                       r.sl_no,
                       r.status,
                       r.l_file_date,
                       r.court_name,
                       r.lawsuit_no,
                       
                       decode(substr(r.lawsuit_type, 1, 1),
                              'M',
                              'Misc Case',
                              'E',
                              'Execution Case',
                              'W',
                              'Writ Case',
                              'C',
                              'Civil Case',
                              'A',
                              'Appeal Case',
                              'R',
                              'Revision Case',
                              'I',
                              'Review Case',
                              'Others') lawsuit_type,
                       r.next_h_date,
                       r.remarks,
                       m.name1,
                       decode(substr(r.loan_code, 1, 1),
                              '1',
                              'Single',
                              '2',
                              'Group',
                              'Flat') Type_name,
                       'GOV' as product_nature,
                       decode(substr(r.loan_code, 13, 1),
                              '1',
                              'Nagarbondhu',
                              '2',
                              'Probashbondhu',
                              '3',
                              'Pallima',
                              '4',
                              'Abason Unnoyon',
                              '5',
                              'Abason Meramot',
                              '6',
                              'Flat Registration Reen',
                              '7',
                              'Krishok Abasan Reen',
                              '8',
                              'Govt. Loan',
                              '9',
                              'Housing Equipment Loan',
                              'Zero Equity House Loan') Product_name
                  from lms_lawsuit r
                  join loan_mas@govdb m
                    on (m.loan_code = r.loan_code and
                       m.loc_code = r.loc_code)
                 where (r.loc_code = p_branch_code and
                       r.L_FILE_DATE between p_from_date and p_to_date)) loop
    
      w_lawsuit_Info .product := id1.product_name;
      w_lawsuit_Info .prod_type := id1.type_name;
      w_lawsuit_info.product_nature := id1.product_nature;
      w_lawsuit_Info .Borrower_name := id1.name1;
      w_lawsuit_Info .LOC_CODE := id1.loc_code;
      w_lawsuit_Info .LOAN_CODE := id1.loan_code;
      w_lawsuit_Info .l_file_date := id1.l_file_date;
      w_lawsuit_Info .sl_no := id1.sl_no;
      w_lawsuit_Info .status := id1.status;
      w_lawsuit_Info .court_name := id1.court_name;
      w_lawsuit_Info .lawsuit_no := id1.lawsuit_no;
      w_lawsuit_Info .lawsuit_type := id1.lawsuit_type;
      w_lawsuit_Info .next_h_date := id1.next_h_date;
      w_lawsuit_Info .remarks := id1.remarks;
      pipe row(w_lawsuit_info);
    end loop;
  
  end fn_fetch_lawsuit_info;
begin
  null;
end pkg_Report_LMS;
/
