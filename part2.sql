-- ============================================================
-- Assignment 5 - Part 2: User / Product Mapping
-- ============================================================

CREATE DATABASE IF NOT EXISTS store;
USE store;

-- Entity: USER
-- userName is a composite attribute derived from firstName + lastName
CREATE TABLE User (
    id         INT PRIMARY KEY AUTO_INCREMENT,
    email      VARCHAR(100) NOT NULL UNIQUE,
    firstName  VARCHAR(50) NOT NULL,
    lastName   VARCHAR(50) NOT NULL,
    phone      VARCHAR(20),
    role       VARCHAR(30) NOT NULL,
    password   VARCHAR(255) NOT NULL
);

-- Entity: PRODUCT
-- 1:N relationship "Own" (User -> Product): FK placed on the "n" side (Product)
CREATE TABLE Product (
    id         INT PRIMARY KEY AUTO_INCREMENT,
    name       VARCHAR(100) NOT NULL,
    stock      INT NOT NULL DEFAULT 0,
    price      DECIMAL(10,2) NOT NULL,
    isDeleted  BOOLEAN NOT NULL DEFAULT FALSE,
    userId     INT NOT NULL,
    FOREIGN KEY (userId) REFERENCES User(id)
);
