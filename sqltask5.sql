CREATE TABLE Library (
    book_id INT,
    title VARCHAR(100),
    library_id INT
);

CREATE TABLE Libraries (
    library_id INT,
    library_name VARCHAR(100),
    location VARCHAR(100)
);

INSERT INTO Library VALUES
(1, 'Harry Potter', 101),
(2, 'Data Structures', 102),
(3, 'The Alchemist', 101),
(4, 'DBMS Concepts', 103),
(5, 'Wings of Fire', 104);

INSERT INTO Libraries VALUES
(101, 'Central Library', 'Bangalore'),
(102, 'City Library', 'Mysore'),
(103, 'Public Library', 'Chennai'),
(105, 'Community Library', 'Hyderabad');

SELECT Library.title, Libraries.library_name
FROM Library
INNER JOIN Libraries
ON Library.library_id = Libraries.library_id;

SELECT Library.title, Libraries.library_name
FROM Library
LEFT JOIN Libraries
ON Library.library_id = Libraries.library_id;

SELECT Library.title, Libraries.library_name
FROM Library
RIGHT JOIN Libraries
ON Library.library_id = Libraries.library_id;

SELECT Library.title, Libraries.library_name
FROM Library
LEFT JOIN Libraries
ON Library.library_id = Libraries.library_id

UNION

SELECT Library.title, Libraries.library_name
FROM Library
RIGHT JOIN Libraries
ON Library.library_id = Libraries.library_id;