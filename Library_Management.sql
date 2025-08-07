-- Create the database
CREATE DATABASE IF NOT EXISTS LibraryDB;
USE LibraryDB;

-- Create the Books table
CREATE TABLE Books (
    book_id INT PRIMARY KEY,
    title VARCHAR(100),
    author VARCHAR(100),
    genre VARCHAR(50),
    status VARCHAR(20) DEFAULT 'available'
);

-- Create the Members table
CREATE TABLE Members (
    member_id INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    join_date DATE
);

-- Create the Loans table
CREATE TABLE Loans (
    loan_id INT PRIMARY KEY,
    member_id INT,
    book_id INT,
    loan_date DATE,
    return_date DATE,
    FOREIGN KEY (member_id) REFERENCES Members(member_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id)
);

-- Insert sample books
INSERT INTO Books VALUES
(1, '1984', 'George Orwell', 'Dystopian', 'available'),
(2, 'To Kill a Mockingbird', 'Harper Lee', 'Classic', 'available'),
(3, 'The Great Gatsby', 'F. Scott Fitzgerald', 'Classic', 'available');

-- Insert sample members
INSERT INTO Members VALUES
(101, 'Alice Johnson', 'alice@example.com', '2024-01-15'),
(102, 'Bob Smith', 'bob@example.com', '2024-03-22');

-- Insert a sample loan
INSERT INTO Loans VALUES
(201, 101, 1, '2024-07-01', NULL);

-- Update book status to unavailable after loan
UPDATE Books
SET status = 'unavailable'
WHERE book_id = 1;

-- Return a book (update return date and set book as available)
UPDATE Loans
SET return_date = '2024-07-10'
WHERE loan_id = 201;

UPDATE Books
SET status = 'available'
WHERE book_id = 1;

-- View all available books
SELECT * FROM Books WHERE status = 'available';

-- View all books loaned out
SELECT * FROM Books WHERE status = 'unavailable';

-- View loan history of a specific member
SELECT Loans.loan_id, Books.title, Loans.loan_date, Loans.return_date
FROM Loans
JOIN Books ON Loans.book_id = Books.book_id
WHERE Loans.member_id = 101;

-- Delete a member (and all their loans)
DELETE FROM Loans WHERE member_id = 102;
DELETE FROM Members WHERE member_id = 102;
