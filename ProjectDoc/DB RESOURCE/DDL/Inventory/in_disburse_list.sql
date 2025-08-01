create table IN_DISBURSE_LIST
(
  disburse_date    DATE not null,
  disburse_sl      NUMBER(4) not null,
  remarks          CLOB,
  entry_by         VARCHAR2(20),
  entry_on         DATE,
  reject_by        VARCHAR2(20),
  reject_on        DATE,
  auth_by          VARCHAR2(20),
  auth_on          DATE,
  branch_code      VARCHAR2(4),
  letter_ref       VARCHAR2(20),
  requisition_no   VARCHAR2(20),
  disbursed_branch VARCHAR2(30),
  disbursed_dept   VARCHAR2(50)
);