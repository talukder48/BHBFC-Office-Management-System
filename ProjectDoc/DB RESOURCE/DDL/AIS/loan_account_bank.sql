-- Create table
create table LOAN_ACCOUNT_BANK
(
  loc_code      VARCHAR2(5) not null,
  loan_code     VARCHAR2(13) not null,
  sent_sl       NUMBER(4) not null,
  entry_type    VARCHAR2(20),
  bankid        VARCHAR2(20),
  borrower_name VARCHAR2(150),
  ln_status     CHAR(1),
  mail_id       VARCHAR2(80),
  mobile_no     VARCHAR2(30),
  entry_time    TIMESTAMP(6) default SYSDATE,
  entry_status  VARCHAR2(10)
)
tablespace INNOVATION
  pctfree 10
  initrans 1
  maxtrans 255
  storage
  (
    initial 64K
    next 1M
    minextents 1
    maxextents unlimited
  );
-- Create/Recreate primary, unique and foreign key constraints 
alter table LOAN_ACCOUNT_BANK
  add primary key (LOC_CODE, LOAN_CODE, SENT_SL)
  using index 
  tablespace INNOVATION
  pctfree 10
  initrans 2
  maxtrans 255
  storage
  (
    initial 64K
    next 1M
    minextents 1
    maxextents unlimited
  );
