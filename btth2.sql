CREATE DATABASE btth2;
USE btth2;

CREATE TABLE persons (
    personId INT PRIMARY KEY,
    lastName VARCHAR(255) NOT NULL,
    firstName VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255),
    city VARCHAR(255)
);

CREATE TABLE hobbies (
    id INT PRIMARY KEY,
    name VARCHAR(100) CHECK (CHAR_LENGTH(name) > 4),
    personId INT NOT NULL,
    FOREIGN KEY (personId) REFERENCES persons (personId)
);

ALTER TABLE persons
ADD COLUMN phone CHAR(11) AFTER address,
DROP COLUMN city;