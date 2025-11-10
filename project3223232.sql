
Use Rondb;

CREATE TABLE BookInfo(
    BID INT PRIMARY KEY IDENTITY(1,1),
    Title VARCHAR(100) NOT NULL,
    Writer VARCHAR(100),
    Copies INT NOT NULL
);
CREATE TABLE StudentInfo(
    SID INT PRIMARY KEY IDENTITY(1,1),
    SName VARCHAR(100) NOT NULL
);
CREATE TABLE BorrowRecords(
    BRID INT PRIMARY KEY IDENTITY(1,1),
    BID INT FOREIGN KEY REFERENCES BookInfo(BID),
    SID INT FOREIGN KEY REFERENCES StudentInfo(SID),
    DateBorrowed DATE DEFAULT GETDATE(),
    DateReturned DATE NULL
);
INSERT INTO BookInfo (Title, Writer, Copies) VALUES
('Machine Learning Basics', 'Andrew Ng', 4),
('Database Management Systems', 'Raghu Ramakrishnan', 3),
('Computer Networks', 'Behrouz A. Forouzan', 6),
('Operating System Concepts', 'Silberschatz', 5),
('Introduction to Algorithms', 'Thomas H. Cormen', 4),
('Python Programming for Beginners', 'Mark Lutz', 7),
('Artificial Intelligence: A Modern Approach', 'Stuart Russell', 3),
('Data Structures Using C', 'Reema Thareja', 8),
('The C Programming Language', 'Dennis Ritchie', 6),
('Software Engineering', 'Ian Sommerville', 4);
INSERT INTO StudentInfo (SName) VALUES
('Rohan Kumar'),
('Priya Singh'),
('Rahul Sharma'),
('Sneha Patel'),
('Aman Verma'),
('Mohit Gupta'),
('Neha Yadav'),
('Kunal Mehta'),
('Pooja Soni'),
('Aditya Raj');


-- Example: Student 2 borrows Book 1
INSERT INTO BorrowRecords (BID, SID)
VALUES (1, 1);

-- Reduce book stock
UPDATE BookInfo SET Copies = Copies - 1 WHERE BID = 1;

-- Return the book for record BRID = 1
UPDATE BorrowRecords 
SET DateReturned = GETDATE()
WHERE BRID = 1;

-- Increase book stock back
UPDATE BookInfo SET Copies = Copies + 1 WHERE BID = 1;

SELECT * FROM BookInfo;
SELECT * FROM StudentInfo;

