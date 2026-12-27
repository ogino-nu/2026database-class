SELECT cat.name AS category,
       COUNT(r.rental_id) AS rental_count,
       SUM(p.amount) AS total_amount
FROM category cat
JOIN film_category fc ON cat.category_id = fc.category_id
JOIN film f ON fc.film_id = f.film_id
JOIN inventory i ON f.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
LEFT JOIN payment p ON r.rental_id = p.rental_id
GROUP BY cat.name
ORDER BY rental_count DESC;