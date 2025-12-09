begin TRANSACTION ISOLATION LEVEL SERIALIZABLE;--1
begin TRANSACTION ISOLATION LEVEL SERIALIZABLE; --2
SELECT * FROM pizzeria WHERE name = 'Pizza Hut'; --1
UPDATE  pizzeria set rating=3.0 where name = 'Pizza Hut';--2
COMMIT;--2
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';--1
COMMIT;--1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';--1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';--2