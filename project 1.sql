create database LIBRARY_RECORDS ;
use LIBRARY_RECORDS;
create table authors (author_id INT PRIMARY KEY,name VARCHAR(50),country VARCHAR(50)) ;

create table books( books_id int primary key, title varchar(100),author_id INT,
published_year INT,available_copies INT,FOREIGN KEY (author_id) REFERENCES Authors(author_id)); 

 CREATE TABLE members (member_id INT PRIMARY KEY,name VARCHAR(50),join_date DATE);
 
drop table if exists Borrowed; 

CREATE TABLE Borrowed (
    borrow_id INT PRIMARY KEY,
    book_id INT,
    member_id INT,
    borrow_date DATE);

show create table Borrowed;

INSERT INTO authors VALUES (1, 'J.K. Rowling', 'UK');
INSERT INTO authors VALUES (2, 'George Orwell', 'UK');
INSERT INTO authors VALUES (3, 'Haruki Murakami', 'Japan');

INSERT INTO books VALUES (1, 'Harry Potter', 1, 1997, 5);
INSERT INTO books VALUES (2, '1984', 2, 1949, 3);
INSERT INTO books VALUES (3, 'Kafka on the Shore', 3, 2002, 2);

INSERT INTO members VALUES (1, 'naruto', '2025-01-10');
INSERT INTO members VALUES (2, 'luffy', '2025-03-15');

INSERT INTO Borrowed VALUES (1, 1, 1, '2025-09-01');
INSERT INTO Borrowed VALUES (2, 2, 2, '2025-09-05');

 -- view all books with their author names 
SELECT b.title, a.name AS author, b.published_year, b.available_copies
FROM books b JOIN authors a ON b.author_id = a.author_id;

 -- count how many books each member borrowd 
SELECT m.name, COUNT(br.borrow_id) AS total_borrowed
FROM members m LEFT JOIN borrowed br ON m.member_id = br.member_id
GROUP BY m.name;

 ---find authors and their books 
SELECT a.name AS author, b.title AS book
FROM authors a JOIN books b ON a.author_id = b.author_id;

 --list books that have less than 3 copies available 
SELECT title, available_copies
FROM books
WHERE available_copies < 3;

 --check available copies of each book 
SELECT title, available_copies
FROM books;
