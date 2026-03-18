-- 1. Calculate the percentage contribution of each pizza type to total revneue.

SELECT pizza_types.category, (SUM(order_details.quantity*pizzas.price) / (SELECT SUM(order_details.quantity*pizzas.price) AS total_sales 
FROM order_details JOIN pizzas
ON pizzas.pizza__id = order_details.pizza_id) *100 AS revenue
FROM pizza_types JOIN pizzas 
ON pizzas.pizza_type_id = pizza_types.pizza_type_id
JOIN order_details
ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category
ORDER BY revenue DESC;

-- 2. Analyze the cumulative reveneue generated over time.

SELECT order_date, SUM(revenue) OVER (ORDER BY order_date) AS cum_revenue 
FROM (SELECT orders.order_date, SUM(order_details.quantity*pizzas.price) as revenue
FROM order_details JOIN pizzas
ON order_details.pizza_id = pizzas.pizza_id
JOIN orders
ON orders.order_id =order_details.order_id
GROUP BY orders.order_date) as sales;

-- 3. Determine the top 3 most ordered pizza types based on revenue for each pizza category.

(SELECT category, name, revenue,
RANK() over(partition by category order by revenue desc) as rn
FROM 
(SELECT pizza_types.category, pizza_types.name,
SUM(order_details.quantity)* pizzas.price) as revenue 
FROM pizza_types JOIN pizzas
ON pizza_types.pizza_type_id=pizzas.pizza_type_id
JOIN oder_details
ON order_details.pizza_id = pizzas.pizza_id
GROUP BYpizza_type.category, pizza_types.name) as a) as b
where rn <=3;
