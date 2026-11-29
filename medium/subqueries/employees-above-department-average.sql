
/*
=============================================================
Problem: Employees Earning Above Department Average
Difficulty: Medium
Concepts: Correlated Subquery, AVG, WHERE

Problem Summary:
    Find employees whose salary is greater than their
    department's average salary.

Approach:
    1. Calculate the average salary for each employee's department.
    2. Compare the employee's salary with that average.
    3. Return employees earning above the department average.
=============================================================
*/

SELECT
    e.employee_name,
    e.salary
FROM Employees e
WHERE e.salary > (
    SELECT AVG(salary)
    FROM Employees
    WHERE department_id = e.department_id
);
