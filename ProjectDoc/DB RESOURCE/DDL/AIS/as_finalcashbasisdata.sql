-- Create table
create table AS_FINALCASHBASISDATA
(
  fin_year   VARCHAR2(15),
  branchcode VARCHAR2(10),
  glcode     VARCHAR2(14),
  glname     VARCHAR2(100),
  balance    NUMBER(18,2),
  ctype      VARCHAR2(1)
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
