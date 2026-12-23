SELECT ca.name AS category, count(*) AS rentals, sum(p.amount) AS total_sales FROM category ca
    JOIN film_category fc ON ca.category_id = fc.category_id
    JOIN film f ON fc.film_id = f.film_id
    JOIN inventory i ON f.film_id = i.film_id
    JOIN rental r ON i.inventory_id = r.inventory_id
    JOIN payment p ON r.rental_id = p.rental_id
    GROUP BY ca.name
    ORDER BY rentals DESC;