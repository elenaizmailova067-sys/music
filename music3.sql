-- 1. Самый длинный трек
SELECT title, duration_seconds 
FROM Tracks
WHERE duration_seconds = (SELECT MAX(duration_seconds) FROM Tracks);

-- 2. Треки не менее 3,5 минут (210 секунд)
SELECT title 
FROM Tracks
WHERE duration_seconds >= 210;

-- 3. Сборники, вышедшие в 2018–2020 годах
SELECT title 
FROM Collections
WHERE release_year BETWEEN 2018 AND 2020;

-- 4. Исполнители, чьё имя состоит из одного слова
SELECT name 
FROM Artists
WHERE name NOT LIKE '% %';

-- 5. Название треков, которые содержат слово «мой» или «my»
SELECT title 
FROM Tracks
WHERE title ILIKE 'my'          -- Название состоит только из "my"
   OR title ILIKE 'my %'        -- Слово в начале
   OR title ILIKE '% my'        -- Слово в конце
   OR title ILIKE '% my %'      -- Слово в середине
   OR title ILIKE 'мой' 
   OR title ILIKE 'мой %' 
   OR title ILIKE '% мой' 
   OR title ILIKE '% мой %';




