create table IT_ISSUES
(
  issuer_loc_code   VARCHAR2(4),
  subject    VARCHAR2(100),
  details    VARCHAR2(300),
  issue_type VARCHAR2(1),
  priority   VARCHAR2(1),--H=HIGH, A=AVERAGE, L=LOW
  entry_no   VARCHAR2(5),
  status     VARCHAR2(1) DEFAULT 'N',--N=NEW,R=RE OPEN, C=CLOSED, S=RESOLVED
  entry_by   VARCHAR2(45),
  entry_date DATE,
  year       varchar2(4),
  month      varchar2(2),
---CONSTRAINT ISSUE_ID UNIQUE (year, month, entry_no)
);

alter table IT_ISSUES
  add constraint ISSUE_ID unique (YEAR, MONTH, ENTRY_NO);