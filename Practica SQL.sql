-- -- SQLite
-- CREATE TABLE students (
-- 	id INT PRIMARY KEY,
-- 	name VARCHAR(25) NOT NULL,
-- 	last_name VARCHAR(25) NOT NULL,
-- 	spanish_score SMALLINT DEFAULT 0,
-- 	english_score SMALLINT DEFAULT 0,
-- 	science_score SMALLINT DEFAULT 0,
-- 	history_score SMALLINT DEFAULT 0
-- );


-- CREATE TABLE authors (
-- 	id INT PRIMARY KEY,
-- 	name VARCHAR(25) NOT NULL
-- );

-- CREATE TABLE books (
-- 	id INT PRIMARY KEY,
-- 	title VARCHAR(25) NOT NULL,
-- 	author_id INT REFERENCES authors(id)
-- );


-- CREATE TABLE people (
-- 	id INT PRIMARY KEY,
-- 	name VARCHAR(25) NOT NULL
-- );

-- CREATE TABLE passports (
-- 	id INT PRIMARY KEY,
-- 	number INT UNIQUE NOT NULL,
-- 	person_id INT UNIQUE REFERENCES people(id)
-- );

-- CREATE TABLE users (
-- 	id INT PRIMARY KEY,
-- 	email VARCHAR(25) UNIQUE NOT NULL
-- );

-- CREATE TABLE documents(
-- 	id INT PRIMARY KEY,
-- 	title VARCHAR(25) NOT NULL
-- );

-- CREATE TABLE user_documents(
-- 	id INT PRIMARY KEY,
-- 	user_id INT REFERENCES users (id),
-- 	document_id INT REFERENCES documents(id)
-- );


-- ALTER TABLE users 
--     ADD city VARCHAR(15) NOT NULL DEFAULT 'Alajuela';


-- ALTER TABLE users 
--     DROP COLUMN city;

-- ALTER TABLE users 
--     RENAME COLUMN city TO state 


-- INSERT INTO students (id, name, last_name, spanish_score)
-- 	VALUES (1, 'Alek', 'Castillo', 56);

-- INSERT INTO students (id, name, last_name, english_score, spanish_score)
-- 	VALUES (2, 'Juan', 'Lopez', 80, 100);
	
-- INSERT INTO students (id, name, last_name, english_score, spanish_score, science_score)
-- 	VALUES (3, 'Sam', 'Fisher', 100, 90, 60);


-- authors
-- INSERT INTO authors (id, name)
-- 	VALUES (1, 'George R. R. Martin');


-- INSERT INTO authors (id, name)
-- 	VALUES (2, 'James Clear');

-- INSERT INTO authors (id, name)
-- 	VALUES (3, 'Liu Cixin');

-- --books
-- INSERT INTO books (id, title, author_id)
-- 	VALUES (1, 'A Game of Thrones', 1);

-- INSERT INTO books (id, title, author_id)
-- 	VALUES (2, 'A Game of Thrones', 1);

-- INSERT INTO books (id, title, author_id)
-- 	VALUES (3, 'The Three-Body Problem', 3);

-- INSERT INTO books (id, title, author_id)
-- 	VALUES (4, 'Atomic Habits', 2);


-- UPDATE students SET
-- 	last_name = 'Castillo Bogantes',
-- 	english_score = 97
-- WHERE id = 1;

-- UPDATE students SET
-- 	last_name = 'Garcia'
-- WHERE id = 2;

-- DELETE FROM students
-- 	WHERE id = 3;

-- SELECT name, last_name, history_score
-- 	FROM students;


-- SELECT *
--   FROM books
--   GROUP BY author_id
--   ORDER BY title DESC; 


-- SELECT *
-- 	FROM books
-- 	WHERE author_id = 1;

-- SELECT title
-- 	FROM books
--     GROUP BY author_id
-- 	ORDER BY title ASC;

SELECT author_id, COUNT(id)
    FROM books
    GROUP BY author_id
