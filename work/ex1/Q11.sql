SELECT country_id, count(*) AS cities FROM city
    GROUP BY country_id
    HAVING count(*) >= 20;