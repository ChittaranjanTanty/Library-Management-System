-- Common Queries for Library Management System

USE LibraryManagement;
GO

-- 1. Basic SELECT queries
-- List all books
SELECT * FROM Books;

-- List all members
SELECT * FROM Members;

-- List all active borrowings
SELECT * FROM Borrowings WHERE Status = 'Borrowed';

-- 2. JOIN queries
-- Show all borrowed books with member information
SELECT 
    b.Title,
    b.Author,
    m.FirstName + ' ' + m.LastName AS MemberName,
    br.BorrowDate,
    br.DueDate
FROM Borrowings br
JOIN Books b ON br.BookID = b.BookID
JOIN Members m ON br.MemberID = m.MemberID
WHERE br.Status = 'Borrowed';

-- Show borrowing history for a specific member
SELECT 
    m.FirstName + ' ' + m.LastName AS MemberName,
    b.Title,
    br.BorrowDate,
    br.DueDate,
    br.ReturnDate,
    br.Status
FROM Borrowings br
JOIN Books b ON br.BookID = b.BookID
JOIN Members m ON br.MemberID = m.MemberID
WHERE m.MemberID = 1;

-- 3. Aggregation queries
-- Count total books in each genre
SELECT 
    Genre,
    COUNT(*) AS TotalBooks
FROM Books
GROUP BY Genre;

-- Find members who have borrowed the most books
SELECT 
    m.FirstName + ' ' + m.LastName AS MemberName,
    COUNT(br.BorrowingID) AS TotalBorrowed
FROM Members m
LEFT JOIN Borrowings br ON m.MemberID = br.MemberID
GROUP BY m.MemberID, m.FirstName, m.LastName
ORDER BY TotalBorrowed DESC;

-- 4. Filtering and sorting queries
-- List books published before 1950
SELECT 
    Title,
    Author,
    PublishedYear
FROM Books
WHERE PublishedYear < 1950
ORDER BY PublishedYear;

-- Find overdue books
SELECT 
    b.Title,
    m.FirstName + ' ' + m.LastName AS MemberName,
    br.DueDate,
    DATEDIFF(day, br.DueDate, GETDATE()) AS DaysOverdue
FROM Borrowings br
JOIN Books b ON br.BookID = b.BookID
JOIN Members m ON br.MemberID = m.MemberID
WHERE br.Status = 'Borrowed' AND br.DueDate < GETDATE();

-- 5. Subqueries
-- Find books that have never been borrowed
SELECT 
    Title,
    Author
FROM Books
WHERE BookID NOT IN (
    SELECT DISTINCT BookID 
    FROM Borrowings 
    WHERE BookID IS NOT NULL
);

-- Find the most popular author (most borrowed books)
SELECT TOP 1
    b.Author,
    COUNT(*) AS TimesBorrowed
FROM Borrowings br
JOIN Books b ON br.BookID = b.BookID
GROUP BY b.Author
ORDER BY TimesBorrowed DESC;

-- 6. UPDATE queries
-- Update a book's availability when it's returned
-- This would typically be used in an application
/*
UPDATE Books
SET CopiesAvailable = CopiesAvailable + 1
WHERE BookID = 1;

UPDATE Borrowings
SET ReturnDate = GETDATE(), Status = 'Returned'
WHERE BorrowingID = 1;
*/

-- 7. INSERT query for new borrowing
-- This would be used when someone borrows a book
/*
INSERT INTO Borrowings (BookID, MemberID, DueDate)
VALUES (1, 1, DATEADD(day, 14, GETDATE()));
*/

GO