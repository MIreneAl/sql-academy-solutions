Задание #123 Количество задач у сотрудника
Необходимо написать SQL-запрос, который покажет всех сотрудников, у кого в работе менее трех задач. Результат предоставить в виде: имя сотрудника, количество задач в работе.
Поля в результирующей таблице:
emp_nametask_count

Решение:
SELECT e.emp_name AS emp_name, 
       COUNT(t.id) AS task_count
FROM Employee AS e
LEFT JOIN Tasks AS t ON e.id = t.assignee_id
GROUP BY e.id, e.emp_name
HAVING task_count < 3;