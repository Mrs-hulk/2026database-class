SELECT country_id, count(*) AS cities FROM city
    GROUP BY country_id
    ORDER BY cities DESC;