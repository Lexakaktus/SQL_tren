--  #1
Begin;
update pizzeria set rating=5 where name = 'Pizza Hut';
select * from pizzeria where name = 'Pizza Hut';
commit;--  #1 end


-- #2 
select * from pizzeria where name = 'Pizza Hut';
select * from pizzeria where name = 'Pizza Hut';
-- #2 end