-- First Entry
INSERT INTO artist (fname, lname) VALUES
('Hozier', NULL);

INSERT INTO musician (fname, lname) VALUES
('Andrew', 'Hozier-Byrne'),
('Fiachra', 'Kinder'),
('Alex', 'Ryan'),
('Kate', 'Ellis');

INSERT INTO label (label) VALUES
('Columbia Records');

INSERT INTO genre (genre) VALUES
('Indie rock'),
('Soul'),
('Blues');

INSERT INTO album (title, yr_released, description, label_id, cover_url, price) VALUES
('Hozier', 2014,'Debut studio album by Hozier.', 1, 'https://m.media-amazon.com/images/I/71psgynz2IL.jpg', 14.99);

INSERT INTO track (album_id, track_number, title, runtime_seconds) VALUES
(1, 1, 'Take Me to Church', 242),
(1, 2, 'Angel of Small Death and the Codeine Scene', 219),
(1, 3, 'Jackie and Wilson', 223),
(1, 4, 'Someone New', 223),
(1, 5, 'To Be Alone', 324),
(1, 6, 'From Eden', 283),
(1, 7, 'In a Week (feat. Karen Cowley)', 318),
(1, 8, 'Sedated', 208),
(1, 9, 'Work Song', 230),
(1, 10, 'Like Real People Do', 198),
(1, 11, 'It Will Come Back', 278),
(1, 12, "Foreigner's God", 225),
(1, 13, 'Cherry Wine (Live)', 240);

INSERT INTO album_to_genre (album_id, genre_id) VALUES
(1, 1),
(1, 2),
(1, 3);

INSERT INTO album_to_artist (album_id, artist_id) VALUES
(1, 1);

INSERT INTO album_to_musician (album_id, musician_id, instrument) VALUES
(1, 1, 'Vocals'),
(1, 1, 'Guitar'),
(1, 1, 'Piano'),
(1, 2, 'Drums'),
(1, 3, 'Bass'),
(1, 4, 'Cello');
