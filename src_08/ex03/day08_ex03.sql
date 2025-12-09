begin TRANSACTION ISOLATION LEVEL READ COMMITTED;--1
begin TRANSACTION ISOLATION LEVEL READ COMMITTED;--2
select * from pizzeria where name = 'Pizza Hut';--1
UPDATE  pizzeria set rating=3.6 where name = 'Pizza Hut';--2
commit;--2
select * from pizzeria where name = 'Pizza Hut';--1
COMMIT;--1
select * from pizzeria where name = 'Pizza Hut';--1
select * from pizzeria where name = 'Pizza Hut';--2