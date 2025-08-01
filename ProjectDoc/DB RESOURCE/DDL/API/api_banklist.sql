-- Create table
create table API_BANKLIST
(
  bank_id                 VARCHAR2(15) not null,
  collection_account      VARCHAR2(13),
  vat_account             VARCHAR2(13),
  bank_code               VARCHAR2(6),
  reference               VARCHAR2(100),
  status                  VARCHAR2(1),
  user_name               VARCHAR2(100),
  user_password           VARCHAR2(100),
  token_link              VARCHAR2(200),
  accountsave_link        VARCHAR2(200),
  accountmodify_link      VARCHAR2(200),
  branchsave_link         VARCHAR2(200),
  transactionpuller_link  VARCHAR2(200),
  transactionconfirm_link VARCHAR2(200)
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
alter table API_BANKLIST
  add primary key (BANK_ID)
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
