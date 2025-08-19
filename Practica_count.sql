-- 1. ¿Cuántas películas hay en total?
SELECT COUNT(film_id)
FROM film;

SELECT COUNT(*) FROM film;

-- 2. ¿Cuántas películas duran más de 100 minutos?
SELECT COUNT(film.film_id)
FROM film
WHERE length>100;

-- ¿Cuántas películas tiene cada clasificación (rating)?
SELECT rating, COUNT(*)
FROM film
GROUP BY rating;

-- ¿Cuántas películas hay por cada idioma (language)?
SELECT language_id, COUNT(film_id)
FROM film
GROUP BY language_id;

-- ¿Cuántas películas hay por cada idioma (language) muestra el idioma?
SELECT l.language_id, l.name, COUNT(f.film_id)
FROM film f
JOIN language l
  ON f.language_id = l.language_id
GROUP BY l.language_id, l.name;

-- ¿Cuántas películas tiene cada categoría?
SELECT COUNT(film_id)
FROM film_category
GROUP BY category_id;

-- ¿Cuántas películas tiene cada categoría? con el nombre de la categoria
SELECT category.name, COUNT(film_category.film_id)
FROM film_category
JOIN category ON film_category.category_id = category.category_id
GROUP BY category.name;
-- group by film_category.category_id; Es mejor agrupar por lo que muestras en el SELECT

-- ¿Cuántas películas hay por cada año de lanzamiento (release_year)?
SELECT film.release_year, COUNT(film.film_id)
FROM film 
GROUP BY film.release_year;

-- ¿Cuántas películas hay por cada actor? (mostrar el nombre completo del actor y el número de películas).
SELECT actor.actor_id, actor.first_name, actor.last_name, COUNT(film_actor.film_id)
FROM actor
JOIN film_actor ON film_actor.actor_id = actor.actor_id
GROUP BY actor.actor_id, actor.first_name, actor.last_name;

-- ¿Cuántas películas hay por cada categoría y además ordena las categorías de mayor a menor
-- según el número de películas?
SELECT film_category.category_id, category.name, COUNT(film_category.film_id) AS numero_peliculas
FROM film_category
JOIN category ON category.category_id = film_category.category_id
GROUP BY film_category.category_id, category.name
ORDER BY numero_peliculas DESC;

-- Encontrar clientes que no tienen dirección asociada en la tabla address
SELECT c.first_name, c.last_name
FROM customer c
WHERE NOT EXISTS(
	SELECT 1
    FROM address a
    WHERE c.address_id = a.address_id
    );
    
    -- Encontrar películas que no han sido alquiladas nunca
    SELECT f.title
    FROM film f
    WHERE NOT EXISTS(
		SELECT 1
		FROM rental r
        JOIN inventory i ON r.inventory_id = i.inventory_id 
        AND i.film_id = f.film_id);