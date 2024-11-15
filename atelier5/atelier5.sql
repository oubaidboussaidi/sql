--1
 create table emp as
select employee_id,
    first_name||' '||last_name as name,
    substr(first_name,1,3)||substr(last_name,-2)||employee_id||'@hr.com'as e_mail,
    salary,commission_pct,department_id from employees
where salary > 5000;
/*
SQL> desc emp;
 Nom                                       NULL ?   Type
 ----------------------------------------- -------- ----------------------------
 EMPLOYEE_ID                                        NUMBER(6)
 NAME                                               VARCHAR2(46)
 E_MAIL                                             VARCHAR2(67)
 SALARY                                             NUMBER(8,2)
 COMMISSION_PCT                                     NUMBER(2,2)
 DEPARTMENT_ID                                      NUMBER(4)
*/

--2
create table dep as
select d.department_id,d.department_name,d.manager_id,loc.city
from locations loc join departments d on d.location_id=loc.location_id;
/*
 Nom                                       NULL ?   Type
 ----------------------------------------- -------- ----------------------------
 DEPARTMENT_ID                                      NUMBER(4)
 DEPARTMENT_NAME                           NOT NULL VARCHAR2(30)
 MANAGER_ID                                         NUMBER(6)
 CITY                                      NOT NULL VARCHAR2(30)
*/

--3
insert into emp (employee_id,name,e_mail,salary,commission_pct,department_id)
select employee_id,
    first_name||' '||last_name as name,
    substr(first_name,1,3)||substr(last_name,-2)||employee_id||'@hr.com'as e_mail,
    salary,commission_pct,department_id from employees
where salary > 5000;
/*
58 ligne(s) crÚÚe(s).
*/

--4
select upper(first_name||' '||last_name) as name,
    nvl(to_char(round(commission_pct,3),'0.000'),'aucune comiss') as commission
from employees;

/*
NAME                                           COMMISSION
---------------------------------------------- -------------
JACK LIVINGSTON                                 0.200
KIMBERELY GRANT                                 0.150
CHARLES JOHNSON                                 0.100
WINSTON TAYLOR                                 aucune comiss
JEAN FLEAUR                                    aucune comiss
MARTHA SULLIVAN                                aucune comiss
GIRARD GEONI                                   aucune comiss
NANDITA SARCHAND                               aucune comiss
ALEXIS BULL                                    aucune comiss
JULIA DELLINGER                                aucune comiss
ANTHONY CABRIO                                 aucune comiss

107 ligne(s) sÚlectionnÚe(s).
*/


--5

select 
    first_name ||' '|| last_name as name,
    to_char(hire_date,'day,"the" ddth "of" month,yyyy') as hire_date,
    to_char(next_day(add_months(hire_date,6),'lundi'),'day,"the" ddth "of" month,yyyy') as revision
from employees;

/*
NAME
----------------------------------------------
HIRE_DATE
--------------------------------------------------------------------------------
REVISION
--------------------------------------------------------------------------------
Shelley Higgins
mardi   ,the 07th of juin     ,1994
lundi   ,the 12th of dÚcembre ,1994

William Gietz
mardi   ,the 07th of juin     ,1994
lundi   ,the 12th of dÚcembre ,1994

NAME
----------------------------------------------
HIRE_DATE
--------------------------------------------------------------------------------
REVISION
--------------------------------------------------------------------------------


107 ligne(s) sÚlectionnÚe(s).

SQL>
*/

--6
select employee_id,decode(job_id,'AD_PRES','A','ST_MAN','B','IT_PROG','C','SA_REP','D','ST_CLERK','E','0') as niveau
from employees;
/*
EMPLOYEE_ID N
----------- -
        100 A
        101 0
        102 0
        103 C
        104 C
        105 C
        106 C
        107 C
        108 0
        109 0
        110 0
        107 ligne(s) sÚlectionnÚe(s).

*/

--7
update emp
set salary=(select max(salary) from employees where department_id=20)
where department_id=10;

/*

*/
-- 8
update employees e
set salary=(select max(salary) from employees where department_id=e.department_id)
where department_id in (10,20);

--9
update employees
set 
    hire_date=sysdate,
    email='votreemail@aa.com'
where manager_id=108;

--10
update employees
set salary=salary + (select max(commission_pct) from employees where department_id=20)
where manager_id=100;

--11
update employees e
set salary=salary + (select max(commission_pct) from employees where department_id=e.department_id)
where manager_id=100;