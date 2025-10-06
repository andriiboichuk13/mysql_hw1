use hw1;
 -- використовуємо базу даних

insert into people_names (name) values
('Alice'),
('Bob'),
('Charlie'),
('Oleg'),
('Jamal'),
('Dazdraperm'),
('Anhelina');
 -- вставляємо імена

insert into people_surnames(surname) values
('Zinaidovna'),
('Zelenskyi'),
('Adamiuk'),
('ksechnenko'),
('Tumbler'),
('Shrekovna'),
('Shynkarenko');
 -- вставляємо прізвища

insert into people_school(score_math, score_ukr, score_hist, score_eng) values
(150, 130, 132, 180),
(67, 41, 69, 52),
(69, 160, 169, 200),
(0, 0, 0, 0),
(100, 100, 100, 100),
(99, 68, 170, 178),
(200, 200, 200, 200);
 -- наповнюємо таблицю нмт
alter table people_school
add column score_nmt decimal(5,2) generated always as ((score_math + score_ukr + score_hist + score_eng)/4);
 -- обраховуємо середній бал нмт

insert into citizen_data(job, criminal_record, communist_party_affiliation, age, marriage_status) values
("-", False, False, 54, False),
("Data Scientist", False, False, 23, False),
("Clown", True, True, 71, True),
("President of the Communist Party", False, False, 155, True),
("Competitive Gamer", True, False, 14, False),
("Sex Worker", False, True, 14, True),
("Data Engineer", True, True, 27, True);
 -- додаємо цивільні записи
insert into people_sexuality (sex_natural, sex_desc) values
(True, ''),
(False, 'Pansexual'),
(True, ''),
(True, ''),
(False, 'Helicopter'),
(False, 'Gay asf'),
(True, '');
 -- додаєм сексуальність
alter table people_sexuality
add column mental_illness bool;
 -- додаємо пусту колонку ментал ілнес
SET SQL_SAFE_UPDATES = 0; -- видавало помилку, тому я поставив на 0, щоб помилки не було і воно відпрацювало як хотіло
update people_sexuality
set mental_illness = case
when sex_natural = false then true
else false
end;
 -- якщо натурал = 1, то ментал ілнес = 0 і навпаки

insert into unionable (name, surname, score_math, score_ukr, score_hist, score_eng, score_nmt, job, criminal_record, communist_party_affiliation, age, marriage_status, sex_natural, sex_desc, mental_illness) values
("Andrii", 'Boichuk', 174, 164, 164, 200, 175.5, "-", false, true, 18, false, true, "", false),
("Vanya", 'Lukianets', 95, 97, 79, 75, 86.5, "prompt engineer", true, true, 18, false, false, "fire extinguisher", true);
 -- дані для юніонування




