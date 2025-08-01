-- Create table
create table API_RESPONSE_LOG
(
  loc_code      VARCHAR2(5) not null,
  loan_code     VARCHAR2(15) not null,
  seq_id        NUMBER(20) not null,
  bank_id       VARCHAR2(10),
  tokentype     VARCHAR2(50),
  request_body  CLOB,
  response_body CLOB,
  processtime   DATE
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
alter table API_RESPONSE_LOG
  add primary key (LOC_CODE, LOAN_CODE, SEQ_ID)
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
