-- 1. Join the neccesary tables to find the total quantity of each pizza category.

SELECT pizza_types.category, SUM(order_details.quantity) AS quantity
FROM pizza_types JOIN pizzas
ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details
ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category;

-- 2. Determine the distribution of orders by hour of the day.

SELECT hour(order_time), COUNT(order_id) FROM orders
GROUP BY hour (order_time);

-- 3. Determine the category wise distribution of pizzas.

SELECT category, COUNT(name) FROM pizza_types
group by category;

-- 4. Group the orders by date and calculate the average number of pizzas ordered per day.
-- NO. OF PIZZAS ORDERD PER DAY.

SELECT AVG(daily_pizzas) FROM 
(SELECT orders.order_date, SUM(order_details.quantity) AS daily_pizzas
FROM orders JOIN order_details 
ON orders.order_id = order_details.order_id
GROUP BY orders.order_date) AS order_quantity;

-- 5. Determine the top 3 most ordered pizza types based on revenue.

SELECT pizza_types.name, SUM(order_details.quantity*pizzas.price) AS revenue
FROM pizza_types JOIN pizzas
ON pizza_types.pizza_type_id = pizza_types.pizza_type_id
JOIN order_details
ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.name 
ORDER BY revenue desc
LIMIT 3;