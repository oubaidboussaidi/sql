--1
select num_p, num_l, nom_l
from installer
join logiciel using(num_l)
order by num_p;
/*
NUM NUM_L NOM_L
--- ----- ---------------
P1  LOG1  oracle7
P1  LOG3  sql server
P2  LOG5  open office
P2  LOG7  office98
P3  LOG5  open office
P4  LOG1  oracle7
P5  LOG7  office98
P5  LOG1  oracle7
P5  LOG4  front page
P7  LOG1  oracle7

10 ligne(s) sÚlectionnÚe(s).*/

--2
select p.num_p, p.typ_lp
from poste p
join salle s on p.num_s=s.num_s
where p.typ_lp !='nc';
/*
NUM TYP_LP
--- ------
P1  tx
P2  unix
P3  pcnt
P4  tx
P6  unix

*/
--3
select nom_l
from logiciel join installer using (num_l)
where num_p='P1';

/*
NOM_L
---------------
oracle7
sql server
*/
--4
select num_p,count(i.num_l) as nbreLOGI
from poste p
left outer join installer i using(num_p)
where num_p in ('P1', 'P3', 'P4', 'P6', 'P7')
group by num_p;


/*
NUM   NBRELOGI
--- ----------
P1           2
P3           1
P4           1
P6           0
P7           1

--5
*/
select d.nom_dep,count(s.num_s)
from departement d
left join salle s on d.num_dep=s.num_dep
group by d.nom_dep;

/*
NOM_DEP              COUNT(S.NUM_S)
-------------------- --------------
informatique                      3
gestion                           2
genie civil                       1
*/

--6
select p.num_p
from poste p join salle s on p.num_s=s.num_s join departement d on s.num_dep=d.num_dep
where d.nom_dep='informatique';
/*
NUM
---
P1
P2
P3
P4
*/
--7
select l.nom_l
from logiciel l join installer i on l.num_l=i.num_l
where extract(month from l.date_ach)=5
group by l.nom_l
having count(i.num_l)>3;
/*
NOM_L
--------------- 
oracle7
*/
--8
select l.nom_l
from logiciel l left join installer i on l.num_l = i.num_l
where i.num_l is null;
/*
NOM_L
---------------
sql *plus
oracle8
*/

--9
select d.nom_dep
from departement d left join salle s on d.num_dep=s.num_dep left join poste p on s.num_s=p.num_s
where p.num_p is null;
/*aucune ligne sÚlectionnÚe*/
