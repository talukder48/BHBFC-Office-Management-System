create table IN_DISBURSE_DETAILS
(
  disburse_date  DATE not null,
  disburse_sl    NUMBER(4) not null,
  product_sl     NUMBER(4) not null,
  item_product   VARCHAR2(40) not null,
  number_of_item NUMBER(4),
  serial_from    NUMBER(10),
  serial_to      NUMBER(10),
  branch_code    VARCHAR2(4)
);