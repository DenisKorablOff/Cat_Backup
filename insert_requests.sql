--Домашнее задание к лекции «Продвинутая выборка данных»

--Задание 1

-- Жанры
INSERT INTO Genres (name) VALUES ('Rock');
INSERT INTO Genres (name) VALUES ('Hip-Hop');
INSERT INTO Genres (name) VALUES ('Electronic');

-- Исполнители
INSERT INTO Artists (name) VALUES ('System of a Down');
INSERT INTO Artists (name) VALUES ('Limp Bizkit');
INSERT INTO Artists (name) VALUES ('Eminem');
INSERT INTO Artists (name) VALUES ('The Prodigy');

-- Связи исполнителей с жанрами
INSERT INTO ArtistGenre (artist_id, genre_id) VALUES (1, 1);  -- System of a Down → Rock
INSERT INTO ArtistGenre (artist_id, genre_id) VALUES (2, 1);  -- Limp Bizkit → Rock
INSERT INTO ArtistGenre (artist_id, genre_id) VALUES (3, 2);  -- Eminem → Hip-Hop
INSERT INTO ArtistGenre (artist_id, genre_id) VALUES (4, 3);  -- The Prodigy → Electronic

-- Альбомы
INSERT INTO Albums (title, year) VALUES ('Toxicity', 2001);
INSERT INTO Albums (title, year) VALUES ('Chocolate Starfish and the Hot Dog Flavored Water', 2000);
INSERT INTO Albums (title, year) VALUES ('The Marshall Mathers LP', 2000);
INSERT INTO Albums (title, year) VALUES ('The Fat of the Land', 1997);

-- Дополнительный альбом для не пустого результата запроса (задание 3, пункт 2)
INSERT INTO Albums (title, year) VALUES ('Music to Be Murdered By', 2020); -- Eminem

-- Связи исполнителей с альбомами
INSERT INTO ArtistAlbum (artist_id, album_id) VALUES (1, 1);  -- System of a Down → Toxicity
INSERT INTO ArtistAlbum (artist_id, album_id) VALUES (2, 2);  -- Limp Bizkit → Chocolate Starfish
INSERT INTO ArtistAlbum (artist_id, album_id) VALUES (3, 3);  -- Eminem → The Marshall Mathers LP
INSERT INTO ArtistAlbum (artist_id, album_id) VALUES (4, 4);  -- The Prodigy → The Fat of the Land

-- Дополнительная связь для альбома Eminem 2020 года (задание 3, пункт 2)
INSERT INTO ArtistAlbum (artist_id, album_id) VALUES (3, 5); -- Делаем связь исполнителя (Eminem) и альбома (Music to Be Murdered By)

-- Композиции/Треки + длительность
INSERT INTO Tracks (title, duration, album_id) VALUES ('Chop Suey!', 200, 1);  -- Toxicity
INSERT INTO Tracks (title, duration, album_id) VALUES ('Aerials', 240, 1);     -- Toxicity
INSERT INTO Tracks (title, duration, album_id) VALUES ('Rollin', 215, 2);      -- Chocolate Starfish
INSERT INTO Tracks (title, duration, album_id) VALUES ('Stan', 404, 3);        -- The Marshall Mathers LP
INSERT INTO Tracks (title, duration, album_id) VALUES ('The Way I Am', 290, 3); -- The Marshall Mathers LP
INSERT INTO Tracks (title, duration, album_id) VALUES ('Firestarter', 280, 4); -- The Fat of the Land
INSERT INTO Tracks (title, duration, album_id) VALUES ('Poison', 370, 4);      -- The Fat of the Land

-- Дополнительный трек для не пустого результата запроса (задание 2, пункт 5)
INSERT INTO Tracks (title, duration, album_id) VALUES ('My Name Is', 260, 3);  -- The Marshall Mathers LP (Eminem)

-- Дополнительные треки для альбома Eminem 2020 года (задание 3, пункт 2)
-- Добавлем композиции/треки в альбом (Music to Be Murdered By)
INSERT INTO Tracks (title, duration, album_id) VALUES ('Godzilla', 210, 5);
INSERT INTO Tracks (title, duration, album_id) VALUES ('Darkness', 337, 5);
INSERT INTO Tracks (title, duration, album_id) VALUES ('Unaccommodating', 221, 5);

-- Треки для проверки запроса 5 задания 2
INSERT INTO Tracks (title, duration, album_id) VALUES ('my own', 200, 3);
INSERT INTO Tracks (title, duration, album_id) VALUES ('own my', 200, 3);
INSERT INTO Tracks (title, duration, album_id) VALUES ('my', 200, 3);
INSERT INTO Tracks (title, duration, album_id) VALUES ('oh my god', 200, 3);

INSERT INTO Tracks (title, duration, album_id) VALUES ('myself', 200, 3);
INSERT INTO Tracks (title, duration, album_id) VALUES ('by myself', 200, 3);
INSERT INTO Tracks (title, duration, album_id) VALUES ('bemy self', 200, 3);
INSERT INTO Tracks (title, duration, album_id) VALUES ('myself by', 200, 3);
INSERT INTO Tracks (title, duration, album_id) VALUES ('by myself by', 200, 3);
INSERT INTO Tracks (title, duration, album_id) VALUES ('beemy', 200, 3);
INSERT INTO Tracks (title, duration, album_id) VALUES ('premyne', 200, 3);

-- Сборники
INSERT INTO Compilations (title, year) VALUES ('Their Law: The Singles 1990–2005', 2005);  -- The Prodigy
INSERT INTO Compilations (title, year) VALUES ('Curtain Call: The Hits', 2005);  -- Eminem
INSERT INTO Compilations (title, year) VALUES ('Greatest Hitz', 2005);  -- Limp Bizkit
INSERT INTO Compilations (title, year) VALUES ('Best Rock 2000s Compilation', 2005);  -- System of a Down

-- Дополнительный сборник для не пустого результата запроса (задание 2, пункт 3)
INSERT INTO Compilations (title, year) VALUES ('The Prodigy Greatest Hits 2019 Edition', 2019); -- The Prodigy

-- Связи композиций/треков со сборниками
INSERT INTO CompilationTrack (compilation_id, track_id) VALUES (1, 6);  -- Firestarter
INSERT INTO CompilationTrack (compilation_id, track_id) VALUES (1, 7);  -- Poison

INSERT INTO CompilationTrack (compilation_id, track_id) VALUES (2, 4);  -- Stan
INSERT INTO CompilationTrack (compilation_id, track_id) VALUES (2, 5);  -- The Way I Am

INSERT INTO CompilationTrack (compilation_id, track_id) VALUES (3, 3);  -- Rollin'

INSERT INTO CompilationTrack (compilation_id, track_id) VALUES (4, 1);  -- Chop Suey!
INSERT INTO CompilationTrack (compilation_id, track_id) VALUES (4, 2);  -- Aerials