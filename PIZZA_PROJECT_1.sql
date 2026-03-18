-- 1. Retrieve the total number of order placed.

SELECT COUNT(order_id) AS no_of_order_placed FROM orders;

-- 2. Calculate the total revenue generated from pizza sales.

SELECT order_details.quantity*pizzas.price AS revenue
FROM order_details JOIN pizzas
ON pizzas.pizza_id = order_details.pizza_id;

-- 3. identify the highest priced pizza.

SELECT name, price 
FROM pizza_types JOIN pizzas
ON pizza_types.pizza_type_id = pizzas.pizza_type_id
ORDER BY pizzas.price DESC 
LIMIT 1;

-- 4. Identify the most commonly ordered pizza size.

SELECT pizzas.size, COUNT(order_details_id) AS order_count
FROM pizzas JOIN order_details
ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizzas_size
ORDER BY order_count DESC;

-- 5. List the top 5 most ordered pizza types.
-- along with their quantities

SELECT pizza_types.name, order_details.quantity
FROM pizza_types JOIN pizzas
ON pizza_types.pizza_type_id = pizzas.pizza_type_id
JOIN order_details
ON order_details.pizza_id = pizzas.pizza_id;
