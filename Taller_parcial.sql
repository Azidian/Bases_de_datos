-- Mostrar los 10 primeros actores (id y nombre).
SELECT a.actor_id, a.first_name, a.last_name
FROM actor a
-- ORDER BY actor_id ASC -- DESC 
LIMIT 10;

-- Listar títulos de películas cuya duración (length) sea mayor a 120 minutos.
SELECT f.title, f.length 
FROM film f
WHERE f.length >120;

-- Obtener los clientes (customer_id, nombre) que viven en la ciudad cuyo id sea 300.
SELECT c.customer_id, c.first_name, c.last_name, city.city_id
FROM customer c, address a, city 
WHERE c.address_id = a.address_id
AND a.city_id = city.city_id
AND city.city_id = 300;

-- Contar cuántas películas hay por cada idioma (language). Mostrar language_id y conteo.
SELECT l.language_id, l.name AS idioma, COUNT(*) AS cantidad_peliculas
FROM film f
JOIN language l ON f.language_id = l.language_id
GROUP BY l.language_id, l.name;

-- Listar las 5 categorías con mayor número de películas (category + conteo).

-- Contar cuántas películas tiene cada categoría.
-- Ordenar de mayor a menor.
-- Mostrar solo las 5 primeras.

SELECT c.name, COUNT(fc.film_id) AS total_peliculas
FROM category c
JOIN film_category fc ON c.category_id = fc.category_id
GROUP BY c.name 
ORDER BY total_peliculas DESC
LIMIT 5;

-- Encontrar las 10 películas más alquiladas (title y número de rentals).
SELECT film.title, film.film_id, COUNT(rental.rental_id) AS num_rentals
FROM film
JOIN inventory ON inventory.film_id = film.film_id 
JOIN rental ON rental.inventory_id = inventory.inventory_id 
GROUP BY film.title, film.film_id
ORDER BY num_rentals DESC
LIMIT 10;

-- Listar empleados (staff) y el total de pagos (suma amount) que recibieron, ordenar descendente. 
SELECT s.staff_id, SUM(p.amount) AS total_pagos
FROM staff s
JOIN payment p ON s.staff_id = p.staff_id
GROUP BY s.staff_id
ORDER BY total_pagos DESC;

-- Encontrar clientes que nunca han hecho un alquiler (customer_id y nombre).
SELECT c.first_name, c.last_name, c.customer_id
FROM customer c
WHERE c.customer_id NOT IN (
	SELECT r.customer_id
    FROM rental r 
    -- WHERE r.rental_id IS NOT NULL
    );

-- Clientes que nunca han hecho un alquiler (versión con NOT EXISTS)
SELECT c.customer_id, c.first_name, c.last_name
FROM customer c
WHERE NOT EXISTS (
    SELECT 1
    FROM rental r
    WHERE r.customer_id = c.customer_id
);

-- Mostrar películas (title) que pertenecen a la categoría 'Action'.
SELECT f.title
FROM film f
INNER JOIN film_category fc ON f.film_id = fc.film_id
INNER JOIN category c ON fc.category_id = c.category_id
WHERE c.name = 'Action';

-- Listar películas estrenadas entre 2006 y 2007 con su idioma y duración.
SELECT f.title, l.name AS language, f.length
FROM film f
INNER JOIN language l ON f.language_id = l.language_id
WHERE f.release_year BETWEEN 2006 AND 2007;

-- Obtener clientes que han hecho pagos en efectivo (payment) (customer_id y suma de amounts).
SELECT p.customer_id, SUM(p.amount) AS total_paid
FROM payment p
GROUP BY p.customer_id
ORDER BY total_paid DESC;

-- Listar películas que NO tienen copias en la tienda con store_id = 1.
SELECT film.title
FROM film f
WHERE NOT EXISTS (
	SELECT 1
    FROM inventory i
    WHERE i.film_id = f.film_id
     AND i.store_id = 1
    );
    
-- Encontrar clientes que han alquilado películas de la categoría 'Comedy'.
SELECT DISTINCT c.customer_id, c.first_name, c.last_name
FROM customer c
INNER JOIN rental r ON c.customer_id = r.customer_id
INNER JOIN inventory i ON r.inventory_id = i.inventory_id
INNER JOIN film f ON i.film_id = f.film_id
INNER JOIN film_category fc ON f.film_id = fc.film_id
INNER JOIN category ca ON fc.category_id = ca.category_id
WHERE ca.name = 'Comedy';

-- Listar empleados que no están asociados a ningún pago (NOT EXISTS).
SELECT s.first_name, s.last_name
FROM staff s
WHERE NOT EXISTS(
	SELECT 1
    FROM payment p 
    WHERE s.staff_id = p.staff_id
    );
    
-- Mostrar títulos de películas que tienen 'HORROR' o 'Action' (usar IN con subconsulta de categorías).
SELECT f.title
FROM film f
WHERE f.film_id IN (
    SELECT fc.film_id
    FROM film_category fc
    JOIN category c ON fc.category_id = c.category_id
    WHERE c.name IN ('Horror', 'Action')
);

-- Obtener una lista única de nombres de clientes y empleados (first_name, last_name) usando UNION.
SELECT first_name, last_name
FROM customer
UNION
SELECT first_name, last_name
FROM staff;

-- Encontrar películas que están en 'Action' y también en 'Thriller' (intersección de film_id).
SELECT f.title
FROM film f
JOIN film_category fc1 ON f.film_id = fc1.film_id
JOIN category c1 ON fc1.category_id = c1.category_id
JOIN film_category fc2 ON f.film_id = fc2.film_id
JOIN category c2 ON fc2.category_id = c2.category_id
WHERE c1.name = 'Action' AND c2.name = 'Thriller';

-- Listar películas cuyo costo de reemplazo (replacement_cost) sea mayor que el promedio de replacement_cost de todas las películas.
SELECT title, replacement_cost
FROM film
WHERE replacement_cost > (
    SELECT AVG(replacement_cost) FROM film
);

-- Para cada ciudad (city), calcular el número de clientes y mostrar las 10 ciudades con más clientes.
SELECT title, replacement_cost
FROM film
WHERE replacement_cost > (
    SELECT AVG(replacement_cost) FROM film
);

-- Encontrar las películas cuyos títulos comienzan con 'A' y que no han sido alquiladas nunca 
SELECT f.title
FROM film f
WHERE f.title LIKE 'A%'
AND f.film_id NOT IN (
    SELECT i.film_id
    FROM inventory i
    JOIN rental r ON i.inventory_id = r.inventory_id
);

-- Para cada película, mostrar title y el número de actores que participan (ordenar por número de actores descendente).
SELECT f.title, COUNT(fa.actor_id) AS num_actors
FROM film f
JOIN film_actor fa ON f.film_id = fa.film_id
GROUP BY f.film_id, f.title
ORDER BY num_actors DESC;
