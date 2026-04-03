-- Determine the top 3 most ordered pizza types based on revenue for each pizza category

SELECT 
    category,
    name,
    revenue
FROM (
    SELECT 
        pizza_types.category,
        pizza_types.name,
        SUM(order_details.quantity * pizzas.price) AS revenue,
        ROW_NUMBER() OVER (
            PARTITION BY pizza_types.category 
            ORDER BY SUM(order_details.quantity * pizzas.price) DESC
        ) AS rn
    FROM pizza_types
    JOIN pizzas 
        ON pizza_types.pizza_type_id = pizzas.pizza_type_id
    JOIN order_details 
        ON order_details.pizza_id = pizzas.pizza_id
    GROUP BY 
        pizza_types.category, 
        pizza_types.name
) AS ranked
WHERE rn <= 3;