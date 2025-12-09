BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ; --1
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ; --2
UPDATE pizzeria set rating=4 where id=1; --1
UPDATE pizzeria set rating=3 where id=2; --2
UPDATE pizzeria set rating=5 where id=2; --1
UPDATE pizzeria set rating=2 where id=1; --2
COMMIT;--1
COMMIT;--2