/*insertion dans la table departement*/
insert into departement (num_dep,nom_dep,capacite_max) values ('D1','informatique',150);
insert into departement (num_dep,nom_dep,capacite_max) values ('D2','gestion',200);
insert into departement (num_dep,nom_dep,capacite_max) values ('D3','genie civil',110);
/*
NU NOM_DEP              DATE_CRE CAPACITE_MAX
-- -------------------- -------- ------------
D1 informatique         01/01/95          150
D2 gestion              01/01/95          200
D3 genie civil          01/01/95          110
*/

/*insertion dans la table salle*/
insert into salle (num_s,nom_s,num_dep) values ('S01','salle1','D1');
insert into salle (num_s,nom_s,num_dep) values ('S02','salle2','D1');
insert into salle (num_s,nom_s,num_dep) values ('S03','salle3','D1');
insert into salle (num_s,nom_s,num_dep) values ('S11','salle11','D2');
insert into salle (num_s,nom_s,num_dep) values ('S12','salle12','D2');
insert into salle (num_s,nom_s,num_dep) values ('S21','salle21','D3');
/*
NUM NOM_S                          NUM
--- ------------------------------ ---
S01 salle1                         D1
S02 salle2                         D1
S03 salle3                         D1
S12 salle12                        D2
S21 salle21                        D3
S11 salle11                        D2
*/

/*insertion dans la table poste*/
insert into poste (num_p,nom_p,num_s) values ('P1','Poste1','S01');
insert into poste (num_p,nom_p,num_s) values ('P2','Poste2','S01');
insert into poste (num_p,nom_p,num_s) values ('P3','Poste3','S02');
insert into poste (num_p,nom_p,num_s) values ('P4','Poste4','S03');
insert into poste (num_p,nom_p,num_s) values ('P5','Poste5','S11');
insert into poste (num_p,nom_p,num_s) values ('P6','Poste6','S11');
insert into poste (num_p,nom_p,num_s) values ('P7','Poste7','S12');
insert into poste (num_p,nom_p,num_s) values ('P8','Poste8','S12');
insert into poste (num_p,nom_p,num_s) values ('P9','Poste9','S21');

/*
NUM NOM_P      NUM TYP_LP
--- ---------- --- ------
P1  Poste1     S01
P2  Poste2     S01
P3  Poste3     S02
P4  Poste4     S03
P5  Poste5     S11
P6  Poste6     S11
P7  Poste7     S12
P8  Poste8     S12
P9  Poste9     S21
*/

/*insertion dans la table logiciel*/

insert into logiciel (num_l, nom_l, date_ach, version) values ('LOG1', 'oracle7',TO_DATE('2000-05-13','yyyy-mm-dd'),'7.3.2');
insert into logiciel (num_l, nom_l, date_ach, version) values ('LOG2', 'oracle8', TO_DATE('2000-05-15','yyyy-mm-dd'),'8.0');
insert into logiciel (num_l, nom_l, date_ach, version) values ('LOG3', 'sql server', TO_DATE('2003-04-12','yyyy-mm-dd'),'7');
insert into logiciel (num_l, nom_l, date_ach, version) values ('LOG4', 'front page', TO_DATE('2003-06-03','yyyy-mm-dd'),'5');
insert into logiciel (num_l, nom_l, date_ach, version) values ('LOG5', 'open office', TO_DATE('2002-06-03','yyyy-mm-dd'),'5');
insert into logiciel (num_l, nom_l, date_ach, version) values ('LOG6', 'sql *plus', TO_DATE('2003-06-03','yyyy-mm-dd'),'2.0');
insert into logiciel (num_l, nom_l, date_ach, version) values ('LOG7', 'office98', TO_DATE('2003-06-03','yyyy-mm-dd'),'98');
/*NUM_L NOM_L           DATE_ACH VERSION TYP_LP
----- --------------- -------- ------- ------
LOG1  oracle7         13/05/00 7.3.2
LOG2  oracle8         15/05/00 8.0
LOG3  sql server      12/04/03 7
LOG4  front page      03/06/03 5
LOG5  open office     03/06/02 5
LOG6  sql *plus       03/06/03 2.0
LOG7  office98        03/06/03 98*/

/*insertion dans la table installer*/
insert into installer (num_p, num_l, date_inst) values ('P1', 'LOG1',TO_DATE('2000-05-15','yyyy-mm-dd'));
insert into installer (num_p, num_l, date_inst) values ('P1', 'LOG3',TO_DATE('2003-05-01','yyyy-mm-dd'));
insert into installer (num_p, num_l, date_inst) values ('P2', 'LOG5',TO_DATE('2002-06-05','yyyy-mm-dd'));
insert into installer (num_p, num_l, date_inst) values ('P2', 'LOG7',TO_DATE('2000-07-15','yyyy-mm-dd'));
insert into installer (num_p, num_l, date_inst) values ('P3', 'LOG5',TO_DATE('2000-07-16','yyyy-mm-dd'));
insert into installer (num_p, num_l, date_inst) values ('P4', 'LOG1',TO_DATE('2000-05-15','yyyy-mm-dd'));
insert into installer (num_p, num_l, date_inst) values ('P5', 'LOG7',TO_DATE('2000-08-15','yyyy-mm-dd'));
insert into installer (num_p, num_l, date_inst) values ('P5', 'LOG1',TO_DATE('2000-05-19','yyyy-mm-dd'));
insert into installer (num_p, num_l, date_inst) values ('P5', 'LOG4',TO_DATE('2003-05-13','yyyy-mm-dd'));
insert into installer (num_p, num_l, date_inst) values ('P7', 'LOG1',TO_DATE('2009-05-13','yyyy-mm-dd'));
/*NUM NUM_L DATE_INS
--- ----- --------
P1  LOG1  15/05/00
P1  LOG3  01/05/03
P2  LOG5  05/06/02
P2  LOG7  15/07/00
P3  LOG5  16/07/00
P4  LOG1  15/05/00
P5  LOG7  15/08/00
P5  LOG1  19/05/00
P5  LOG4  13/05/03
P7  LOG1  13/05/09*/


/*insertion dans la table type*/
insert into type (typ_lp, nom_type) values ('tx', 'terminal x_window');
insert into type (typ_lp, nom_type) values ('unix', 'système unix');
insert into type (typ_lp, nom_type) values ('pcnt', 'pc windows nt');
insert into type (typ_lp, nom_type) values ('pcws', 'pc windows 98');
insert into type (typ_lp, nom_type) values ('nc', 'network computer');
insert into type (typ_lp, nom_type) values ('ub', 'pc ubuntu');
/*
TYP_LP NOM_TYPE
------ --------------------
tx     terminal x_window
unix   système unix
pcnt   pc windows nt
pcws   pc windows 98
nc     network computer
ub     pc ubuntu
*/


/*modification de données*/

/*q1*/
update poste set typ_lp= 'tx' where num_p in('P1','P4');
update poste set typ_lp= 'nc' where num_p in('P8','P9');
update poste set typ_lp= 'pcnt' where num_p= 'P3';
update poste set typ_lp= 'unix' where num_p in('P6','P2');

/*q2*/
update logiciel set typ_lp='unix' where num_l in ('LOG1','LOG2','LOG4','LOG5');