create table IN_DAMAGED_PRODUCT
(
  loc_code     VARCHAR2(4) not null,
  product_code NUMBER(4) not null,
  entry_date   DATE not null,
  no_of_items  NUMBER(5) not null,
  entry_by     VARCHAR2(20),
  entry_on     DATE,
  mod_by       VARCHAR2(20),
  mod_on       DATE,
  approved_by  VARCHAR2(20),
  approved_on  DATE,
  reject_by    VARCHAR2(20),
  reject_on    DATE
);