 1.
 
 SELECT id, first_name, last_name
 FROM Employee
 WHERE team_id IS NULL;
 
 2. 

 SELECT e.id, e.first_name, e.last_name
 FROM Employee e
 LEFT JOIN Leave l ON e.id = l.employee_id
 WHERE l.id IS NULL;
 
 3.
 
 SELECT
 l.id AS leave_id,
 l.start_date,
 l.end_date,
 e.first_name,
 e.last_name,
 t.name AS team_name
 FROM Leave l
 JOIN Employee e ON l.employee_id = e.id
 LEFT JOIN Team t ON e.team_id = t.id;