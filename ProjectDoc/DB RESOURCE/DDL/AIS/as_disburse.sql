-- Create table
create table AS_DISBURSE
(
  loc_code    VARCHAR2(4) not null,
  loan_code   VARCHAR2(13) not null,
  no_of_disb  NUMBER(2) not null,
  disb_comp   VARCHAR2(1) not null,
  issu_date   DATE not null,
  disb_amt    NUMBER(13,2) not null,
  cheque_no   VARCHAR2(20) not null,
  delv_date   DATE not null,
  bankhead    VARCHAR2(12),
  entry_user  VARCHAR2(20),
  entry_date  DATE,
  update_user VARCHAR2(20),
  update_date DATE,
  auth_by     VARCHAR2(20),
  auth_on     DATE
)
tablespace INNOVATION
  pctfree 10
  initrans 1
  maxtrans 255;
-- Create/Recreate primary, unique and foreign key constraints 
alter table AS_DISBURSE
  add primary key (LOC_CODE, LOAN_CODE, NO_OF_DISB)
  using index 
  tablespace INNOVATION
  pctfree 10
  initrans 2
  maxtrans 255;
