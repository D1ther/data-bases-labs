SELECT *
FROM companies
WHERE specialization LIKE 'winery';

SELECT *
FROM vines
WHERE name LIKE 'T%';

SELECT *
FROM locations
WHERE city LIKE '%o';

SELECT *
FROM reviews
WHERE description LIKE '%wine%';

SELECT *
FROM companies
WHERE name LIKE '_h%';

SELECT *
FROM locations
WHERE country LIKE 'U__%';

SELECT *
FROM companies
WHERE owner LIKE 'M%n';

SELECT *
FROM companies
WHERE nature_approach LIKE '____';

SELECT *
FROM reviews
WHERE appraiser NOT LIKE 'anon%';

SELECT *
FROM vines
WHERE name ILIKE '%a%';

SELECT *
FROM companies
WHERE name SIMILAR TO '[CAT]%';

SELECT *
FROM locations
WHERE city LIKE 'B%' OR city LIKE '%e%';

