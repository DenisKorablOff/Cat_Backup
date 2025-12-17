-- Жанры
CREATE TABLE Genres (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL
);

-- Исполнители
CREATE TABLE Artists (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);

-- Альбомы
CREATE TABLE Albums (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    year INT CHECK (year >= 1900 AND year <= 2100)
);

-- Сборники
CREATE TABLE Compilations (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    year INT CHECK (year >= 1900 AND year <= 2100)
);

-- Треки
CREATE TABLE Tracks (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    duration INT CHECK (duration > 0),  -- длительность в секундах
    album_id INT REFERENCES Albums(id) ON DELETE CASCADE
);

-- Связь Исполнитель — Жанр (многие-ко-многим)
CREATE TABLE ArtistGenre (
    artist_id INT REFERENCES Artists(id) ON DELETE CASCADE,
    genre_id INT REFERENCES Genres(id) ON DELETE CASCADE,
    PRIMARY KEY (artist_id, genre_id)
);

-- Связь Исполнитель — Альбом (многие-ко-многим)
CREATE TABLE ArtistAlbum (
    artist_id INT REFERENCES Artists(id) ON DELETE CASCADE,
    album_id INT REFERENCES Albums(id) ON DELETE CASCADE,
    PRIMARY KEY (artist_id, album_id)
);

-- Связь Сборник — Трек (многие-ко-многим)
CREATE TABLE CompilationTrack (
    compilation_id INT REFERENCES Compilations(id) ON DELETE CASCADE,
    track_id INT REFERENCES Tracks(id) ON DELETE CASCADE,
    PRIMARY KEY (compilation_id, track_id)
);