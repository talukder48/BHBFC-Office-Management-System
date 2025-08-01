create table IN_PRODUCT
(
  product_code   NUMBER(4) not null,
  product_desc   VARCHAR2(30) not null,
  category       VARCHAR2(20),
  product_serial VARCHAR2(1),
  quantity       NUMBER,
  entry_user     VARCHAR2(10),
  modify_user    VARCHAR2(10),
  entry_date     DATE,
  modify_date    DATE,
  branch_code    VARCHAR2(4),
  product_limit  NUMBER(6)
);