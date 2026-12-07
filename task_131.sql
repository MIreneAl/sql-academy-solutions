Задание #131 Количество заказов каждого зарегистрированного клиента
Дана база данных с информацией о покупках и зарегистрированных клиентах. В таблице purchases хранится информация о покупках, в таблице registered_customers - информация о зарегистрированных клиентах.

Напишите запрос для определения количества заказов, размещенных каждым зарегистрированным клиентом. Выведите customer_id и общее количество заказов, размещенных каждым клиентом.
Поля в результирующей таблице:
customer_idtotal_orders

Решение:

SELECT rs.customer_id,
    COUNT(p.customer_id) AS total_orders
FROM purchases AS p
RIGHT JOIN registered_customers AS rs ON rs.customer_id = p.customer_id
GROUP BY rs.customer_id;