-- LEFT JOIN
SELECT
    c.*,
    t.*
FROM correspondence c
LEFT JOIN types_of_correspondence t
    ON c.type_code = t.type_code;

-- RIGHT JOIN
SELECT
    c.*,
    t.*
FROM correspondence c
RIGHT JOIN types_of_correspondence t
    ON c.type_code = t.type_code;

-- Определение нарушения ссылочной целостности
SELECT
    c.*,
    t.*
FROM correspondence c
LEFT JOIN types_of_correspondence t
    ON c.type_code = t.type_code
WHERE t.type_code IS NULL;
