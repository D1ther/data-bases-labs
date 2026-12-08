-- оновлення записів
UPDATE locations SET city = 'Berehove', country = 'Ukraine', coordinates = '48.12, 22.38' WHERE city = 'Mukachevo';

UPDATE companies SET nature_approach = 'good' WHERE name = 'Antinori';

UPDATE vines SET pct_alco = pct_alco + 0.5 WHERE company_id IN (1, 2);

UPDATE reviews SET appraiser = DEFAULT WHERE id = 1;

UPDATE vines SET expiration_date = '2035-12-31' WHERE id IN (
	SELECT id FROM vines
	WHERE expiration_date IS NULL
	ORDER BY relize_year ASC
	LIMIT 1
);

-- видалення даних
DELETE FROM reviews WHERE id = 4;

DELETE FROM reviews WHERE rating < 5 AND vine_id = 3;

DELETE FROM vines WHERE id = 4 AND expiration_date < '2030-01-01';

DELETE FROM companies WHERE nature_approach = 'bad';

DELETE FROM locations WHERE id IN (
    SELECT id FROM locations
    WHERE country = 'Georgia'
    ORDER BY id DESC
    LIMIT 1
);

