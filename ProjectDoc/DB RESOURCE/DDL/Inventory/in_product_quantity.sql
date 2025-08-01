create table IN_PRODUCT_QUANTITY
(
  finyear      VARCHAR2(10) not null,
  branch_code  VARCHAR2(4) not null,
  product_code VARCHAR2(20),
  quantity     NUMBER,
  entry_user   VARCHAR2(10),
  entry_date   DATE,
  modify_user  VARCHAR2(10),
  modify_date  DATE
);
ALTER TABLE in_product_quantity
ADD t_price number;