-- Sample Data for Library Management System

USE LibraryManagement;
GO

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