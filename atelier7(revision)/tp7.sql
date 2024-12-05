SELECT d.Department_Name,d.Department_Id,
    MIN(e.Salary) AS Min_Salary,
    MAX(e.Salary) AS Max_Salary
FROM DEPARTMENTS d JOIN 
    EMPLOYEES e ON d.Department_Id = e.Department_Id
GROUP BY d.Department_Name, d.Department_Id;

SELECT j.Job_Title,COUNT(jh.Employee_Id) AS Employees_Count
FROM JOBS j JOIN JOB_HISTORY jh ON j.Job_Id = jh.Job_Id
GROUP BY 
    j.Job_Title;


select j.job_title from jobs j join employees e on e.job_id=j.job_id
GROUP BY job_title
having count()


SELECT 
    e.First_Name || ' ' || e.Last_Name AS Employee_Name, 
    e.Employee_Id, 
    e.Salary
FROM employees e join department d on e.depid=d.depid
where e.salary<(select avg(salary)from employees where departmentid=d.depid)