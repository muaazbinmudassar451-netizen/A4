-- 1. Create Accounts table
CREATE TABLE Accounts (
    AccountID INTEGER PRIMARY KEY,
    CustomerName TEXT NOT NULL,
    Balance REAL NOT NULL
);

-- 2. Insert sample data
INSERT INTO Accounts (AccountID, CustomerName, Balance) VALUES
(1, 'Ali', 60000),
(2, 'Sara', 45000),
(3, 'Ahmed', 70000),
(4, 'Fatima', 30000),
(5, 'Bilal', 50000);

-- 3. Query: customers with balance greater than average
SELECT CustomerName, Balance
FROM Accounts
WHERE Balance > (
    SELECT AVG(Balance) FROM Accounts
);