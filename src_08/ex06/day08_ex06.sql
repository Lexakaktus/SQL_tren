BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;--1
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;--2
select sum(rating) from pizzeria;--1
INSERT  INTO pizzeria VALUES (11,'Kazan Pizza 2', 4);--2
COMMIT;--2
select sum(rating) from pizzeria;--1
COMMIT;--1
select sum(rating) from pizzeria;--1
select sum(rating) from pizzeria;--2
