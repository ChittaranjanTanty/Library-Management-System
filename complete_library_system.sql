-- Complete Library Management System
-- This script contains the complete setup for the Library Management System

-- =============================================
-- STEP 1: Create the database
-- =============================================
CREATE DATABASE LibraryManagement;
GO

USE LibraryManagement;
GO

-- =============================================
-- STEP 2: Create tables
-- =============================================
-- Table for storing book information
CREATE TABLE Books (
    BookID INT PRIMARY KEY IDENTITY(1,1),
    Title VARCHAR(255) NOT NULL,
    Author VARCHAR(255) NOT NULL,
    ISBN VARCHAR(20) UNIQUE,
    Genre VARCHAR(100),
    PublishedYear INT,
    CopiesAvailable INT DEFAULT 0,
    TotalCopies INT DEFAULT 0
);

-- Table for storing member information
CREATE TABLE Members (
    MemberID INT PRIMARY KEY IDENTITY(1,1),
    FirstName VARCHAR(100) NOT NULL,
    LastName VARCHAR(100) NOT NULL,
    Email VARCHAR(255) UNIQUE,
    Phone VARCHAR(20),
    Address TEXT,
    MembershipDate DATE DEFAULT GETDATE()
);

-- Table for tracking book borrowings
CREATE TABLE Borrowings (
    BorrowingID INT PRIMARY KEY IDENTITY(1,1),
    BookID INT FOREIGN KEY REFERENCES Books(BookID),
    MemberID INT FOREIGN KEY REFERENCES Members(MemberID),
    BorrowDate DATE DEFAULT GETDATE(),
    DueDate DATE,
    ReturnDate DATE NULL,
    Status VARCHAR(20) DEFAULT 'Borrowed' -- Borrowed, Returned, Overdue
);
GO

-- =============================================
-- STEP 3: Insert sample data
-- =============================================
-- Insert sample books
INSERT INTO Books (Title, Author, ISBN, Genre, PublishedYear, CopiesAvailable, TotalCopies) VALUES
('To Kill a Mockingbird', 'Harper Lee', '978-0-06-112008-4', 'Fiction', 1960, 3, 3),
('1984', 'George Orwell', '978-0-452-28423-4', 'Dystopian Fiction', 1949, 2, 2),
('Pride and Prejudice', 'Jane Austen', '978-0-14-143951-8', 'Romance', 1813, 4, 4),
('The Great Gatsby', 'F. Scott Fitzgerald', '978-0-7432-7356-5', 'Fiction', 1925, 2, 2),
('Harry Potter and the Sorcerer''s Stone', 'J.K. Rowling', '978-0-439-70818-8', 'Fantasy', 1997, 5, 5),
('The Catcher in the Rye', 'J.D. Salinger', '978-0-316-76948-0', 'Fiction', 1951, 3, 3),
('Lord of the Rings', 'J.R.R. Tolkien', '978-0-544-00341-5', 'Fantasy', 1954, 2, 2),
('Animal Farm', 'George Orwell', '978-0-452-28424-1', 'Political Satire', 1945, 3, 3),
('The Hobbit', 'J.R.R. Tolkien', '978-0-547-92822-7', 'Fantasy', 1937, 4, 4),
('Brave New World', 'Aldous Huxley', '978-0-06-085052-4', 'Science Fiction', 1932, 2, 2);

-- Insert sample members
INSERT INTO Members (FirstName, LastName, Email, Phone, Address) VALUES
('John', 'Smith', 'john.smith@email.com', '555-1234', '123 Main St, Cityville'),
('Emily', 'Johnson', 'emily.johnson@email.com', '555-5678', '456 Oak Ave, Townsburg'),
('Michael', 'Brown', 'michael.brown@email.com', '555-9012', '789 Pine Rd, Villagetown'),
('Sarah', 'Davis', 'sarah.davis@email.com', '555-3456', '321 Elm St, Hamletburg'),
('David', 'Wilson', 'david.wilson@email.com', '555-7890', '654 Maple Dr, Boroughcity');

-- Insert sample borrowings
INSERT INTO Borrowings (BookID, MemberID, BorrowDate, DueDate, Status) VALUES
(1, 1, '2025-11-01', '2025-11-15', 'Borrowed'),
(3, 2, '2025-11-05', '2025-11-19', 'Borrowed'),
(5, 3, '2025-11-10', '2025-11-24', 'Borrowed'),
(2, 4, '2025-11-12', '2025-11-26', 'Borrowed'),
(7, 5, '2025-11-14', '2025-11-28', 'Borrowed');

-- Insert some returned books
INSERT INTO Borrowings (BookID, MemberID, BorrowDate, DueDate, ReturnDate, Status) VALUES
(4, 1, '2025-10-25', '2025-11-08', '2025-11-07', 'Returned'),
(6, 3, '2025-10-28', '2025-11-11', '2025-11-10', 'Returned'),
(9, 2, '2025-11-01', '2025-11-15', '2025-11-14', 'Returned');
GO

-- =============================================
-- STEP 4: Create stored procedures
-- =============================================
-- Procedure to borrow a book
CREATE PROCEDURE BorrowBook
    @BookID INT,
    @MemberID INT
AS
BEGIN
    -- Check if the book is available
    DECLARE @CopiesAvailable INT;
    SELECT @CopiesAvailable = CopiesAvailable FROM Books WHERE BookID = @BookID;
    
    IF @CopiesAvailable > 0
    BEGIN
        -- Insert borrowing record
        INSERT INTO Borrowings (BookID, MemberID, DueDate)
        VALUES (@BookID, @MemberID, DATEADD(day, 14, GETDATE()));
        
        -- Update book availability
        UPDATE Books
        SET CopiesAvailable = CopiesAvailable - 1
        WHERE BookID = @BookID;
        
        PRINT 'Book borrowed successfully!';
    END
    ELSE
    BEGIN
        PRINT 'Sorry, this book is not available!';
    END
END;
GO

-- Procedure to return a book
CREATE PROCEDURE ReturnBook
    @BorrowingID INT
AS
BEGIN
    -- Check if the borrowing record exists and is not already returned
    DECLARE @BookID INT;
    DECLARE @Status VARCHAR(20);
    
    SELECT @BookID = BookID, @Status = Status 
    FROM Borrowings 
    WHERE BorrowingID = @BorrowingID;
    
    IF @BookID IS NOT NULL AND @Status = 'Borrowed'
    BEGIN
        -- Update borrowing record
        UPDATE Borrowings
        SET ReturnDate = GETDATE(), Status = 'Returned'
        WHERE BorrowingID = @BorrowingID;
        
        -- Update book availability
        UPDATE Books
        SET CopiesAvailable = CopiesAvailable + 1
        WHERE BookID = @BookID;
        
        PRINT 'Book returned successfully!';
    END
    ELSE
    BEGIN
        PRINT 'Invalid borrowing record or book already returned!';
    END
END;
GO

-- Procedure to add a new member
CREATE PROCEDURE AddMember
    @FirstName VARCHAR(100),
    @LastName VARCHAR(100),
    @Email VARCHAR(255),
    @Phone VARCHAR(20) = NULL,
    @Address TEXT = NULL
AS
BEGIN
    INSERT INTO Members (FirstName, LastName, Email, Phone, Address)
    VALUES (@FirstName, @LastName, @Email, @Phone, @Address);
    
    PRINT 'Member added successfully!';
END;
GO

-- Procedure to get book availability
CREATE PROCEDURE GetBookAvailability
    @BookID INT
AS
BEGIN
    SELECT 
        b.Title,
        b.Author,
        b.CopiesAvailable,
        b.TotalCopies
    FROM Books b
    WHERE b.BookID = @BookID;
END;
GO

-- Procedure to find overdue books
CREATE PROCEDURE GetOverdueBooks
AS
BEGIN
    SELECT 
        b.Title,
        m.FirstName + ' ' + m.LastName AS MemberName,
        br.DueDate,
        DATEDIFF(day, br.DueDate, GETDATE()) AS DaysOverdue
    FROM Borrowings br
    JOIN Books b ON br.BookID = b.BookID
    JOIN Members m ON br.MemberID = m.MemberID
    WHERE br.Status = 'Borrowed' AND br.DueDate < GETDATE();
END;
GO

-- =============================================
-- STEP 5: Sample queries
-- =============================================
-- List all books
SELECT * FROM Books;

-- List all members
SELECT * FROM Members;

-- List all active borrowings
SELECT * FROM Borrowings WHERE Status = 'Borrowed';