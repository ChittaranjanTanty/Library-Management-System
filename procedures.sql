-- Stored Procedures for Library Management System

USE LibraryManagement;
GO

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