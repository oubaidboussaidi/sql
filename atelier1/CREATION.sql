1/
create table departement(
    num_dep varchar(2) primary key,
    nom_dep varchar(20)
);
--trace dexecution
 Nom                                       NULL ?   Type
 ----------------------------------------- -------- ----------------------------
 NUM_DEP                                   NOT NULL VARCHAR2(2)
 NOM_DEP                                            VARCHAR2(20)

CREATE TABLE salle (
    num_S varchar(3) PRIMARY KEY,
    nom_S varchar(10),
    num_dep varchar(3), 
    FOREIGN KEY (num_dep) REFERENCES departement(num_dep));
--trace dexecution
 Nom                                       NULL ?   Type
 ----------------------------------------- -------- ----------------------------
 NUM_S                                     NOT NULL VARCHAR2(3)
 NOM_S                                              VARCHAR2(10)
 NUM_DEP                                            VARCHAR2(3)

create table poste(
    num_p varchar(3) primary key,
    nom_p varchar (10),
    num_S varchar(3), 
    FOREIGN KEY (num_S) REFERENCES salle(num_S)
);
--trace dexecution
 Nom                                       NULL ?   Type
 ----------------------------------------- -------- ----------------------------
 NUM_P                                     NOT NULL VARCHAR2(3)
 NOM_P                                              VARCHAR2(10)
 NUM_S                                              VARCHAR2(3)



create table logiciel(
    num_l varchar(5) primary key,
    nom_l varchar(15),
    date_ach date,
    version varchar(7));
--trace dexecution
Nom                                       NULL ?   Type
 ----------------------------------------- -------- ----------------------------
 NUM_L                                     NOT NULL VARCHAR2(5)
 NOM_L                                              VARCHAR2(15)
 DATE_ACH                                           DATE
 VERSION                                            VARCHAR2(7)


create table installer (
    num_p varchar(3),
    num_l varchar(5),
    date_inst date,
    primary key (num_p,num_l),
    constraint p FOREIGN key (num_p) REFERENCES poste (num_p),
    constraint p2 FOREIGN KEY (num_l) REFERENCES logiciel(num_l));

--trace dexecution
 Nom                                       NULL ?   Type
 ----------------------------------------- -------- ----------------------------
 NUM_P                                     NOT NULL VARCHAR2(3)
 NUM_L                                     NOT NULL VARCHAR2(5)
 DATE_INST                                          DATE


1/
alter table departement add date_cre date DEFAULT TO_DATE('01/01/1995','DD/MM/YYYY');

2/alter table departement add nb number(3) NOT NULL;

3/alter table departement rename column nb TO CAPACITE_MAX;

4/
alter table logiciel add release varchar(10);

5/
alter table salle modify nom_s varchar(30);

6/
create table type (
  typ_lp varchar(6),
  nom_type varchar(20)
);

7/
alter table logiciel drop column release;

8/
alter table type add primary key (typ_lp);

9/
alter table logiciel add typ_lp varchar(6);
alter table poste add typ_lp varchar(6);

10/
alter table logiciel add foreign key(typ_lp) references type (typ_lp);
alter table poste add foreign key(typ_lp) references type (typ_lp);

11/
create table dep as select * from departement;

12/
alter table dep rename to dep1;

13/
alter table departement add constraint ck_capacite check(capacite_max < 5000);

14/
alter table departement add constraint ck_unique unique(nom_dep);

15/
drop table dep1;