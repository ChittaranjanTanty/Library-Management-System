-- Library Management System Schema
-- Database Schema Definition

-- Create the database
CREATE DATABASE LibraryManagement;
GO

USE LibraryManagement;
GO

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