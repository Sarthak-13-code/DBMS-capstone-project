-- Create database music_library_db;
-- use music_library_db;
-- CREATE TABLE artists (
--     artist_id INT AUTO_INCREMENT PRIMARY KEY,
--     artist_name VARCHAR(100) NOT NULL,
--     country VARCHAR(50),
--     bio TEXT,
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
-- );

-- CREATE TABLE albums (
--     album_id INT AUTO_INCREMENT PRIMARY KEY,
--     album_title VARCHAR(150) NOT NULL,
--     artist_id INT NOT NULL,
--     release_date DATE,
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
--     FOREIGN KEY (artist_id) REFERENCES artists(artist_id)
-- );

-- CREATE TABLE genres (
--     genre_id INT AUTO_INCREMENT PRIMARY KEY,
--     genre_name VARCHAR(100) NOT NULL UNIQUE,
--     description TEXT,
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
-- );

-- CREATE TABLE tracks (
--     track_id INT AUTO_INCREMENT PRIMARY KEY,
--     title VARCHAR(200) NOT NULL,
--     album_id INT NOT NULL,
--     artist_id INT NOT NULL,
--     genre_id INT NOT NULL,
--     duration_seconds INT NOT NULL,
--     release_date DATE,
--     play_count INT DEFAULT 0,
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

--     FOREIGN KEY (album_id) REFERENCES albums(album_id),
--     FOREIGN KEY (artist_id) REFERENCES artists(artist_id),
--     FOREIGN KEY (genre_id) REFERENCES genres(genre_id)
-- );

-- CREATE TABLE users (
--     user_id INT AUTO_INCREMENT PRIMARY KEY,
--     username VARCHAR(100) NOT NULL,
--     email VARCHAR(150) NOT NULL UNIQUE,
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
-- );

-- CREATE TABLE playlists (
--     playlist_id INT AUTO_INCREMENT PRIMARY KEY,
--     user_id INT NOT NULL,
--     playlist_name VARCHAR(150) NOT NULL,
--     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

--     FOREIGN KEY (user_id) REFERENCES users(user_id)
-- );

-- CREATE TABLE playlist_tracks (
--     playlist_id INT NOT NULL,
--     track_id INT NOT NULL,
--     position INT NOT NULL,
--     added_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

--     PRIMARY KEY (playlist_id, track_id),
--     FOREIGN KEY (playlist_id) REFERENCES playlists(playlist_id),
--     FOREIGN KEY (track_id) REFERENCES tracks(track_id)
-- );

-- CREATE TABLE listening_history (
--     history_id INT AUTO_INCREMENT PRIMARY KEY,
--     user_id INT NOT NULL,
--     track_id INT NOT NULL,
--     played_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

--     FOREIGN KEY (user_id) REFERENCES users(user_id),
--     FOREIGN KEY (track_id) REFERENCES tracks(track_id)
-- );

-- show tables;

-- INSERT INTO artists (artist_name, country, bio)
-- VALUES
-- ('Arijit Singh', 'India', 'Indian playback singer'),
-- ('Shreya Ghoshal', 'India', 'Indian playback singer'),
-- ('Ed Sheeran', 'United Kingdom', 'English singer-songwriter'),
-- ('Taylor Swift', 'United States', 'American singer-songwriter'),
-- ('The Weeknd', 'Canada', 'Canadian singer and songwriter'),
-- ('A R Rahman', 'India', 'Indian music composer and singer'),
-- ('Adele', 'United Kingdom', 'English singer-songwriter'),
-- ('Coldplay', 'United Kingdom', 'British rock band');

-- INSERT INTO albums (album_title, artist_id, release_date)
-- VALUES
-- ('Aashiqui 2', 1, '2013-04-06'),
-- ('Saawariya', 2, '2007-11-09'),
-- ('Divide', 3, '2017-03-03'),
-- ('1989', 4, '2014-10-27'),
-- ('After Hours', 5, '2020-03-20'),
-- ('Rockstar', 6, '2011-11-11'),
-- ('25', 7, '2015-11-20'),
-- ('Parachutes', 8, '2000-07-10');

-- INSERT INTO genres (genre_name, description)
-- VALUES
-- ('Bollywood', 'Indian Hindi film music'),
-- ('Pop', 'Popular contemporary music'),
-- ('Rock', 'Rock music featuring guitars and drums'),
-- ('Romantic', 'Music based on love and relationships'),
-- ('Classical', 'Traditional and classical music'),
-- ('Hip-Hop', 'Rhythmic music with rap vocals'),
-- ('R&B', 'Rhythm and blues music'),
-- ('Electronic', 'Music created using electronic instruments');

-- INSERT INTO tracks
-- (title, album_id, artist_id, genre_id, duration_seconds, release_date, play_count)
-- VALUES
-- ('Tum Hi Ho', 1, 1, 1, 262, '2013-04-16', 1500),
-- ('Chahun Main Ya Naa', 1, 1, 4, 300, '2013-04-16', 1200),
-- ('Saawariya', 2, 2, 1, 315, '2007-11-09', 900),
-- ('Perfect', 3, 3, 2, 263, '2017-03-03', 2500),
-- ('Shape of You', 3, 3, 2, 233, '2017-01-06', 3200),
-- ('Photograph', 3, 3, 4, 258, '2015-09-11', 1800),
-- ('Blank Space', 4, 4, 2, 231, '2014-11-10', 2800),
-- ('Style', 4, 4, 2, 231, '2014-10-27', 1700),
-- ('Blinding Lights', 5, 5, 2, 200, '2019-11-29', 4000),
-- ('Save Your Tears', 5, 5, 7, 215, '2020-03-20', 2100),
-- ('Kun Faya Kun', 6, 6, 1, 5, '2011-11-11', 1900),
-- ('Nadaan Parindey', 6, 6, 3, 360, '2011-11-11', 1300),
-- ('Hello', 7, 7, 7, 295, '2015-10-23', 3500),
-- ('Rolling in the Deep', 7, 7, 7, 228, '2010-11-29', 2900),
-- ('Yellow', 8, 8, 3, 266, '2000-06-26', 2200),
-- ('Trouble', 8, 8, 3, 273, '2000-10-23', 1100);

-- INSERT INTO users (username, email)
-- VALUES
-- ('Rahul', 'rahul@gmail.com'),
-- ('Priya', 'priya@gmail.com'),
-- ('Aman', 'aman@gmail.com'),
-- ('Sneha', 'sneha@gmail.com'),
-- ('Rohit', 'rohit@gmail.com');

-- INSERT INTO playlists (user_id, playlist_name)
-- VALUES
-- (1, 'My Favourite Songs'),
-- (1, 'Bollywood Hits'),
-- (2, 'Romantic Melodies'),
-- (2, 'Pop Collection'),
-- (3, 'Workout Music'),
-- (4, 'Chill Vibes'),
-- (4, 'Classic Rock'),
-- (5, 'Daily Playlist');

-- INSERT INTO playlist_tracks (playlist_id, track_id, position)
-- VALUES
-- (1, 1, 1), (1, 4, 2), (1, 9, 3), (1, 13, 4), (2, 1, 1), (2, 3, 2), (2, 11, 3),
-- (3, 2, 1), (3, 6, 2), (3, 13, 3), (4, 4, 1), (4, 5, 2), (4, 7, 3), (5, 9, 1),
-- (5, 12, 2), (5, 15, 3), (6, 3, 1), (6, 8, 2), (6, 14, 3), (7, 12, 1), (7, 15, 2),
-- (7, 16, 3), (8, 5, 1), (8, 10, 2), (8, 14, 3);

-- INSERT INTO listening_history (user_id, track_id, played_at)
-- VALUES
-- (1, 1, '2026-11-01 09:15:00'), (1, 4, '2026-11-01 09:20:00'),
-- (1, 9, '2026-11-01 09:25:00'), (2, 2, '2026-11-01 10:00:00'),
-- (2, 6, '2026-11-01 10:05:00'), (3, 5, '2026-11-01 11:00:00'),
-- (3, 7, '2026-11-01 11:05:00'), (4, 13, '2026-11-01 12:00:00'),
-- (4, 14, '2026-11-01 12:10:00'), (5, 15, '2026-11-01 13:00:00'),
-- (1, 3, '2026-11-02 09:00:00'), (1, 5, '2026-11-02 09:05:00'),
-- (2, 1, '2026-11-02 10:00:00'), (2, 4, '2026-11-02 10:10:00'),
-- (3, 9, '2026-11-02 11:00:00'), (3, 10, '2026-11-02 11:05:00'),
-- (4, 8, '2026-11-02 12:00:00'), (4, 12, '2026-11-02 12:05:00'),
-- (5, 11, '2026-11-02 13:00:00'), (5, 16, '2026-11-02 13:10:00'),
-- (1, 13, '2026-11-03 09:00:00'), (2, 7, '2026-11-03 10:00:00'),
-- (3, 14, '2026-11-03 11:00:00'), (4, 15, '2026-11-03 12:00:00'),
-- (5, 2, '2026-11-03 13:00:00'), (1, 6, '2026-11-04 09:00:00'),
-- (2, 9, '2026-11-04 10:00:00'), (3, 12, '2026-11-04 11:00:00'),
-- (4, 5, '2026-11-04 12:00:00'), (5, 4, '2026-11-04 13:00:00');

SELECT * FROM artists;

SELECT * FROM albums;

SELECT * FROM genres;

SELECT * FROM tracks;

SELECT * FROM users;

SELECT * FROM playlists;

SELECT * FROM playlist_tracks;

SELECT * FROM listening_history;

UPDATE artists
SET bio = 'Popular Indian playback singer known for soulful songs'
WHERE artist_id = 1;

SELECT
    t.track_id,
    t.title,
    a.artist_name,
    g.genre_name
FROM tracks t
JOIN artists a
    ON t.artist_id = a.artist_id
JOIN genres g
    ON t.genre_id = g.genre_id
WHERE
    t.title LIKE '%love%'
    OR a.artist_name LIKE '%love%'
    OR g.genre_name LIKE '%love%';
    
-- show databases;
-- use music_library_db;
-- show tables;

DELETE FROM playlist_tracks
WHERE playlist_id = 8
AND track_id = 14;

SELECT t.track_id, t.title, a.artist_name, g.genre_name
FROM tracks t
JOIN artists a ON t.artist_id = a.artist_id
JOIN genres g ON t.genre_id = g.genre_id
WHERE
    t.title LIKE '%Arijit%'
    OR a.artist_name LIKE '%Arijit%'
    OR g.genre_name LIKE '%Arijit%';
    

SELECT u.username, g.genre_name, COUNT(*) AS total_plays
FROM listening_history lh
JOIN users u ON lh.user_id = u.user_id
JOIN tracks t ON lh.track_id = t.track_id
JOIN genres g ON t.genre_id = g.genre_id
GROUP BY u.user_id, u.username, g.genre_name
ORDER BY u.username, total_plays DESC;

CREATE FULLTEXT INDEX idx_track_title
ON tracks(title);

CREATE FULLTEXT INDEX idx_artist_name
ON artists(artist_name);

CREATE INDEX idx_playlist_position
ON playlist_tracks(playlist_id, position);

EXPLAIN
SELECT *
FROM tracks
WHERE title LIKE '%love%';

EXPLAIN
SELECT *
FROM tracks
WHERE title LIKE 'love%';

EXPLAIN
SELECT *
FROM tracks
WHERE MATCH(title)
AGAINST('love' IN NATURAL LANGUAGE MODE);

CREATE VIEW track_details_view AS
SELECT t.track_id, t.title, al.album_title, a.artist_name, g.genre_name, t.duration_seconds, t.play_count
FROM tracks t
JOIN albums al
    ON t.album_id = al.album_id
JOIN artists a
    ON t.artist_id = a.artist_id
JOIN genres g
    ON t.genre_id = g.genre_id;
    
    
CREATE VIEW top_artists_view AS
SELECT
    a.artist_id,
    a.artist_name,
    SUM(t.play_count) AS total_plays
FROM artists a
JOIN tracks t
    ON a.artist_id = t.artist_id
GROUP BY a.artist_id, a.artist_name;

SELECT *
FROM track_details_view
WHERE title LIKE '%Arijit%'
   OR artist_name LIKE '%Arijit%'
   OR genre_name LIKE '%Arijit%';
   
WITH ranked_tracks AS (
    SELECT
        t.track_id,
        t.title,
        g.genre_name,
        t.play_count,
        DENSE_RANK() OVER (
            PARTITION BY t.genre_id
            ORDER BY t.play_count DESC
        ) AS track_rank
    FROM tracks t
    JOIN genres g
        ON t.genre_id = g.genre_id
)
SELECT *
FROM ranked_tracks
WHERE track_rank <= 5
ORDER BY genre_name, track_rank;

SELECT
    u.username,
    t.title AS current_track,
    lh.played_at,
    LEAD(t.title) OVER (
        PARTITION BY lh.user_id
        ORDER BY lh.played_at, lh.history_id
    ) AS next_track
FROM listening_history lh
JOIN users u
    ON lh.user_id = u.user_id
JOIN tracks t
    ON lh.track_id = t.track_id;
    
SELECT
    DATE(played_at) AS play_date,
    COUNT(*) AS daily_plays,
    SUM(COUNT(*)) OVER (
        ORDER BY DATE(played_at)
    ) AS running_total
FROM listening_history
GROUP BY DATE(played_at)
ORDER BY play_date;

SELECT
    t.track_id,
    t.title,
    al.album_title,
    t.play_count,
    SUM(t.play_count) OVER (
        PARTITION BY t.album_id
    ) AS album_total_plays,
    ROUND(
        t.play_count * 100.0 /
        NULLIF(SUM(t.play_count) OVER (
            PARTITION BY t.album_id
        ), 0), 2
    ) AS percentage_contribution
FROM tracks t
JOIN albums al
    ON t.album_id = al.album_id;