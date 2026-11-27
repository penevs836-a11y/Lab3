`-- Практическая работа №3 «Межтабличные связи»
-- Вариант 25
-- Код запросов LEFT JOIN и RIGHT JOIN
-- Таблицы: correspondence, correspondence_types

-- LEFT JOIN:
-- Вывести всю корреспонденцию и её виды.
-- Если у корреспонденции нет вида, поля вида будут NULL.

SELECT
    c.id,
    c.name,
    c.type_id,
    ct.name AS type_name
FROM correspondence AS c
LEFT JOIN correspondence_types AS ct
    ON c.type_id = ct.id
ORDER BY c.id;


-- RIGHT JOIN:
-- Вывести все виды корреспонденции.
-- Если для вида нет отправленной корреспонденции,
-- поля корреспонденции будут NULL.

SELECT
    c.id,
    c.name,
    c.type_id,
    ct.name AS type_name
FROM correspondence AS c
RIGHT JOIN correspondence_types AS ct
    ON c.type_id = ct.id
ORDER BY ct.id;
