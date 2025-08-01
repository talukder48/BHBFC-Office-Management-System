-- Create table
create table AS_CASHBASISDATA
(
  fin_year   VARCHAR2(15) not null,
  branchcode VARCHAR2(10) not null,
  glcode     VARCHAR2(14) not null,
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
-- Create/Recreate primary, unique and foreign key constraints 
alter table AS_CASHBASISDATA
  add primary key (FIN_YEAR, BRANCHCODE, GLCODE)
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
