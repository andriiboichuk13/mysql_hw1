DROP DATABASE IF EXISTS hw1;
CREATE DATABASE hw1;
USE hw1;
 -- створюємо і використовуємо базу даних хв1
drop table if exists people_names;
create table people_names (
    id int primary key auto_increment,
    name VARCHAR(25)
);
 -- створили першу табличку з іменами
drop table if exists people_surnames;

create table people_surnames (
    id int primary key auto_increment,
    surname VARCHAR(25)
);
 -- створили другу табличку з призвіщами

drop table if exists people_school;
create table people_school (
    id int primary key auto_increment,
    score_math int,
    score_ukr int,
    score_hist int,
    score_eng int
);
 -- третя табличка з балами за нмт, у іншому файлі додасться стовп з середнім балом нмт
drop table if exists citizen_data;
create table citizen_data (
    id int primary key auto_increment,
    job varchar(50),
    criminal_record bool,
    communist_party_affiliation bool,
    age int,
    marriage_status bool
);
 -- записи про цих людей, як от судимість чи відношення до комуністичнох партії

drop table if exists people_sexuality;
create table people_sexuality (
    id int primary key auto_increment,
    sex_natural bool,
    sex_desc varchar(50)
);
 -- сексуальність цих людей. деск - пояснення, яка саме. У іншому файлі додасться mental_illness, де значення булл протилежне sex_natural
create table unionable(
id int primary key auto_increment,
name varchar(25), 
surname varchar(25), 
score_math int, 
score_ukr int, 
score_hist int, 
score_eng int, 
score_nmt int, 
job varchar(50), 
criminal_record bool, 
communist_party_affiliation bool, 
age int, 
marriage_status bool, 
sex_natural bool, 
sex_desc varchar(50), 
mental_illness bool);
 -- таблиця для юніонування
