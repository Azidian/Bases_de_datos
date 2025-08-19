-- Ver los atributos de cada tabla.
-- ¿Dónde encuentro la información? en la tabla film y la tabla Category, como no tienen relación usamos film_category


-- PASOS: 
-- a) Identifique los nombres de las tablas
-- b) Identifique los campos por medio de los cuales se relacionan esas tablas(Consultar el modelo)
-- c) Consulte el script


select *
from category;
select *
from category;

-- Consultar los nombres de las peliculas que pertenecen de la categoría acción
SELECT film.title
FROM film, category, film_category
WHERE category.name = 'Action'
and film.film_id = film_category.film_id 
and film_category.category_id = category.category_id;

-- 2. Consulte los nombres y los apellidos de los actores que han participado en peliculas con duracion mayor a 70 minutos.
select *
from film;

-- film duracion, actor nombre film_actor para relacionar
SELECT first_name, last_name -- , film.length
FROM film, actor, film_actor
WHERE film.length > 70
and film.film_id = film_actor.film_id 
and film_actor.actor_id  = actor.actor_id;

-- 3. Consultar los nombres y apellidos de los actores que han participado en peliculas mayor a 70 minutos y que pertenezcan a la categoria Drama
-- film duracion, actor nombre film_actor para relacionar. Categoria nombre, film_category film id, film film_id

SELECT first_name, last_name, category.name -- , film.length
FROM film, actor, film_actor, category, film_category
WHERE film.length > 70 
and category.name = "Drama"
and film.film_id = film_actor.film_id 
and film_actor.actor_id  = actor.actor_id
and film.film_id = film_category.film_id 
and film_category.category_id = category.category_id;

-- 4. Obtener los nombres de los clientes que han alquilado películas
select *
from rental; 

select distinct customer.first_name, customer.last_name
from customer, rental
where rental.customer_id = customer.customer_id;

-- 5. Consultar el nombre de los clientes asociados a la tienda nro 1
select customer.first_name, customer.last_name
from customer, store
where store.store_id = 1
and store.store_id = customer.store_id;

-- 1. Selecciona todos los actores en la base de datos Sakila
select actor.first_name, actor.last_name
from actor;

-- 2. Selecciona todos los titulos de péliculas que tienen actores cuyo nombre inicia por L
SELECT f.title, a.first_name, a.last_name
FROM film f, actor a, film_actor fa
WHERE  f.film_id = fa.film_id
AND fa.actor_id = a.actor_id
AND a.first_name LIKE "L%";

-- 2.1 Otras consultas con letras
--  AND a.first_name LIKE '%L';  -- Termina por L
--  AND a.first_name LIKE '%L%'; -- Al menos una L en cualquier posición
--  AND a.first_name LIKE '_L%'  -- Segunda letra es L
--  AND a.first_name LIKE '%L_'  -- Penúltima letra es L
--  AND a.first_name LIKE 'A%L'  -- Empieza con A y termina con L

-- 3. Seleccione el título y la duración de las peliculas que duran más de 150 minutos
SELECT *
FROM film;

SELECT f.title, f.length 
FROM film f
WHERE f.length >150;

-- 4. Mostrar el título y el año de lanzamiento de todas las peliculas
SELECT f.title, f.release_year
FROM film f;

-- 5. Encuentra el nombre de los actores que han trabajado en peliculas con duración mayor a 120 minutos
SELECT a.first_name, a.last_name, f.length
FROM actor a, film f, film_actor fa
WHERE a.actor_id = fa.actor_id
AND fa.film_id = f.film_id
AND f.length > 120;

-- 6. Seleccione el nombre y apellido de todos los actores junto con el 
-- titulo de las peliculas en las que han trabajado
SELECT a.first_name, a.last_name, f.title
FROM actor a, film f, film_actor fa
WHERE a.actor_id = fa.actor_id
AND fa. film_id = f.film_id; 

-- 7. Obtener los nombres de los clientes que NO han alquilado peliculas 
-- queremos los clientes cuyo customer_id NO aparece en rental. (USE NOT IN)
SELECT c.customer_id, c.first_name, c.last_name
FROM customer c
WHERE c.customer_id NOT IN (
    SELECT DISTINCT r.customer_id
    FROM rental r
    WHERE r.customer_id IS NOT NULL
);

-- 7. Obtener los nombres de los clientes que NO han alquilado peliculas 
-- queremos los clientes cuyo customer_id NO aparece en rental. (USE NOT EXISTS)
SELECT first_name, last_name
FROM customer c
WHERE NOT EXISTS (
    SELECT 1
    FROM rental r
    WHERE r.customer_id = c.customer_id
);

-- 8. Obtener el nombre de las peliculas que duran más de 50 minutos en unión con el nombre
-- de las peliculas que perteneces a la categoria acción.
SELECT f.title, NULL AS category
FROM film f
WHERE f.length > 50 

UNION 

SELECT f.title, c.name -- Resulta que en la union se debe devolver el mismo número de campos 
FROM film f, category c, film_category fc
WHERE f.film_id = fc.film_id
AND c.category_id = fc.category_id
AND c.name = 'Action';

-- 9. Obtener el nombre de las peliculas que duran más de 150 minutos y que pertenecen
-- a la categoría action.
SELECT f.title, c.name
FROM film f, film_category fc, category c
WHERE f.film_id = fc.film_id
AND fc.category_id = c.category_id
AND c.name = 'Action';

-- 10. Consultar el nombre de los clientes asociados a la tienda nro 1. 
select customer.first_name, customer.last_name
from customer, store
where store.store_id = 1
and store.store_id = customer.store_id;
