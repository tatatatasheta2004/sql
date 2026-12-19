use subqueries;


SELECT c.company_name, AVG(i.price) AS average_price
FROM company c JOIN items i ON i.company_id = c.company_id
GROUP BY c.company_id, c.company_name;

SELECT c.company_name, AVG(i.price) AS average_price
FROM company c JOIN items i ON i.company_id = c.company_id
GROUP BY c.company_id, c.company_name
HAVING AVG(i.price) > (SELECT AVG(price) FROM items);

SELECT item_id, item_name, price, company_id
FROM items
WHERE price > (SELECT AVG(price) FROM items);

SELECT emp_id, emp_fname, emp_lname, emp_dept AS dept_code
FROM employees_new
WHERE emp_dept IN (SELECT dept_code FROM departments_new WHERE dept_budget > (SELECT AVG(dept_budget * 1.0) FROM departments_new));

SELECT d.dept_code, d.dept_name
FROM departments_new d
JOIN employees_new e ON e.emp_dept = d.dept_code
GROUP BY d.dept_code, d.dept_name
HAVING COUNT(*) > (SELECT AVG(cnt * 1.0) FROM (SELECT COUNT(*) AS cnt FROM employees_new GROUP BY emp_dept) AS t); 

SELECT item_id, item_name, price, company_id
FROM items i
WHERE price < (SELECT AVG(price) FROM items WHERE company_id = i.company_id);

SELECT d.dept_code, d.dept_name, COUNT(e.emp_id) AS employee_count
FROM departments_new d JOIN employees_new e ON e.emp_dept = d.dept_code
GROUP BY d.dept_code, d.dept_name
HAVING COUNT(e.emp_id) = 1;

SELECT c.company_name, AVG(i.price) AS average_price
FROM company c JOIN items i ON i.company_id = c.company_id
GROUP BY c.company_id, c.company_name
HAVING AVG(i.price) = (SELECT MIN(avg_price)
FROM (SELECT AVG(price) AS avg_price FROM items GROUP BY company_id) AS t);

SELECT emp_id, emp_fname, emp_lname, emp_dept AS dept_code
FROM employees_new
WHERE emp_dept IN (SELECT dept_code FROM departments_new WHERE dept_budget < (SELECT AVG(dept_budget * 1.0) FROM departments_new));

WITH avg_price AS (SELECT AVG(price) AS avg_p FROM items)
SELECT i.* FROM items i CROSS JOIN avg_price a WHERE i.price > a.avg_p;

WITH item_counts AS (SELECT company_id, COUNT(*) AS item_count FROM items GROUP BY company_id)
SELECT c.company_name, ic.item_count
FROM company c JOIN item_counts ic ON ic.company_id = c.company_id;

WITH company_avg AS (SELECT company_id, AVG(price) AS avg_price FROM items GROUP BY company_id)
SELECT c.company_name, ca.avg_price
FROM company c JOIN company_avg ca ON ca.company_id = c.company_id
WHERE ca.avg_price > 2000;

WITH emp_dept_info AS (SELECT CONCAT(e.emp_fname, ' ', e.emp_lname) AS full_name, d.dept_name
FROM employees_new e JOIN departments_new d ON d.dept_code = e.emp_dept)
SELECT * FROM emp_dept_info;

WITH avg_budget AS (SELECT AVG(dept_budget * 1.0) AS avg_b FROM departments_new)
SELECT d.* FROM departments_new d CROSS JOIN avg_budget a WHERE d.dept_budget > a.avg_b;

WITH dept_counts AS (SELECT emp_dept, COUNT(*) AS emp_count FROM employees_new GROUP BY emp_dept)
SELECT d.dept_code, d.dept_name, dc.emp_count
FROM departments_new d JOIN dept_counts dc ON dc.emp_dept = d.dept_code
WHERE dc.emp_count > 1;

WITH overall AS (SELECT AVG(price) AS overall_avg FROM items),company_avg AS (SELECT company_id, AVG(price) AS avg_price FROM items GROUP BY company_id)
SELECT c.company_name, ca.avg_price
FROM company c
JOIN company_avg ca ON ca.company_id = c.company_id
CROSS JOIN overall o
WHERE ca.avg_price < o.overall_avg;