DROP DATABASE IF EXISTS musicstoredb;
CREATE DATABASE musicstoredb;
USE musicstoredb;

CREATE TABLE artist (
    artist_id SMALLINT UNSIGNED AUTO_INCREMENT NOT NULL,
    fname VARCHAR(40),
    lname VARCHAR(40),
    date_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_update TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT pk_artist PRIMARY KEY (artist_id)
);

CREATE TABLE label (
    label_id TINYINT UNSIGNED AUTO_INCREMENT NOT NULL,
    label VARCHAR(50) NOT NULL,
    date_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_update TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT pk_label PRIMARY KEY (label_id)
);

CREATE TABLE genre (
    genre_id TINYINT UNSIGNED AUTO_INCREMENT NOT NULL,
    genre VARCHAR(25) NOT NULL,
    date_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_update TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT pk_genre PRIMARY KEY (genre_id)
);

CREATE TABLE musician (
    musician_id SMALLINT UNSIGNED AUTO_INCREMENT NOT NULL,
    fname VARCHAR(50),
    lname VARCHAR(50),
    date_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_update TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT pk_musician PRIMARY KEY (musician_id)
);

CREATE TABLE album (
    album_id SMALLINT UNSIGNED AUTO_INCREMENT NOT NULL,
    title VARCHAR(100) NOT NULL,
    yr_released YEAR,
    description TEXT,
    label_id TINYINT UNSIGNED,
    cover_url VARCHAR(255),
    price DECIMAL(6,2) NOT NULL,
    date_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_update TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    inactive TINYINT NOT NULL DEFAULT 0,
    CONSTRAINT pk_album PRIMARY KEY (album_id),
    CONSTRAINT fk_label FOREIGN KEY (label_id) REFERENCES label (label_id)
);


CREATE TABLE track (
    track_id SMALLINT UNSIGNED AUTO_INCREMENT NOT NULL,
    album_id SMALLINT UNSIGNED NOT NULL,
    track_number TINYINT UNSIGNED NOT NULL,
    title VARCHAR(100) NOT NULL,
    runtime_seconds SMALLINT UNSIGNED NOT NULL,
    date_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_update TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT pk_track PRIMARY KEY (track_id),
    CONSTRAINT fk_tra_alb FOREIGN KEY (album_id) REFERENCES album(album_id) ON DELETE CASCADE,
    CONSTRAINT uq_alb_tranum UNIQUE (album_id, track_number)
);

CREATE TABLE album_to_genre (
    album_id SMALLINT UNSIGNED,
    genre_id TINYINT UNSIGNED,
    PRIMARY KEY (album_id, genre_id),
    CONSTRAINT fk_alb_gen FOREIGN KEY (album_id) REFERENCES album (album_id) ON DELETE CASCADE,
    CONSTRAINT fk_gen_alb FOREIGN KEY (genre_id) REFERENCES genre (genre_id)
);

CREATE TABLE album_to_musician (
    album_id SMALLINT UNSIGNED,
    musician_id SMALLINT UNSIGNED,
    instrument VARCHAR(40),
    PRIMARY KEY (album_id, musician_id, instrument),
    CONSTRAINT fk_alb_mus FOREIGN KEY (album_id) REFERENCES album (album_id) ON DELETE CASCADE,
    CONSTRAINT fk_mus_alb FOREIGN KEY (musician_id) REFERENCES musician (musician_id)
);

CREATE TABLE album_to_artist (
    album_id SMALLINT UNSIGNED,
    artist_id SMALLINT UNSIGNED,
    PRIMARY KEY (album_id, artist_id),
    CONSTRAINT fk_alb_art FOREIGN KEY (album_id) REFERENCES album (album_id) ON DELETE CASCADE,
    CONSTRAINT fk_art_alb FOREIGN KEY (artist_id) REFERENCES artist (artist_id)
);
