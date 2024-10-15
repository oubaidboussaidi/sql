/*1*/
select typ_lp 
from poste 
where num_p = 'P6';
/*
TYP_LP
------
unix
*/

/*2*/
select num_p, nom_p, num_s 
from poste 
where typ_lp = 'unix';
/*
NUM NOM_P      NUM
--- ---------- ---
P2  Poste2     S01
P6  Poste6     S11
*/

/*3*/
select num_l, nom_l 
from logiciel 
where typ_lp = 'unix';
/*
select num_l, nom_l 
from logiciel 
where typ_lp = 'unix';
*/

/*4*/
select num_l 
from installer 
where num_p = 'P7';
/*
NUM_L
-----
LOG1
*/
/*5*/
select nom_l 
from logiciel 
where nom_l like '__a%';
/*
NOM_L
---------------
oracle7
oracle8
*/
/*6*/
select nom_dep 
from departement 
where nom_dep like '%t%';
/*
NOM_DEP
--------------------
gestion
informatique
*/

/*7*/
select nom_l 
from logiciel 
where nom_l like '%e' or version='5';
/*
NOM_L
---------------
front page
open office
*/

/*8*/
select num_p, nom_p 
from poste 
where num_s in ('S01','S10','S21');
/*
NUM NOM_P
--- ----------
P1  Poste1
P2  Poste2
P9  Poste9
*/

/*9*/
select * 
from logiciel 
order by date_ach asc, version desc;
/*
NUM_L NOM_L           DATE_ACH VERSION TYP_LP
----- --------------- -------- ------- ------
LOG1  oracle7         13/05/00 7.3.2   unix
LOG2  oracle8         15/05/00 8.0     unix
LOG5  open office     03/06/02 5       unix
LOG3  sql server      12/04/03 7
LOG7  office98        03/06/03 98
LOG4  front page      03/06/03 5       unix
LOG6  sql *plus       03/06/03 2.0
*/

/*10*/
select num_l,nom_l
from logiciel
where typ_lp is NULL or typ_lp!='unix'
order by date_ach desc;
/*
NUM_L NOM_L
----- ---------------
LOG6  sql *plus
LOG7  office98
LOG3  sql server
*/

/*11*/
select num_l,nom_l
from logiciel
where date_ach between '01/01/2000' and '01/01/2005';
/*
NUM_L NOM_L
----- ---------------
LOG1  oracle7
LOG2  oracle8
LOG3  sql server
LOG4  front page
LOG5  open office
LOG6  sql *plus
LOG7  office98
*/

/*12*/
select num_l,nom_l
from logiciel
where extract(year from date_ach)='2003';
/*
NUM_L NOM_L
----- ---------------
LOG3  sql server
LOG4  front page
LOG6  sql *plus
LOG7  office98
*/
/*13*/
insert into installer (num_p, num_l, date_inst) values ('P5', 'LOG2',TO_DATE('2024-09-15','yyyy-mm-dd'));
select num_l 
from installer
where date_inst>=add_months(sysdate,-3);
/*
NUM_L
-----
LOG2
*/


/*14*/
select count(*) 
from logiciel;
/*
COUNT(*)
----------
         7

*/

/*15*/
select num_p,count(num_l) 
from installer 
group by num_p;
/*
NUM COUNT(NUM_L)
--- ------------
P1             2
P2             2
P3             1
P4             1
P5             3
P7             1
*/

/*16*/
select num_l,count(num_p) 
from installer 
group by num_l 
having count(num_p)>2;
/*
NUM_L COUNT(NUM_P)
----- ------------
LOG1             4
*/
