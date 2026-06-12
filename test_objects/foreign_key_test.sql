CREATE TABLE TableA (
  ID int PRIMARY KEY,
  text varchar(255) NOT NULL
)

CREATE TABLE TableB (
  ID int PRIMARY KEY,
  table_id int,
  CONSTRAINT fk_table_ab FOREIGN KEY (table_id) REFERENCES TableA(ID)
)

/*
DROP TABLE TableB; 
*/

INSERT INTO TableA (ID, text)
VALUES
(0, 'test'),
(1, 'hello'),
(2, 'world'),
(3, 'filling in a table'),
(4, 'test13')


select * from TableA

INSERT INTO TableB (ID, table_id)
VALUES
(0, 0),
(1, 1),
(2, 2),
(3, 4),
(4, 2)

select * from TableB

select TableB.ID, TableA.text
from TableB
left join TableA on TableB.table_id=TableA.ID
