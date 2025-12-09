BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;--1
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;--2
SELECT SUM(rating) FROM pizzeria;--1
INSERT  INTO pizzeria VALUES (10,'Kazan Pizza', 5);--2
COMMIT;--2
SELECT SUM(rating) FROM pizzeria;--1
COMMIT;--1
select sum(rating) from pizzeria;--1
select sum(rating) from pizzeria;--2