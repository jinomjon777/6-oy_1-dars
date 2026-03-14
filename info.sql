-- cars database
create database car;

-- databasega ulanish
\c car

drop table if exists car;
  
create table car  (
    id uuid primary key default gen_random_uuid(),
    title varchar(100) not null,
    price int not null,
    color varchar not null
);

-- malumot qo'shish
insert into car(title, price, color) values('Malibu', 400000000, 'qora'), ('Tracker', 240000000, 'Oq');

-- malumotni o'zgartirish
update car set title = 'Cobalt', price = 167000000, color ='Oq'  where title = 'Tracker';

-- malumotlarni o'chirish 
delete from car where title = 'Cobalt';

-- column qo'shish
alter table car add column description varchar(100) ;

alter table car rename column description to distance;

alter table car drop column distance;

alter table car rename to cars;



-- fruit database
create database fruit;

-- databasega ulanish
\c fruit

drop table if exists fruit;
-- table yaratish
create table fruit  (
    id uuid primary key default gen_random_uuid(),
    title varchar(100) not null,
    price int not null,
    color varchar not null
);

-- malumot qo'shish
insert into fruit(title, price, color) values('Olma', 20000, 'yashil'), ('Nok', 40000, 'yashil');

-- malumotni o'zgartirish
update fruit set title = 'Qulupnay', price = 50000, color ='Qizil'  where title = 'Nok';

-- malumotlarni o'chirish 
delete from fruit where title = 'Qulupnay';

-- column qo'shish
alter table fruit add column description varchar(100) ;

alter table fruit rename column description to expire_date ;

alter table fruit drop column expire_date ;

alter table fruit rename to fruits;


-- animal database
create database animal;

-- databasega ulanish
\c animal

drop table if exists animal;
-- table yaratish
create table animal (
    id uuid primary key default gen_random_uuid(),
    title varchar(100) not null,
    age int not null,
    speed varchar(50) not null
);

-- malumot qo'shish
insert into animal(title, age, speed) values('Sher', 5, '20'), ('Elephant', 4, '10');

-- malumotni o'zgartirish
update animal set title = 'Gepart', age = 7, speed ='50'  where title = 'Elephant';

-- malumotlarni o'chirish 
delete from animal where title = 'Gepart';

-- column qo'shish
alter table animal add column population varchar(100);

alter table animal rename column population to country;

alter table animal drop column country;

alter table animal rename to animals;



-- amaliyot
create database users;

\c users

drop table if exists users;

create table users  (
  id varchar primary key default gen_random_uuid(),
  username varchar(100) not null,
  email varchar not null,
  age int not null
);

insert into auth(username, email, age) values('mashhur', 'mashhur@gmail.com', '21'), ('farhod', 'farhod@gmail.com', '21');

update users set username = 'shahzod', email = 'shahzod@gmail.com', age = 22 where username = 'inomjon';

delete from users where username = 'shahzod';

alter table users add column population varchar(100);

alter table users rename column population to country;

alter table users drop column country;

alter table users rename to Speed;