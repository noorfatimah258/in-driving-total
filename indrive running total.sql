-- 1️⃣ Create Database (optional)
CREATE DATABASE IF NOT EXISTS InDriveDB;
USE InDriveDB;

-- 2️⃣ Create Rides Table
DROP TABLE IF EXISTS Rides;

CREATE TABLE Rides (
    RideID INT AUTO_INCREMENT PRIMARY KEY,
    DriverName VARCHAR(50),
    RideDate DATE,
    FareEarned DECIMAL(10,2)
);

-- 3️⃣ Insert Sample Data
INSERT INTO Rides (DriverName, RideDate, FareEarned) VALUES
('Ali', '2026-03-01', 100.00),
('Ali', '2026-03-02', 150.00),
('Ali', '2026-03-03', 120.00),
('Sara', '2026-03-01', 200.00),
('Sara', '2026-03-02', 180.00),
('Sara', '2026-03-03', 220.00),
('Bilal', '2026-03-01', 130.00),
('Bilal', '2026-03-03', 170.00);

-- 4️⃣ Running Total Query
SELECT
    RideID,
    DriverName,
    RideDate,
    FareEarned,
    SUM(FareEarned) OVER (
        PARTITION BY DriverName
        ORDER BY RideDate, RideID
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RunningTotal
FROM
    Rides
ORDER BY
    DriverName,
    RideDate,
    RideID;