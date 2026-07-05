-- ============================================================
-- Assignment 5 - Part 1: Musicana Records Database
-- ============================================================

CREATE DATABASE IF NOT EXISTS musicana;
USE musicana;

-- Entity: MUSICIAN
CREATE TABLE Musician (
    musicianId  INT PRIMARY KEY AUTO_INCREMENT,
    name        VARCHAR(100) NOT NULL,
    street      VARCHAR(100),
    city        VARCHAR(50),
    phone       VARCHAR(20)
);

-- Entity: INSTRUMENT
CREATE TABLE Instrument (
    instrumentName VARCHAR(50) PRIMARY KEY,
    musicalKey     VARCHAR(10) NOT NULL
);

-- Entity: ALBUM
-- 1:N relationship "Produces" (Musician -> Album) implemented as FK here,
-- since one album has exactly one producer (a Musician playing a role).
CREATE TABLE Album (
    albumId        INT PRIMARY KEY AUTO_INCREMENT,
    title          VARCHAR(150) NOT NULL UNIQUE,
    copyrightDate  DATE NOT NULL,
    producerId     INT NOT NULL,
    FOREIGN KEY (producerId) REFERENCES Musician(musicianId)
);

-- Entity: SONG
-- 1:N relationship "Contains" (Album -> Song): a song belongs to exactly one album.
CREATE TABLE Song (
    songId   INT PRIMARY KEY AUTO_INCREMENT,
    title    VARCHAR(150) NOT NULL,
    author   VARCHAR(100) NOT NULL,
    albumId  INT NOT NULL,
    FOREIGN KEY (albumId) REFERENCES Album(albumId)
);

-- M:N relationship "Plays" between Musician and Instrument
CREATE TABLE Plays (
    musicianId     INT NOT NULL,
    instrumentName VARCHAR(50) NOT NULL,
    PRIMARY KEY (musicianId, instrumentName),
    FOREIGN KEY (musicianId) REFERENCES Musician(musicianId),
    FOREIGN KEY (instrumentName) REFERENCES Instrument(instrumentName)
);

-- M:N relationship "Performs" between Musician and Song
CREATE TABLE Performs (
    musicianId INT NOT NULL,
    songId     INT NOT NULL,
    PRIMARY KEY (musicianId, songId),
    FOREIGN KEY (musicianId) REFERENCES Musician(musicianId),
    FOREIGN KEY (songId) REFERENCES Song(songId)
);
