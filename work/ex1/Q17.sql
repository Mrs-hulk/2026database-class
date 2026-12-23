SELECT ca.name AS category,
avg(DATE_PART('day', r.return_date - r.rental_date)) AS average
    FROM category ca
        JOIN film_category fc ON ca.category_id = fc.category_id
        JOIN film f ON fc.film_id = f.film_id
        JOIN inventory i ON f.film_id = i.film_id
        JOIN rental r ON i.inventory_id = r.inventory_id
        WHERE r.return_date IS NOT NULL
        GROUP BY ca.name;