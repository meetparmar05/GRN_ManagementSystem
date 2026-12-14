-- ==============================
-- Create Database 
-- ==============================
CREATE DATABASE GRN_ManagementSystem
GO

USE GRN_ManagementSystem
GO


-- ==============================
-- 1. Users Table (e.g., Admin or Employee)
-- ==============================
CREATE TABLE Users (
    UserID        INT IDENTITY(1,1) PRIMARY KEY, 
    UserName      NVARCHAR(50) UNIQUE NOT NULL, 
    AuthPassword  NVARCHAR(200) NOT NULL, 
    AuthRole      NVARCHAR(50) NOT NULL,
    CreatedDate   DATETIME NOT NULL DEFAULT GETDATE()
);

-- ==============================
-- 2. Parties Table (supplier or vendor information)
-- ==============================
CREATE TABLE Parties (
    PartyID       INT IDENTITY(1,1) PRIMARY KEY, 
    PartyName     NVARCHAR(100) NOT NULL,
    PartyAddress  NVARCHAR(200)
);

-- ==============================
-- 3. GRN Master Table (GRN header details)
-- ==============================
CREATE TABLE GRNMaster (
    GRNID            INT IDENTITY(1,1) PRIMARY KEY,
    PartyID          INT NOT NULL FOREIGN KEY REFERENCES Parties(PartyID),
    GRNDate          DATE NOT NULL,
    ReferenceNumber  NVARCHAR(50),
    ReferenceDate    DATE,
    Address          NVARCHAR(200),
    Remarks          NVARCHAR(500),
    CreatedBy        INT NOT NULL FOREIGN KEY REFERENCES Users(UserID),
    CreatedDate      DATETIME NOT NULL DEFAULT GETDATE()
);

-- ==============================
-- 4. GRN Items Table (individual item entries for each GRN)
-- ==============================
CREATE TABLE GRNItems (
    GRNItemID  INT IDENTITY(1,1) PRIMARY KEY,
    GRNID      INT NOT NULL FOREIGN KEY REFERENCES GRNMaster(GRNID) ON DELETE CASCADE,
    ItemName   NVARCHAR(100) NOT NULL, 
    Quantity   DECIMAL(10,2) NOT NULL CHECK (Quantity > 0),
    Rate       DECIMAL(10,2) NOT NULL CHECK (Rate >= 0),
    Amount     AS (Quantity * Rate) PERSISTED
);


-- ==============================
-- Indexes (Improve search and query performance)
-- ==============================
CREATE INDEX IX_GRNMaster_GRNDate ON GRNMaster(GRNDate);
CREATE INDEX IX_GRNMaster_PartyID ON GRNMaster(PartyID);
CREATE INDEX IX_GRNItems_GRNID ON GRNItems(GRNID);



-- ==============================
-- Sample Data (Optional - for testing)
-- ==============================

-- Sample admin user
INSERT INTO Users (UserName, AuthPassword, AuthRole)
VALUES ('admin', 'admin', 'Admin');

-- Sample Employee user
INSERT INTO Users (UserName, AuthPassword, AuthRole)
VALUES ('Employee', 'Employee', 'Employee');

-- Sample parties
INSERT INTO Parties (PartyName, PartyAddress)
VALUES ('ABC Traders', 'Industrial Area, City'),
       ('XYZ Suppliers', 'Market Road, City Center');

-- Sample GRN Master
INSERT INTO GRNMaster (PartyID, GRNDate, ReferenceNumber, ReferenceDate, Address, Remarks, CreatedBy)
VALUES 
(1, '2025-04-01', 'REF1001', '2025-03-30', 'Warehouse A, City', 'First batch of goods', 1),
(2, '2025-04-05', 'REF1002', '2025-04-02', 'Warehouse B, City', 'Second batch - urgent', 2);

-- Sample GRN Items
INSERT INTO GRNItems (GRNID, ItemName, Quantity, Rate)
VALUES 
(1, 'Steel Rods', 100.00, 55.50),
(1, 'Iron Sheets', 50.00, 120.00),
(2, 'Cement Bags', 200.00, 340.00),
(2, 'Bricks', 1000.00, 5.25);