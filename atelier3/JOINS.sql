--1
select nom_l
from logiciel l
join installer i on l.num_l = i.num_l
join poste p on p.num_p = i.num_p
where p.num_s = 'S01';

/*
NOM_L
---------------
oracle7
sql server
open office
office98
*/

--2
select p.num_p, count(i.num_l) as nombre_logiciels
from poste p
join installer i on p.num_p = i.num_p
where p.num_p in ('P1', 'P3', 'P4', 'P7')
group by p.num_p;

/*
NUM NOMBRE_LOGICIELS
--- ----------------
P4                 1
P7                 1
P1                 2
P3                 1
*/

--3
select p.num_p
from poste p
join salle s on p.num_s = s.num_s
where s.num_dep = (select num_dep from departement where nom_dep = 'informatique');

/*
NUM
---
P1
P2
P3
P4
*/

--4
select l.nom_l
from logiciel l
left join installer i on l.num_l = i.num_l
where i.num_l is null;

/*
NOM_L
---------------
sql *plus
*/

--5
select d.nom_dep
from departement d
left join salle s on d.num_dep = s.num_dep
left join poste p on s.num_s = p.num_s
where p.num_p is null;

--6
select p.num_p, count(i.num_l) as nombre_logiciels
from poste p
join installer i on p.num_p = i.num_p
group by p.num_p
order by count(i.num_l) desc
fetch first 1 rows only;

--7
select p.num_p
from poste p
join installer i on p.num_p = i.num_p
group by p.num_p
having count(distinct i.num_l) = (select count(*) from logiciel);

--8
select distinct p2.num_p
from installer i1
join installer i2 on i1.num_l = i2.num_l
where i1.num_p = 'p5' and i2.num_p != 'p5';

--9
select l.nom_l
from logiciel l
join installer i on l.num_l = i.num_l
group by l.num_l, l.nom_l
having count(i.num_p) > (select count(*) from installer where num_l = 'log4');

--10
select l.nom_l, count(i.num_p) as nombre_installations
from logiciel l
join installer i on l.num_l = i.num_l
group by l.nom_l
order by count(i.num_p) desc
fetch first 1 rows only;

--11
select l.nom_l
from logiciel l
join installer i on l.num_l = i.num_l
group by l.num_l, l.nom_l
having count(distinct i.num_p) = (select count(*) from poste);

--12
select distinct s.num_s
from salle s
join poste p on s.num_s = p.num_s
join installer i on p.num_p = i.num_p
where i.date_inst > (select max(i2.date_inst)
                     from installer i2
                     join poste p2 on i2.num_p = p2.num_p
                     where p2.num_s = 's01');

--13
select l.nom_l, i.date_inst
from logiciel l
join installer i on l.num_l = i.num_l
group by l.nom_l, i.date_inst
having count(i.num_p) > 1;
--14
select p2.num_p
from poste p2
where not exists (
    select 1
    from installer i1
    where i1.num_p = 'p1' and i1.num_l in (select i2.num_l from installer i2 where i2.num_p = p2.num_p)
);
