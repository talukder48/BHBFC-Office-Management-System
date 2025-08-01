create table IN_PURCHASE_LIST
(
  purchase_date DATE not null,
  purchase_sl   NUMBER(4) not null,
  remarks       CLOB,
  entry_by      VARCHAR2(20),
  entry_on      DATE,
  reject_by     VARCHAR2(20),
  reject_on     DATE,
  auth_by       VARCHAR2(20),
  auth_on       DATE,
  branch_code   VARCHAR2(4),
  memo_no       VARCHAR2(15)
);