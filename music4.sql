-- 1. Количество исполнителей в каждом жанре

SELECT g.name, COUNT(ag.artist_id) AS artists_count
FROM Genres g
JOIN ArtistGenres ag ON g.genre_id = ag.genre_id
GROUP BY g.name;

-- 2. Количество треков, вошедших в альбомы 2019–2020 годов

SELECT COUNT(t.track_id) AS tracks_count
FROM Tracks t
JOIN Albums a ON t.album_id = a.album_id
WHERE a.release_year BETWEEN 2019 AND 2020;

-- 3. Средняя продолжительность треков по каждому альбому

SELECT a.title, AVG(t.duration_seconds) AS avg_duration_seconds
FROM Albums a
JOIN Tracks t ON a.album_id = t.album_id
GROUP BY a.title;

-- 4. Все исполнители, которые не выпустили альбомы в 2020 году

SELECT name 
FROM Artists
WHERE name NOT IN (
    SELECT ar.name
    FROM Artists ar
    JOIN ArtistAlbums aa ON ar.artist_id = aa.artist_id
    JOIN Albums al ON aa.album_id = al.album_id
    WHERE al.release_year = 2020
);

-- 5. Названия сборников, в которых присутствует конкретный исполнитель

SELECT DISTINCT c.title
FROM Collections c
JOIN TrackCollections ct ON c.collection_id = ct.collection_id
JOIN Tracks t ON ct.track_id = t.track_id
JOIN Albums a ON t.album_id = a.album_id
JOIN ArtistAlbums aa ON a.album_id = aa.album_id
JOIN Artists ar ON aa.artist_id = ar.artist_id
WHERE ar.name = 'Daft Punk';
