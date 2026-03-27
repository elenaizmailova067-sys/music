-- 1. СОЗДАНИЕ ТАБЛИЦ
CREATE TABLE Genres (
    genre_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Artists (
    artist_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

CREATE TABLE ArtistGenres (
    artist_id INTEGER REFERENCES Artists(artist_id),
    genre_id INTEGER REFERENCES Genres(genre_id),
    CONSTRAINT pk_artist_genre PRIMARY KEY (artist_id, genre_id)
);

CREATE TABLE Albums (
    album_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    release_year INTEGER CHECK (release_year > 1900)
);

CREATE TABLE ArtistAlbums (
    artist_id INTEGER REFERENCES Artists(artist_id),
    album_id INTEGER REFERENCES Albums(album_id),
    CONSTRAINT pk_artist_album PRIMARY KEY (artist_id, album_id)
);

CREATE TABLE Tracks (
    track_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_seconds INTEGER NOT NULL,
    album_id INTEGER REFERENCES Albums(album_id)
);

CREATE TABLE Collections (
    collection_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    release_year INTEGER CHECK (release_year > 1900)
);

CREATE TABLE TrackCollections (
    track_id INTEGER REFERENCES Tracks(track_id),
    collection_id INTEGER REFERENCES Collections(collection_id),
    CONSTRAINT pk_track_collection PRIMARY KEY (track_id, collection_id)
);

-- 2. ЗАПОЛНЕНИЕ ДАННЫМИ
-- Жанры (3)
INSERT INTO Genres (name) VALUES ('Rock'), ('Pop'), ('Hip-Hop');

-- Исполнители (4)
INSERT INTO Artists (name) VALUES ('Linkin Park'), ('Lady Gaga'), ('Eminem'), ('Queen');

-- Связи Артист-Жанр
INSERT INTO ArtistGenres (artist_id, genre_id) VALUES (1, 1), (2, 2), (3, 3), (4, 1);

-- Альбомы (3)
INSERT INTO Albums (title, release_year) VALUES 
('Meteora', 2003), 
('The Fame', 2008), 
('The Marshall Mathers LP', 2000);

-- Связи Артист-Альбом
INSERT INTO ArtistAlbums (artist_id, album_id) VALUES (1, 1), (2, 2), (3, 3);

-- Треки (6)
INSERT INTO Tracks (title, duration_seconds, album_id) VALUES 
('Numb', 187, 1),
('Somewhere Belong', 213, 1),
('Poker my Face', 237, 2),
('Paparazzi', 208, 2),
('Stan', 404, 3),
('The Way I Am', 290, 3);

-- Сборники (4)
INSERT INTO Collections (title, release_year) VALUES 
('Best of 2000s', 2010),
('Driving Hits', 2015),
('Relax Mix', 2020),
('Golden Anthems', 2022);

-- Связи Трек-Сборник
INSERT INTO TrackCollections (track_id, collection_id) VALUES 
(1, 1), (1, 2), (3, 1), (3, 3), (5, 1), (5, 4), (2, 2), (4, 3), (6, 4);
