-- Задание 2

-- 1. Название и продолжительность самого длительного трека.
SELECT title, duration
FROM Tracks
ORDER BY duration DESC
LIMIT 1;

-- 2. Название треков, продолжительность которых не менее 3,5 минут.
SELECT title, duration
FROM Tracks
WHERE duration >= 210
ORDER BY duration DESC;

-- Добавляем сборник The Prodigy
INSERT INTO Compilations (title, year) VALUES ('The Prodigy Greatest Hits 2019 Edition', 2019);

-- 3. Названия сборников, вышедших в период с 2018 по 2020 год включительно.
SELECT title, year
FROM Compilations
WHERE year BETWEEN 2018 AND 2020
ORDER BY year;

-- 4. Исполнители, чьё имя состоит из одного слова.
SELECT name
FROM Artists
WHERE name NOT LIKE '% %'
ORDER BY name;

-- Добавляем композицию/трек Eminem'а
INSERT INTO Tracks (title, duration, album_id) VALUES ('My Name Is', 260, 3);  -- The Marshall Mathers LP (Eminem)

-- 5. Название треков, которые содержат слово «мой» или «my».
SELECT title
FROM Tracks
WHERE title ILIKE '%мой%' OR title ILIKE '%my%';

-- Задание 3

-- 1. Количество исполнителей в каждом жанре
SELECT g.name AS genre, COUNT(ag.artist_id) AS artists_count
FROM Genres g
LEFT JOIN ArtistGenre ag ON g.id = ag.genre_id
GROUP BY g.name
ORDER BY artists_count DESC;

-- Добавляем альбом Eminem 2020
INSERT INTO Albums (title, year) VALUES ('Music to Be Murdered By', 2020);

-- Делаем связь исполнителя (Eminem) и альбома (Music to Be Murdered By)
INSERT INTO ArtistAlbum (artist_id, album_id) VALUES (3, 5);

-- Добавлем композиции/треки в альбом (Music to Be Murdered By)
INSERT INTO Tracks (title, duration, album_id) VALUES ('Godzilla', 210, 5);
INSERT INTO Tracks (title, duration, album_id) VALUES ('Darkness', 337, 5);
INSERT INTO Tracks (title, duration, album_id) VALUES ('Unaccommodating', 221, 5);

-- 2. Количество треков, вошедших в альбомы 2019–2020 годов
SELECT COUNT(t.id) AS tracks_count
FROM Tracks t
JOIN Albums a ON t.album_id = a.id
WHERE a.year BETWEEN 2019 AND 2020;

-- 3. Средняя продолжительность треков по каждому альбому
SELECT a.title AS album, AVG(t.duration) AS avg_duration
FROM Albums a
JOIN Tracks t ON a.id = t.album_id
GROUP BY a.title
ORDER BY avg_duration DESC;

-- 4. Все исполнители, которые не выпустили альбомы в 2020 году
SELECT a.name
FROM Artists a
WHERE a.id NOT IN (
    SELECT aa.artist_id
    FROM ArtistAlbum aa
    JOIN Albums al ON aa.album_id = al.id
    WHERE al.year = 2020
)
ORDER BY a.name;

-- 5. Названия сборников, в которых присутствует The Prodigy
SELECT c.title AS compilation
FROM Compilations c
JOIN CompilationTrack ct ON c.id = ct.compilation_id
JOIN Tracks t ON ct.track_id = t.id
JOIN ArtistAlbum aa ON t.album_id = aa.album_id
WHERE aa.artist_id = 4  -- The Prodigy
GROUP BY c.title
ORDER BY c.title;
