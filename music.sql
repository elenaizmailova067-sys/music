-- Таблица жанров
CREATE TABLE IF NOT EXISTS Genres (
    genre_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

-- Таблица исполнителей
CREATE TABLE IF NOT EXISTS Artists (
    artist_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL
);

-- Связь Артист - Жанр (Многие ко многим)
CREATE TABLE IF NOT EXISTS ArtistGenres (
    artist_id INTEGER REFERENCES Artists(artist_id),
    genre_id INTEGER REFERENCES Genres(genre_id),
    CONSTRAINT pk_artist_genre PRIMARY KEY (artist_id, genre_id)
);

-- Таблица альбомов
CREATE TABLE IF NOT EXISTS Albums (
    album_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    release_year INTEGER CHECK (release_year > 1900)
);

-- Связь Артист - Альбом (Многие ко многим)
CREATE TABLE IF NOT EXISTS ArtistAlbums (
    artist_id INTEGER REFERENCES Artists(artist_id),
    album_id INTEGER REFERENCES Albums(album_id),
    CONSTRAINT pk_artist_album PRIMARY KEY (artist_id, album_id)
);

-- Таблица треков
CREATE TABLE IF NOT EXISTS Tracks (
    track_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    duration_seconds INTEGER NOT NULL,
    album_id INTEGER REFERENCES Albums(album_id)
);

-- Таблица сборников
CREATE TABLE IF NOT EXISTS Collections (
    collection_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    release_year INTEGER CHECK (release_year > 1900)
);

-- Связь Трек - Сборник (Многие ко многим)
CREATE TABLE IF NOT EXISTS TrackCollections (
    track_id INTEGER REFERENCES Tracks(track_id),
    collection_id INTEGER REFERENCES Collections(collection_id),
    CONSTRAINT pk_track_collection PRIMARY KEY (track_id, collection_id)
);
