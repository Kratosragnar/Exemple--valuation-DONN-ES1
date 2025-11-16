4.

 SELECT contract_type, COUNT(*) AS nombreb_employees
 FROM Employee
 GROUP BY contract_type;
 
 5.
 
 SELECT COUNT(*) AS employees_conger_aujrd
 FROM Leave
 WHERE CURRENT_DATE BETWEEN start_date AND end_date;
 
 6. 

 SELECT
 e.id,
 e.first_name,
 e.last_name,
 t.name AS team_name
 FROM Leave l
 JOIN Employee e ON l.employee_id = e.id
 LEFT JOIN Team t ON e.team_id = t.id
 WHERE CURRENT_DATE BETWEEN l.start_date AND l.end_date;