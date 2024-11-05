--1
select e.first_Name,e.last_Name,e.department_Id,d.department_Name
from employees e left join departments d on e.Department_Id = d.Department_Id;

/*

FIRST_NAME           LAST_NAME                 DEPARTMENT_ID
-------------------- ------------------------- -------------
DEPARTMENT_NAME
------------------------------
Shelley              Higgins                             110
Accounting

William              Gietz                               110
Accounting


107 ligne(s) sÚlectionnÚe(s).
*/



--2
select e.first_name,e.last_name,e.department_id,d.department_name
from employees e join departments d on e.department_id=d.department_id
where e.department_id in (50,90);
/*
FIRST_NAME           LAST_NAME                 DEPARTMENT_ID
-------------------- ------------------------- -------------
DEPARTMENT_NAME
------------------------------
Shanta               Vollman                              50
Shipping

Alana                Walsh                                50
Shipping

Matthew              Weiss                                50
Shipping


48 ligne(s) sÚlectionnÚe(s).
*/

--3
select e.first_name,e.last_name,j.job_title,m.first_name as mngerfirstname,m.last_name as mngerlastname
from employees e
join jobs j on e.job_id=j.job_id left join employees m on e.manager_id=m.employee_id
where e.department_id=50;
/*
FIRST_NAME           LAST_NAME
-------------------- -------------------------
JOB_TITLE                           MNGERFIRSTNAME
----------------------------------- --------------------
MNGERLASTNAME
-------------------------

Douglas              Grant
Shipping Clerk                      Kevin
Mourgos


45 ligne(s) sÚlectionnÚe(s).
*/


--4
select e.first_name,e.salary
from employees e join employees m on e.manager_id=m.employee_id
where m.last_Name='King';
/*
FIRST_NAME               SALARY
-------------------- ----------
Neena                     17000
Lex                       17000
Den                       11000
Matthew                    8000
Adam                       8200
Payam                      7900
Shanta                     6500
Kevin                      5800
John                      14000
Karen                     13500
Alberto                   12000

FIRST_NAME               SALARY
-------------------- ----------
Gerald                    11000
Eleni                     10500
Michael                   13000

14 ligne(s) sÚlectionnÚe(s).
*/

--5
select e.last_name,e.first_name
from employees e join employees m on e.manager_id=m.employee_id
where m.last_Name not like 'King';

/*
LAST_NAME                 FIRST_NAME
------------------------- --------------------
Mavris                    Susan
Baer                      Hermann
Higgins                   Shelley
Gietz                     William

92 ligne(s) sÚlectionnÚe(s).
*/


--6
select concat(e.first_name,e.last_name) as full_name, d.department_name, loc.city, loc.state_province
from employees e left join departments d on e.Department_Id = d.Department_Id left join locations loc on d.location_id=loc.location_id;
/*
FULL_NAME                                     DEPARTMENT_NAME
--------------------------------------------- ------------------------------
CITY                           STATE_PROVINCE
------------------------------ -------------------------
ShelleyHiggins                                Accounting
Seattle                        Washington

WilliamGietz                                  Accounting
Seattle                        Washington


107 ligne(s) sÚlectionnÚe(s).
*/

--7
select  department_name
from departments
where department_id in (select department_id from departments minus select department_id from employees);
/*
DEPARTMENT_NAME
------------------------------
IT Helpdesk
Government Sales
Retail Sales
Recruiting
Payroll

16 ligne(s) sÚlectionnÚe(s).
*/
--8
select e.first_name,e.salary
from employees e join employees m on e.manager_id=m.employee_id
where e.salary>(select salary from employees where employee_id=103);
/*
FIRST_NAME               SALARY
-------------------- ----------
Janette                   10000
Patrick                    9500
Clara                     10500
Danielle                   9500
Lisa                      11500
Harrison                  10000
Tayler                     9600
Ellen                     11000
Michael                   13000
Hermann                   10000
Shelley                   12000

22 ligne(s) sÚlectionnÚe(s).
*/
--9
select employee_id from employees
where employee_id not in (select employee_id from job_history where department_id=90);
/*
EMPLOYEE_ID
-----------
        199
        201
        202
        203
        204
        205
        206

106 ligne(s) sÚlectionnÚe(s).
*/


--10
select employee_id from employees
where employee_id not in (select employee_id from job_history 
where job_id in(select job_id from job_history where employee_id=101));

/*
EMPLOYEE_ID
-----------
        167
        130
        100
        147
        158
        199

105 ligne(s) sÚlectionnÚe(s).
*/
