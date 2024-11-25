--1
create view pieces_jaunes 
as select * from piece 
where couleur='jaunes';
-- Vue crÚÚe.





--2
create synonym pj for pieces_jaunes;
--Synonyme crÚÚ.





--3
/*
on peut effectuer toute les operations LMD
*/





--4
insert into pj values('p30','p30',200,'rouge');
/*
1 ligne crÚÚe.
*/

select * from pj;
-- aucune ligne sÚlectionnÚe

select * from piece;
/*
NUM NOM_P                               POIDS COULEUR
--- ------------------------------ ---------- --------------------
p1  ecran                                 200 noir
p2  bus                                    15 rouge
p3  afficheur                             144 noir
p4  memoire                               260 vert
p5  USB                                   543 blan
p6  carte                                 764 gris
p7  flash                                  96 rouge
p8  cable                                 200 noir
p9  clavier                               260 noir
p10 souris                                 15 vert
p30 p30                                   200 rouge

11 ligne(s) sÚlectionnÚe(s).
*/




--5
create view piece_a_envoyer (num_p,nom_p,poids_emballe) 
as select num_p,nom_p,poids*0.2 as poids_emballe 
from piece;
-- Vue crÚÚe.



--6
-- oui on peut supprimer
delete from piece_a_envoyer where num_p='p30';
/*
1 ligne supprimÚe.
*/



--7
--non on ne peut pas mettre a jour
update piece_a_envoyer set poids_emballe=30 where num_p='p1';
/*
ERREUR Ó la ligne 1 :
ORA-01733: les colonnes virtuelles ne sont pas autorisÚes ici
*/



--8
--on ne peut pas inserer
insert into piece_a_envoyer values('p40','p40',20);
/*
insert into piece_a_envoyer values('p40','p40',20)
*
ERREUR Ó la ligne 1 :
ORA-01733: les colonnes virtuelles ne sont pas autorisÚes ici
*/



--9
create sequence SEQ_P
  start with 30
  minvalue 30
  maxvalue 99
  cycle;
--SÚquence crÚÚe.



--10
insert into piece  values('p' || SEQ_P.NEXTVAL,'p',300,'rouge');
/*
1 ligne crÚÚe.
*/



--11
create index poid_idx on piece(poids);
-- Index crÚÚ.