CREATE DATABASE IF NOT EXISTS join_practice;
USE join_practice;
CREATE TABLE departments (
department_id INT PRIMARY KEY,
department_name VARCHAR(50),
location VARCHAR(50)
);
CREATE TABLE employees (
employee_id INT PRIMARY KEY,
employee_name VARCHAR(50),
department_id INT,
salary DECIMAL(10,2),
manager_id INT,
FOREIGN KEY (department_id)
REFERENCES departments(department_id),
FOREIGN KEY (manager_id)
REFERENCES employees(employee_id)
);
INSERT INTO departments (department_id, department_name, location) VALUES
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');

INSERT INTO employees (employee_id, employee_name, department_id, salary, manager_id) VALUES
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);

-- 1. HR wants employee who belong to a department.Display their name and department names.
select e.employee_name, d.department_name
from  employees e 
inner join departments d
on e.department_id= d.department_id; 

-- 2.  HR wamts every employee ,including those without a department.alter
select e.employee_name, d.department_name
from  employees e 
left join departments d
on e.department_id= d.department_id; 

-- 3.Management wants every deparment,including empty department,with employees name.
select d.department_name, e.employee_name
from  departments d
left join employees e
on d.department_id= e.department_id; 

-- 4. Find employees who have not been  assigned any department.
select* 
from employees
where department_id is null;

-- 5.  Find departments that have no employees.
select d.department_name, e.employee_name
from  departments d
left join employees e
on d.department_id= e.department_id
where e.employee_id is null;

-- 6. Find employees working in Noida based_deparmtents.
select e.employee_name, d.department_name
from  employees e 
inner join departments d
on e.department_id= d.department_id
where d.location = "Noida";

-- 7.  Find IT employees earning more than 55,000.
select e.employee_name, e.salary,d.department_name
from  employees e 
inner join departments d
on e.department_id= d.department_id
where d.department_name = "IT"
and e.salary > 55000

-- 8.  Show employees names,department name and salaries, highest salary first.
select e.employee_name,e.salary,d.department_name
from  employees e 
left join departments d
on e.department_id= d.department_id 
order by e.salary desc;

-- 9. Display every possible employee-department pairing for a planning exercise.
select e.employee_name,d.department_name
from  employees e 
cross join departments d;

-- 10.  Show all employees and departments, including unmatched records on both side
select e.employee_name, d.department_name
from  employees e 
left join departments d
on e.department_id= d.department_id
union all
select e.employee_name, d.department_name
from  employees e 
right join departments d
on e.department_id= d.department_id
WHERE employee_name IS NULL;

-- 11. Count employees in each department,including empty departments.
SELECT d.department_name,
       COUNT(e.employee_id) AS total_employees
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- 12. Calculate each department's total salary expense, showing zero for  empty departments.
SELECT d.department_name,
       COALESCE(SUM(e.salary), 0) AS total_salary
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- 13. Find departments with at least two employees.
SELECT d.department_name,
       COUNT(e.employee_id) AS total_employees
FROM departments d
INNER JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) >= 2;

-- 14. Find the average salary for each department with employees
SELECT d.department_name,
       AVG(e.salary) AS average_salary
FROM departments d
inner JOIN employees e
ON d.department_id = e.department_id
GROUP BY d.department_id, d.department_name;

-- 15. Find the highest-paid employees(s) in each department,inlcuding ties.
SELECT e.employee_name, e.department_id, e.salary
FROM employees e
WHERE e.salary = (
    SELECT MAX(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);

-- 16. Find employees earning more than their department average.
SELECT e.employee_name, e.department_id, e.salary
FROM employees e
WHERE e.salary > (
    SELECT avg(e2.salary)
    FROM employees e2
    WHERE e2.department_id = e.department_id
);

-- 17.Display every employee with their manager name,including employees without a manager. 
SELECT e.employee_name AS employee,
       m.employee_name AS manager
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;

-- 18 Find pairs of employees working in the same department without duplicate or reversed pair.
SELECT
    e1.employee_name AS employee1,
    e2.employee_name AS employee2,
    e1.department_id
FROM employees e1
INNER JOIN employees e2
ON e1.department_id = e2.department_id
AND e1.employee_id < e2.employee_id
WHERE e1.department_id IS NOT NULL;

-- 19. Show all departments and only employees earning over 50000 retaininig departments with no qualifying employees.
SELECT d.department_name, e.employee_name, e.salary
FROM departments d
LEFT JOIN employees e
ON d.department_id = e.department_id
AND e.salary > 50000;

-- 20. find managers with at least two direct reports.
SELECT
    m.employee_name AS manager_name,
    COUNT(e.employee_id) AS total_employees
FROM employees e
INNER JOIN employees m
ON e.manager_id = m.employee_id
GROUP BY m.employee_id, m.employee_name
HAVING COUNT(e.employee_id) >= 2;