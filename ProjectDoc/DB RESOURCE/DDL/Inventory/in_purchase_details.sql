create table IN_PURCHASE_DETAILS
(
  purchase_date  DATE not null,
  purchase_sl    NUMBER(4) not null,
  product_sl     NUMBER(4) not null,
  item_product   VARCHAR2(40) not null,
  number_of_item NUMBER(4),
  price          NUMBER(6),
  serial_from    NUMBER(10),
  serial_to      NUMBER(10),
  branch_code    VARCHAR2(4)
);
