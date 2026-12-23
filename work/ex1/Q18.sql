SELECT cn.country,
count(DISTINCT cu.customer_id) AS customer,
sum(p.amount) AS total_sales
    FROM country cn
        JOIN city c ON cn.country_id = c.country_id
        JOIN address a ON c.city_id = a.city_id
        JOIN customer cu ON a.address_id = cu.address_id
        JOIN payment p ON cu.customer_id = p.customer_id
        GROUP BY cn.country;