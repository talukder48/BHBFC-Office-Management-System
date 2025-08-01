-- Create table
create table OFFICE_ORDER
(
  entity_num   NUMBER(4) not null,
  order_date   DATE not null,
  order_sl     NUMBER(32) not null,
  subject      VARCHAR2(200),
  order_number VARCHAR2(15),
  branch       VARCHAR2(10),
  dept         VARCHAR2(50),
  type         VARCHAR2(10),
  file_name    VARCHAR2(40),
  file_doc     BLOB,
  entry_by     VARCHAR2(10),
  entry_on     DATE
);
alter table  OFFICE_ORDER add primary key(entity_num,order_date,order_sl);
