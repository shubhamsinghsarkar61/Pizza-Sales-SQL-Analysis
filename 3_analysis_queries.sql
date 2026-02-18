/* =====================================================
   PIZZA SALES ANALYSIS PROJECT
   Tools Used: MySQL
   Dataset Year: 2015
===================================================== */


/* Q1: Retrieve the total number of orders placed */
SELECT COUNT(order_id) AS total_orders
FROM orders;


/* Q2: Calculate the total revenue generated from pizza sales */
SELECT 
ROUND(SUM(order_details.quantity * pizzas.price),
		2) AS total_sales
FROM
order_details
	JOIN
pizzas ON pizzas.pizza_id = order_details.pizza_id



/* Q3: Identify the highest-priced pizza */
SELECT 
    pizza_types.name, pizzas.price
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
ORDER BY pizzas.price DESC
LIMIT 1;

/* Q4: Identify the most common pizza size ordered */
SELECT 
    pizzas.size,
    COUNT(order_details.order_details_id) AS order_count
FROM
    pizzas
        JOIN
    order_details ON pizzas.pizza_id = order_details.pizza_id
GROUP BY pizzas.size
ORDER BY order_count DESC;

/* Q5: List the top 5 most ordered pizza types along with their quantities */
SELECT 
    pizza_types.name, SUM(order_details.quantity) AS quantity
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    order_details ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.name
ORDER BY quantity DESC
LIMIT 5;  


/* Q6: Find the total quantity of pizzas ordered for each category */
SELECT 
    pizza_types.category,
    SUM(order_details.quantity) AS quantity
FROM
    pizza_types
        JOIN 
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    order_details ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category
ORDER BY quantity DESC;


/* Q7: Determine the distribution of orders by hour of the day */
SELECT 
    HOUR(order_time) AS hour, COUNT(order_id) AS order_count
FROM
    orders
GROUP BY HOUR(order_time)
ORDER BY  HOUR;
select order_time from orders Limit  10;


/* Q8: Find the category-wise distribution of pizza types */
SELECT 
    category, COUNT(name)
FROM
    pizza_types
GROUP BY category;

/* Q9: Calculate the average number of pizzas ordered per day */
SELECT 
    ROUND(AVG(quantity), 0) as avg_pizza_ordered_per_day
FROM
    (SELECT 
        orders.order_date, SUM(order_details.quantity) AS quantity
    FROM
        orders
    JOIN order_details ON orders.order_id = order_details.order_id
    GROUP BY orders.order_date) AS order_quantity;

/* Q10: Determine the top 3 most revenue-generating pizza types */
SELECT 
    pizza_types.name,
    SUM(order_details.quantity * pizzas.price) AS revenue
FROM
    Pizza_types
        JOIN
    pizzas ON pizzas.pizza_type_id = pizza_types.pizza_type_id
        JOIN
    order_details ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.name
ORDER BY revenue DESC
LIMIT 3;

/* Q11: Calculate the percentage contribution of each category to total revenue */
SELECT 
    pizza_types.category,
    ROUND(SUM(order_details.quantity * pizzas.price) / (SELECT 
                    ROUND(SUM(order_details.quantity * pizzas.price),
                                2) AS total_sales
                FROM
                    order_details
                        JOIN
                    pizzas ON pizzas.pizza_id = order_details.pizza_id) * 100,
            2) AS revenue
FROM
    pizza_types
        JOIN
    pizzas ON pizza_types.pizza_type_id = pizzas.pizza_type_id
        JOIN
    order_details ON order_details.pizza_id = pizzas.pizza_id
GROUP BY pizza_types.category
ORDER BY revenue DESC;


/* Q12: Analyze cumulative revenue generated over time */
select order_date,
round(sum(revenue) over(order by order_date),2) as cum_revenue 
from
(select  orders.order_date,
sum(order_details.quantity * pizzas.price) as revenue
from order_details join pizzas
on order_details.pizza_id = pizzas.pizza_id
join orders
on orders.order_id = order_details.order_id
group by orders.order_date) as sales; 

/* Q13: Determine the top 3 most revenue-generating pizza types within each category */

select name, revenue from
(select category, name, revenue,
rank() over(partition by category order by revenue desc ) as rn
from
(select pizza_types.category,pizza_types.name,
sum( (order_details.quantity) * pizzas.price) as revenue
from pizza_types join pizzas
on pizza_types.pizza_type_id =pizzas.pizza_type_id
join order_details
on order_details.pizza_id = pizzas.pizza_id
group by pizza_types.category, pizza_types.name) as a) as b
where rn <= 3;
