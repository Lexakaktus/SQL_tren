
 begin TRANSACTION ISOLATION LEVEL REPEATABLE READ; --1
 begin TRANSACTION ISOLATION LEVEL REPEATABLE READ; --2
 select * from pizzeria where name = 'Pizza Hut';--1
 select * from pizzeria where name = 'Pizza Hut';--2
  update pizzeria set rating=4 where name = 'Pizza Hut';--1
  update pizzeria set rating=3.6 where name = 'Pizza Hut';--2
  commit;--1
  COMMIT;--2
  select * from pizzeria where name = 'Pizza Hut';--1
  select * from pizzeria where name = 'Pizza Hut';--2