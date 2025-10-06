use hw1;


with mg_table as(select n.id, name, surname, score_math, score_ukr, score_hist, score_eng, score_nmt, job, criminal_record, communist_party_affiliation, age, marriage_status, sex_natural, sex_desc, mental_illness 
from people_names n
join people_surnames s on s.id = n.id
join people_school m on m.id = s.id
join citizen_data c on c.id = n.id
join people_sexuality ps on ps.id = n.id
union select * from unionable), -- поєднуємо 5 таблиць через джойн через айдішку, яка у всіх primary key auto_increment і юніонізуємо з іншою табличкою
grouped_table as(
select mental_illness, 
avg(score_nmt) as avg_nmt, 
avg(age) as avg_age 
from mg_table mg
group by mental_illness
having avg(age)>25) -- групуємо минулу таблицю по ментал іллнесу, якщо середній ейдж по цьому іллнесу більше 25. З цього вибираєм колонки ментал ілнес, середнє нмт (з ним будем порівнювати), середнє віку.

select * from mg_table tb
where tb.score_nmt > (select gp.avg_nmt from grouped_table gp where tb.mental_illness = gp.mental_illness)
order by score_nmt
limit 4; -- вибираємо 4 записи з таблиці, відсортовані від меншого до більшого, де середній бал нмт запису більший ніж загальний середній бал нмт по значенню mental_illness

