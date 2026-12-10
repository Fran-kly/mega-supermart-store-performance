IF DB_ID('RDAMP_Group2') IS NULL
    CREATE DATABASE RDAMP_Group2;
GO
USE RDAMP_Group2;
GO
IF SCHEMA_ID('raw')   IS NULL EXEC('CREATE SCHEMA raw');
IF SCHEMA_ID('clean') IS NULL EXEC('CREATE SCHEMA clean');
IF SCHEMA_ID('qa')    IS NULL EXEC('CREATE SCHEMA qa');
GO

CREATE TABLE raw.Stores (
    StoreID        NVARCHAR(20),
    StoreName      NVARCHAR(100),
    City           NVARCHAR(100),
    Province       NVARCHAR(10),
    BusinessUnit   NVARCHAR(100),
    Division       NVARCHAR(100),
    FloorAreaSqFt  NVARCHAR(20),
    OpeningHour    NVARCHAR(10),
    ClosingHour    NVARCHAR(10)
);

CREATE TABLE raw.SalesTransactions2024 (
    TransactionID        NVARCHAR(30),
    StoreID              NVARCHAR(20),
    TransactionDateTime  NVARCHAR(30),
    TransactionType      NVARCHAR(20),
    OriginalTransactionID NVARCHAR(30)
);
CREATE TABLE raw.SalesTransactions2025 (
    TransactionID        NVARCHAR(30),
    StoreID              NVARCHAR(20),
    TransactionDateTime  NVARCHAR(30),
    TransactionType      NVARCHAR(20),
    OriginalTransactionID NVARCHAR(30)
);

CREATE TABLE raw.SalesLineItems2024 (
    SalesLineID          NVARCHAR(30),
    TransactionID        NVARCHAR(30),
    ProductID            NVARCHAR(20),
    Quantity             NVARCHAR(20),
    UnitPriceCAD         NVARCHAR(20),
    DiscountAmountCAD    NVARCHAR(20),
    UnitCostAtSaleCAD    NVARCHAR(20),
    OriginalSalesLineID  NVARCHAR(30)
);
CREATE TABLE raw.SalesLineItems2025 (
    SalesLineID          NVARCHAR(30),
    TransactionID        NVARCHAR(30),
    ProductID            NVARCHAR(20),
    Quantity             NVARCHAR(20),
    UnitPriceCAD         NVARCHAR(20),
    DiscountAmountCAD    NVARCHAR(20),
    UnitCostAtSaleCAD    NVARCHAR(20),
    OriginalSalesLineID  NVARCHAR(30)
);

CREATE TABLE raw.StoreFootfall2024 (
    StoreID          NVARCHAR(20),
    ObservationDate  NVARCHAR(30),
    HourOfDay        NVARCHAR(10),
    VisitorCount     NVARCHAR(20)
);
CREATE TABLE raw.StoreFootfall2025 (
    StoreID          NVARCHAR(20),
    ObservationDate  NVARCHAR(30),
    HourOfDay        NVARCHAR(10),
    VisitorCount     NVARCHAR(20)
);
GO

-- Stores.csv has one header row BULK INSERT raw.Stores FROM ‘C:\Users\HPEB840\Downloads\Data Analytics Mentorship Programme(RDAMP)\Task 3\Task3_Files\data\Group_2\Stores.csv' WITH (FORMAT = 'CSV', FIRSTROW = 2, CODEPAGE = '65001', TABLOCK, MAXERRORS = 1000, ERRORFILE = ‘C:\Users\HPEB840\Downloads\Data Analytics Mentorship Programme(RDAMP)\Task 3\Task3_Files\data\Group_2\rejects_Stores.txt');
BULK INSERT raw.Stores FROM 'C:\Users\HPEB840\Downloads\Data Analytics Mentorship Programme(RDAMP)\Task 3\Group_2\Stores.csv' WITH (DATAFILETYPE = 'char',FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a',FIRSTROW = 2,CODEPAGE = '65001',TABLOCK,MAXERRORS = 1000, ERRORFILE = 'C:\Users\HPEB840\Downloads\Data Analytics Mentorship Programme(RDAMP)\Task 3\Group_2\rejects_Stores.txt');
BULK INSERT raw.SalesTransactions2024 FROM 'C:\Users\HPEB840\Downloads\Data Analytics Mentorship Programme(RDAMP)\Task 3\Group_2\SalesTransactions2024.csv' WITH (DATAFILETYPE = 'char',FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a',FIRSTROW = 2,CODEPAGE = '65001',TABLOCK,MAXERRORS = 1000, ERRORFILE = 'C:\Users\HPEB840\Downloads\Data Analytics Mentorship Programme(RDAMP)\Task 3\Group_2\rejects_ST2024.txt');
BULK INSERT raw.SalesTransactions2025 FROM 'C:\Users\HPEB840\Downloads\Data Analytics Mentorship Programme(RDAMP)\Task 3\Group_2\SalesTransactions2025.csv' WITH (DATAFILETYPE = 'char',FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a',FIRSTROW = 2,CODEPAGE = '65001',TABLOCK,MAXERRORS = 1000, ERRORFILE = 'C:\Users\HPEB840\Downloads\Data Analytics Mentorship Programme(RDAMP)\Task 3\Group_2\rejects_ST2025.txt');
BULK INSERT raw.SalesLineItems2024 FROM 'C:\Users\HPEB840\Downloads\Data Analytics Mentorship Programme(RDAMP)\Task 3\Group_2\SalesLineItems2024.csv' WITH (DATAFILETYPE = 'char',FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a',FIRSTROW = 2,CODEPAGE = '65001',TABLOCK,MAXERRORS = 1000, ERRORFILE = 'C:\Users\HPEB840\Downloads\Data Analytics Mentorship Programme(RDAMP)\Task 3\Group_2\rejects_SL2024.txt');
BULK INSERT raw.SalesLineItems2025 FROM 'C:\Users\HPEB840\Downloads\Data Analytics Mentorship Programme(RDAMP)\Task 3\Group_2\SalesLineItems2025.csv' WITH (DATAFILETYPE = 'char',FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a',FIRSTROW = 2,CODEPAGE = '65001',TABLOCK,MAXERRORS = 1000, ERRORFILE = 'C:\Users\HPEB840\Downloads\Data Analytics Mentorship Programme(RDAMP)\Task 3\Group_2\rejects_SL2025.txt');
BULK INSERT raw.StoreFootfall2024 FROM 'C:\Users\HPEB840\Downloads\Data Analytics Mentorship Programme(RDAMP)\Task 3\Group_2\StoreFootfall2024.csv' WITH (DATAFILETYPE = 'char',FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a',FIRSTROW = 2,CODEPAGE = '65001',TABLOCK,MAXERRORS = 1000, ERRORFILE = 'C:\Users\HPEB840\Downloads\Data Analytics Mentorship Programme(RDAMP)\Task 3\Group_2\rejects_SF2024.txt');
BULK INSERT raw.StoreFootfall2025 FROM 'C:\Users\HPEB840\Downloads\Data Analytics Mentorship Programme(RDAMP)\Task 3\Group_2\StoreFootfall2025.csv' WITH (DATAFILETYPE = 'char',FIELDTERMINATOR = ',', ROWTERMINATOR = '0x0a',FIRSTROW = 2,CODEPAGE = '65001',TABLOCK,MAXERRORS = 1000, ERRORFILE = 'C:\Users\HPEB840\Downloads\Data Analytics Mentorship Programme(RDAMP)\Task 3\Group_2\rejects_SF2025.txt'); 

CREATE TABLE qa.ExpectedCounts (
    Dataset      NVARCHAR(50),
    SourceYear   INT,
    FileName     NVARCHAR(100),
    ExpectedRows INT
);
INSERT INTO qa.ExpectedCounts (Dataset, SourceYear, FileName, ExpectedRows) VALUES
('SalesTransactions', 2024, 'SalesTransactions2024.csv', 229196),
('SalesTransactions', 2025, 'SalesTransactions2025.csv', 247097),
('SalesLineItems',    2024, 'SalesLineItems2024.csv',    555180),
('SalesLineItems',    2025, 'SalesLineItems2025.csv',    599065),
('StoreFootfall',     2024, 'StoreFootfall2024.csv',     13176),
('StoreFootfall',     2025, 'StoreFootfall2025.csv',     13145);
GO

SELECT 'Stores' AS TableName,
       (SELECT COUNT(*) FROM raw.Stores) AS ActualRows,
       NULL AS ExpectedRows, NULL AS Delta
UNION ALL
SELECT 'SalesTransactions2024', COUNT(*), 229196, COUNT(*) - 229196 FROM raw.SalesTransactions2024
UNION ALL
SELECT 'SalesTransactions2025', COUNT(*), 247097, COUNT(*) - 247097 FROM raw.SalesTransactions2025
UNION ALL
SELECT 'SalesLineItems2024',    COUNT(*), 555180, COUNT(*) - 555180 FROM raw.SalesLineItems2024
UNION ALL
SELECT 'SalesLineItems2025',    COUNT(*), 599065, COUNT(*) - 599065 FROM raw.SalesLineItems2025
UNION ALL
SELECT 'StoreFootfall2024',     COUNT(*), 13176,  COUNT(*) - 13176  FROM raw.StoreFootfall2024
UNION ALL
SELECT 'StoreFootfall2025',     COUNT(*), 13145,  COUNT(*) - 13145  FROM raw.StoreFootfall2025;

CREATE TABLE clean.Stores (
    StoreID        NVARCHAR(20)  NOT NULL,
    StoreName      NVARCHAR(100) NOT NULL,
    City           NVARCHAR(100) NULL,
    Province       NVARCHAR(10)  NULL,
    BusinessUnit   NVARCHAR(100) NULL,
    Division       NVARCHAR(100) NULL,
    FloorAreaSqFt  INT           NULL,
    OpeningHour    INT           NULL,
    ClosingHour    INT           NULL,
    CONSTRAINT PK_clean_Stores PRIMARY KEY (StoreID)
);

CREATE TABLE clean.SalesTransactions (
    TransactionID         NVARCHAR(30) NOT NULL,
    StoreID               NVARCHAR(20) NOT NULL,
    TransactionDateTime   DATETIME2(0) NULL,
    TransactionType       NVARCHAR(20) NULL,
    OriginalTransactionID NVARCHAR(30) NULL,
    SourceYear            INT          NOT NULL,
    SourceFile            NVARCHAR(100) NOT NULL
);

CREATE TABLE clean.SalesLineItems (
    SalesLineID         NVARCHAR(30) NOT NULL,
    TransactionID       NVARCHAR(30) NOT NULL,
    ProductID           NVARCHAR(20) NULL,
    Quantity            INT          NULL,
    UnitPriceCAD        DECIMAL(18,2) NULL,
    DiscountAmountCAD   DECIMAL(18,2) NULL,
    UnitCostAtSaleCAD   DECIMAL(18,2) NULL,
    OriginalSalesLineID NVARCHAR(30) NULL,
    LineNetSalesCAD     DECIMAL(19,2) NULL,
    SourceYear          INT          NOT NULL,
    SourceFile          NVARCHAR(100) NOT NULL
);

CREATE TABLE clean.StoreFootfall (
    StoreID         NVARCHAR(20) NOT NULL,
    ObservationDate DATE         NULL,
    HourOfDay       INT          NULL,
    VisitorCount    INT          NULL,   -- NULL stays NULL; missing is not zero
    SourceYear      INT          NOT NULL,
    SourceFile      NVARCHAR(100) NOT NULL
);
GO

INSERT INTO clean.Stores
SELECT
    NULLIF(REPLACE(StoreID, CHAR(13), ''), ''),
    NULLIF(REPLACE(StoreName, CHAR(13), ''), ''),
    NULLIF(REPLACE(City, CHAR(13), ''), ''),
    NULLIF(REPLACE(Province, CHAR(13), ''), ''),
    NULLIF(REPLACE(BusinessUnit, CHAR(13), ''), ''),
    NULLIF(REPLACE(Division, CHAR(13), ''), ''),
    TRY_CONVERT(INT, NULLIF(REPLACE(FloorAreaSqFt, CHAR(13), ''), '')),
    TRY_CONVERT(INT, NULLIF(REPLACE(OpeningHour, CHAR(13), ''), '')),
    TRY_CONVERT(INT, NULLIF(REPLACE(ClosingHour, CHAR(13), ''), ''))
FROM raw.Stores;

INSERT INTO clean.SalesTransactions
SELECT
    NULLIF(REPLACE(TransactionID, CHAR(13), ''), ''),
    NULLIF(REPLACE(StoreID, CHAR(13), ''), ''),
    TRY_CONVERT(DATETIME2(0), NULLIF(REPLACE(TransactionDateTime, CHAR(13), ''), ''), 120),
    NULLIF(REPLACE(TransactionType, CHAR(13), ''), ''),
    NULLIF(REPLACE(OriginalTransactionID, CHAR(13), ''), ''),
    SourceYear, SourceFile
FROM (
    SELECT *, 2024 AS SourceYear, 'SalesTransactions2024.csv' AS SourceFile FROM raw.SalesTransactions2024
    UNION ALL
    SELECT *, 2025 AS SourceYear, 'SalesTransactions2025.csv' AS SourceFile FROM raw.SalesTransactions2025
) t;

INSERT INTO clean.SalesLineItems
SELECT
    NULLIF(REPLACE(SalesLineID, CHAR(13), ''), ''),
    NULLIF(REPLACE(TransactionID, CHAR(13), ''), ''),
    NULLIF(REPLACE(ProductID, CHAR(13), ''), ''),
    TRY_CONVERT(INT, NULLIF(REPLACE(Quantity, CHAR(13), ''), '')),
    TRY_CONVERT(DECIMAL(18,2), NULLIF(REPLACE(UnitPriceCAD, CHAR(13), ''), '')),
    TRY_CONVERT(DECIMAL(18,2), NULLIF(REPLACE(DiscountAmountCAD, CHAR(13), ''), '')),
    TRY_CONVERT(DECIMAL(18,2), NULLIF(REPLACE(UnitCostAtSaleCAD, CHAR(13), ''), '')),
    NULLIF(REPLACE(OriginalSalesLineID, CHAR(13), ''), ''),
    CAST(TRY_CONVERT(INT, NULLIF(REPLACE(Quantity, CHAR(13), ''), '')) AS DECIMAL(19,4))
        * TRY_CONVERT(DECIMAL(18,2), NULLIF(REPLACE(UnitPriceCAD, CHAR(13), ''), ''))
      - TRY_CONVERT(DECIMAL(18,2), NULLIF(REPLACE(DiscountAmountCAD, CHAR(13), ''), '')),
    SourceYear, SourceFile
FROM (
    SELECT *, 2024 AS SourceYear, 'SalesLineItems2024.csv' AS SourceFile FROM raw.SalesLineItems2024
    UNION ALL
    SELECT *, 2025 AS SourceYear, 'SalesLineItems2025.csv' AS SourceFile FROM raw.SalesLineItems2025
) t;

INSERT INTO clean.StoreFootfall
SELECT
    NULLIF(REPLACE(StoreID, CHAR(13), ''), ''),
    TRY_CONVERT(DATE, NULLIF(REPLACE(ObservationDate, CHAR(13), ''), ''), 23),
    TRY_CONVERT(INT, NULLIF(REPLACE(HourOfDay, CHAR(13), ''), '')),
    TRY_CONVERT(INT, NULLIF(REPLACE(VisitorCount, CHAR(13), ''), '')),
    SourceYear, SourceFile
FROM (
    SELECT *, 2024 AS SourceYear, 'StoreFootfall2024.csv' AS SourceFile FROM raw.StoreFootfall2024
    UNION ALL
    SELECT *, 2025 AS SourceYear, 'StoreFootfall2025.csv' AS SourceFile FROM raw.StoreFootfall2025
) t;
GO

-- 1. Which database am I in?
SELECT DB_NAME() AS CurrentDB;

-- 2. Does the clean schema exist?
SELECT name FROM sys.schemas WHERE name = 'clean';

-- 3. Do the clean tables exist?
SELECT s.name AS SchemaName, t.name AS TableName
FROM sys.tables t
JOIN sys.schemas s ON s.schema_id = t.schema_id
WHERE s.name = 'clean';

USE RDAMP_Group2;
GO

IF SCHEMA_ID('clean') IS NULL EXEC('CREATE SCHEMA clean');
GO

IF OBJECT_ID('clean.Stores','U') IS NULL
CREATE TABLE clean.Stores (
    StoreID        NVARCHAR(20)  NOT NULL CONSTRAINT PK_clean_Stores PRIMARY KEY,
    StoreName      NVARCHAR(100) NOT NULL,
    City           NVARCHAR(100) NULL,
    Province       NVARCHAR(10)  NULL,
    BusinessUnit   NVARCHAR(100) NULL,
    Division       NVARCHAR(100) NULL,
    FloorAreaSqFt  INT           NULL,
    OpeningHour    INT           NULL,
    ClosingHour    INT           NULL
);
GO

IF OBJECT_ID('clean.SalesTransactions','U') IS NULL
CREATE TABLE clean.SalesTransactions (
    TransactionID         NVARCHAR(30) NOT NULL,
    StoreID               NVARCHAR(20) NOT NULL,
    TransactionDateTime   DATETIME2(0) NULL,
    TransactionType       NVARCHAR(20) NULL,
    OriginalTransactionID NVARCHAR(30) NULL,
    SourceYear            INT          NOT NULL,
    SourceFile            NVARCHAR(100) NOT NULL
);
GO

IF OBJECT_ID('clean.SalesLineItems','U') IS NULL
CREATE TABLE clean.SalesLineItems (
    SalesLineID         NVARCHAR(30)  NOT NULL,
    TransactionID       NVARCHAR(30)  NOT NULL,
    ProductID           NVARCHAR(20)  NULL,
    Quantity            INT           NULL,
    UnitPriceCAD        DECIMAL(18,2) NULL,
    DiscountAmountCAD   DECIMAL(18,2) NULL,
    UnitCostAtSaleCAD   DECIMAL(18,2) NULL,
    OriginalSalesLineID NVARCHAR(30)  NULL,
    LineNetSalesCAD     DECIMAL(19,2) NULL,
    SourceYear          INT           NOT NULL,
    SourceFile          NVARCHAR(100) NOT NULL
);
GO

IF OBJECT_ID('clean.StoreFootfall','U') IS NULL
CREATE TABLE clean.StoreFootfall (
    StoreID         NVARCHAR(20) NOT NULL,
    ObservationDate DATE         NULL,
    HourOfDay       INT          NULL,
    VisitorCount    INT          NULL,
    SourceYear      INT          NOT NULL,
    SourceFile      NVARCHAR(100) NOT NULL
);
GO

SELECT 'Stores'            AS TableName, COUNT(*) AS RowCount FROM clean.Stores
UNION ALL SELECT 'SalesTransactions', COUNT(*) FROM clean.SalesTransactions
UNION ALL SELECT 'SalesLineItems',    COUNT(*) FROM clean.SalesLineItems
UNION ALL SELECT 'StoreFootfall',     COUNT(*) FROM clean.StoreFootfall;

USE RDAMP_Group2;
GO

SELECT 'Stores'            AS TableName, COUNT(*) AS TotalRows FROM clean.Stores
UNION ALL SELECT 'SalesTransactions', COUNT(*) FROM clean.SalesTransactions
UNION ALL SELECT 'SalesLineItems',    COUNT(*) FROM clean.SalesLineItems
UNION ALL SELECT 'StoreFootfall',     COUNT(*) FROM clean.StoreFootfall;
GO

USE RDAMP_Group2;
GO

SELECT 'raw.Stores'               AS TableName, COUNT(*) AS TotalRows FROM raw.Stores
UNION ALL SELECT 'raw.SalesTransactions2024', COUNT(*) FROM raw.SalesTransactions2024
UNION ALL SELECT 'raw.SalesTransactions2025', COUNT(*) FROM raw.SalesTransactions2025
UNION ALL SELECT 'raw.SalesLineItems2024',    COUNT(*) FROM raw.SalesLineItems2024
UNION ALL SELECT 'raw.SalesLineItems2025',    COUNT(*) FROM raw.SalesLineItems2025
UNION ALL SELECT 'raw.StoreFootfall2024',     COUNT(*) FROM raw.StoreFootfall2024
UNION ALL SELECT 'raw.StoreFootfall2025',     COUNT(*) FROM raw.StoreFootfall2025;
GO

USE RDAMP_Group2;
GO

-- Empty the clean tables so reruns are safe
TRUNCATE TABLE clean.Stores;
TRUNCATE TABLE clean.SalesTransactions;
TRUNCATE TABLE clean.SalesLineItems;
TRUNCATE TABLE clean.StoreFootfall;
GO

-- 1) Stores
INSERT INTO clean.Stores (StoreID, StoreName, City, Province, BusinessUnit,
                          Division, FloorAreaSqFt, OpeningHour, ClosingHour)
SELECT
    NULLIF(REPLACE(StoreID,       CHAR(13), ''), ''),
    NULLIF(REPLACE(StoreName,     CHAR(13), ''), ''),
    NULLIF(REPLACE(City,          CHAR(13), ''), ''),
    NULLIF(REPLACE(Province,      CHAR(13), ''), ''),
    NULLIF(REPLACE(BusinessUnit,  CHAR(13), ''), ''),
    NULLIF(REPLACE(Division,      CHAR(13), ''), ''),
    TRY_CONVERT(INT, NULLIF(REPLACE(FloorAreaSqFt, CHAR(13), ''), '')),
    TRY_CONVERT(INT, NULLIF(REPLACE(OpeningHour,   CHAR(13), ''), '')),
    TRY_CONVERT(INT, NULLIF(REPLACE(ClosingHour,   CHAR(13), ''), ''))
FROM raw.Stores;
GO

-- 2) SalesTransactions (append both years)
INSERT INTO clean.SalesTransactions
    (TransactionID, StoreID, TransactionDateTime, TransactionType,
     OriginalTransactionID, SourceYear, SourceFile)
SELECT
    NULLIF(REPLACE(TransactionID,         CHAR(13), ''), ''),
    NULLIF(REPLACE(StoreID,               CHAR(13), ''), ''),
    TRY_CONVERT(DATETIME2(0),
        NULLIF(REPLACE(TransactionDateTime, CHAR(13), ''), ''), 120),
    NULLIF(REPLACE(TransactionType,       CHAR(13), ''), ''),
    NULLIF(REPLACE(OriginalTransactionID, CHAR(13), ''), ''),
    SourceYear, SourceFile
FROM (
    SELECT *, 2024 AS SourceYear, 'SalesTransactions2024.csv' AS SourceFile FROM raw.SalesTransactions2024
    UNION ALL
    SELECT *, 2025 AS SourceYear, 'SalesTransactions2025.csv' AS SourceFile FROM raw.SalesTransactions2025
) t;
GO

-- 3) SalesLineItems (append both years; LineNetSalesCAD = Qty*Price - Discount)
INSERT INTO clean.SalesLineItems
    (SalesLineID, TransactionID, ProductID, Quantity, UnitPriceCAD,
     DiscountAmountCAD, UnitCostAtSaleCAD, OriginalSalesLineID,
     LineNetSalesCAD, SourceYear, SourceFile)
SELECT
    NULLIF(REPLACE(SalesLineID,         CHAR(13), ''), ''),
    NULLIF(REPLACE(TransactionID,       CHAR(13), ''), ''),
    NULLIF(REPLACE(ProductID,           CHAR(13), ''), ''),
    TRY_CONVERT(INT,           NULLIF(REPLACE(Quantity,          CHAR(13), ''), '')),
    TRY_CONVERT(DECIMAL(18,2), NULLIF(REPLACE(UnitPriceCAD,      CHAR(13), ''), '')),
    TRY_CONVERT(DECIMAL(18,2), NULLIF(REPLACE(DiscountAmountCAD, CHAR(13), ''), '')),
    TRY_CONVERT(DECIMAL(18,2), NULLIF(REPLACE(UnitCostAtSaleCAD, CHAR(13), ''), '')),
    NULLIF(REPLACE(OriginalSalesLineID, CHAR(13), ''), ''),
    CAST(TRY_CONVERT(INT, NULLIF(REPLACE(Quantity, CHAR(13), ''), '')) AS DECIMAL(19,4))
      * TRY_CONVERT(DECIMAL(18,2), NULLIF(REPLACE(UnitPriceCAD,     CHAR(13), ''), ''))
    - TRY_CONVERT(DECIMAL(18,2), NULLIF(REPLACE(DiscountAmountCAD, CHAR(13), ''), '')),
    SourceYear, SourceFile
FROM (
    SELECT *, 2024 AS SourceYear, 'SalesLineItems2024.csv' AS SourceFile FROM raw.SalesLineItems2024
    UNION ALL
    SELECT *, 2025 AS SourceYear, 'SalesLineItems2025.csv' AS SourceFile FROM raw.SalesLineItems2025
) t;
GO

-- 4) StoreFootfall (append both years; VisitorCount NULL stays NULL)
INSERT INTO clean.StoreFootfall
    (StoreID, ObservationDate, HourOfDay, VisitorCount, SourceYear, SourceFile)
SELECT
    NULLIF(REPLACE(StoreID,         CHAR(13), ''), ''),
    TRY_CONVERT(DATE, NULLIF(REPLACE(ObservationDate, CHAR(13), ''), ''), 23),
    TRY_CONVERT(INT,  NULLIF(REPLACE(HourOfDay,       CHAR(13), ''), '')),
    TRY_CONVERT(INT,  NULLIF(REPLACE(VisitorCount,    CHAR(13), ''), '')),
    SourceYear, SourceFile
FROM (
    SELECT *, 2024 AS SourceYear, 'StoreFootfall2024.csv' AS SourceFile FROM raw.StoreFootfall2024
    UNION ALL
    SELECT *, 2025 AS SourceYear, 'StoreFootfall2025.csv' AS SourceFile FROM raw.StoreFootfall2025
) t;
GO

SELECT 'Stores'            AS TableName, COUNT(*) AS TotalRows FROM clean.Stores
UNION ALL SELECT 'SalesTransactions', COUNT(*) FROM clean.SalesTransactions
UNION ALL SELECT 'SalesLineItems',    COUNT(*) FROM clean.SalesLineItems
UNION ALL SELECT 'StoreFootfall',     COUNT(*) FROM clean.StoreFootfall;
GO

USE RDAMP_Group2;
GO

-- Keys still unique after append
SELECT 'TxID dupes'      AS Check1, COUNT(*) AS Failures FROM (
  SELECT TransactionID FROM clean.SalesTransactions
  GROUP BY TransactionID HAVING COUNT(*) > 1) x
UNION ALL
SELECT 'LineID dupes', COUNT(*) FROM (
  SELECT SalesLineID FROM clean.SalesLineItems
  GROUP BY SalesLineID HAVING COUNT(*) > 1) x;
GO

-- Date range and invalid dates
SELECT SourceYear,
       MIN(TransactionDateTime) AS MinDt, MAX(TransactionDateTime) AS MaxDt,
       SUM(CASE WHEN TransactionDateTime IS NULL THEN 1 ELSE 0 END) AS InvalidTxDates
FROM clean.SalesTransactions GROUP BY SourceYear;

SELECT SourceYear,
       MIN(ObservationDate) AS MinDt, MAX(ObservationDate) AS MaxDt,
       SUM(CASE WHEN ObservationDate IS NULL THEN 1 ELSE 0 END) AS InvalidFootfallDates
FROM clean.StoreFootfall GROUP BY SourceYear;
GO

-- Footfall hour range + duplicates (this explains the 13,145 vs 13,140)
SELECT SourceYear,
       MIN(HourOfDay) AS MinH, MAX(HourOfDay) AS MaxH,
       SUM(CASE WHEN HourOfDay NOT BETWEEN 8 AND 19 THEN 1 ELSE 0 END) AS OutOfRange
FROM clean.StoreFootfall GROUP BY SourceYear;

SELECT StoreID, ObservationDate, HourOfDay, COUNT(*) AS Dupes
FROM clean.StoreFootfall
GROUP BY StoreID, ObservationDate, HourOfDay
HAVING COUNT(*) > 1;
GO

-- Missing visitors (must stay NULL, never 0)
SELECT SourceYear,
       COUNT(*) AS Rows,
       SUM(CASE WHEN VisitorCount IS NULL THEN 1 ELSE 0 END) AS MissingVisitors,
       CAST(100.0 * SUM(CASE WHEN VisitorCount IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS MissingPct
FROM clean.StoreFootfall GROUP BY SourceYear;
GO

-- Unmatched references
SELECT COUNT(*) AS LinesWithoutTx
FROM clean.SalesLineItems li
LEFT JOIN clean.SalesTransactions t ON t.TransactionID = li.TransactionID
WHERE t.TransactionID IS NULL;

SELECT TransactionType, COUNT(*) AS Rows,
       SUM(CASE WHEN OriginalTransactionID IS NULL THEN 1 ELSE 0 END) AS MissingOriginal
FROM clean.SalesTransactions GROUP BY TransactionType;
GO

-- Store allocation
SELECT StoreID, SourceYear, COUNT(*) AS TxRows
FROM clean.SalesTransactions
GROUP BY StoreID, SourceYear ORDER BY StoreID, SourceYear;

SELECT StoreID, SourceYear, COUNT(*) AS FootfallRows
FROM clean.StoreFootfall
GROUP BY StoreID, SourceYear ORDER BY StoreID, SourceYear;
GO

-- Type conversion failures
SELECT COUNT(*) AS BadQuantity   FROM clean.SalesLineItems WHERE Quantity          IS NULL;
SELECT COUNT(*) AS BadUnitPrice  FROM clean.SalesLineItems WHERE UnitPriceCAD      IS NULL;
SELECT COUNT(*) AS BadDiscount   FROM clean.SalesLineItems WHERE DiscountAmountCAD IS NULL;
GO

-- See the duplicate transactions
WITH DupTx AS (
    SELECT *, ROW_NUMBER() OVER(PARTITION BY TransactionID ORDER BY SourceYear) as rn
    FROM clean.SalesTransactions
    WHERE TransactionID IN (SELECT TransactionID FROM clean.SalesTransactions GROUP BY TransactionID HAVING COUNT(*) > 1)
)
SELECT * FROM DupTx ORDER BY TransactionID, rn;

-- See the duplicate lines
WITH DupLi AS (
    SELECT *, ROW_NUMBER() OVER(PARTITION BY SalesLineID ORDER BY SourceYear) as rn
    FROM clean.SalesLineItems
    WHERE SalesLineID IN (SELECT SalesLineID FROM clean.SalesLineItems GROUP BY SalesLineID HAVING COUNT(*) > 1)
)
SELECT * FROM DupLi ORDER BY SalesLineID, rn;

WITH DupTx AS (
    SELECT *, ROW_NUMBER() OVER(PARTITION BY TransactionID ORDER BY SourceYear) as rn
    FROM clean.SalesTransactions
)
DELETE FROM DupTx WHERE rn > 1;

WITH DupLi AS (
    SELECT *, ROW_NUMBER() OVER(PARTITION BY SalesLineID ORDER BY SourceYear) as rn
    FROM clean.SalesLineItems
)
DELETE FROM DupLi WHERE rn > 1;

SELECT * FROM clean.SalesTransactions WHERE TransactionDateTime IS NULL;

WITH Dupes AS (
    SELECT StoreID, ObservationDate, HourOfDay
    FROM clean.StoreFootfall
    GROUP BY StoreID, ObservationDate, HourOfDay
    HAVING COUNT(*) > 1
)
SELECT f.* FROM clean.StoreFootfall f
JOIN Dupes d ON f.StoreID = d.StoreID AND f.ObservationDate = d.ObservationDate AND f.HourOfDay = d.HourOfDay
ORDER BY f.ObservationDate, f.HourOfDay;

USE RDAMP_Group2;
GO

-- 1. Re-apply deduplication just in case
WITH DupTx AS (SELECT *, ROW_NUMBER() OVER(PARTITION BY TransactionID ORDER BY SourceYear) as rn FROM clean.SalesTransactions)
DELETE FROM DupTx WHERE rn > 1;
WITH DupLi AS (SELECT *, ROW_NUMBER() OVER(PARTITION BY SalesLineID ORDER BY SourceYear) as rn FROM clean.SalesLineItems)
DELETE FROM DupLi WHERE rn > 1;
GO

-- 2. Store-date-hour sales
IF OBJECT_ID('clean.StoreDateHourSales','U') IS NOT NULL DROP TABLE clean.StoreDateHourSales;
CREATE TABLE clean.StoreDateHourSales (
    StoreID NVARCHAR(20) NOT NULL, SalesDate DATE NOT NULL, HourOfDay INT NOT NULL,
    NetSalesCAD DECIMAL(19,2) NOT NULL, Purchases INT NOT NULL, SourceYear INT NOT NULL,
    PRIMARY KEY (StoreID, SalesDate, HourOfDay)
);
INSERT INTO clean.StoreDateHourSales
SELECT t.StoreID, CAST(t.TransactionDateTime AS DATE), DATEPART(HOUR, t.TransactionDateTime),
       SUM(li.LineNetSalesCAD),
       COUNT(DISTINCT CASE WHEN t.TransactionType = 'Sale' THEN t.TransactionID END),
       t.SourceYear
FROM clean.SalesTransactions t
JOIN clean.SalesLineItems li ON li.TransactionID = t.TransactionID
WHERE t.TransactionDateTime IS NOT NULL -- Drops the 2 bad dates
GROUP BY t.StoreID, CAST(t.TransactionDateTime AS DATE), DATEPART(HOUR, t.TransactionDateTime), t.SourceYear;
GO

-- 3. Store-date-hour footfall (using MAX to prevent double-counting duplicates)
IF OBJECT_ID('clean.StoreDateHourFootfall','U') IS NOT NULL DROP TABLE clean.StoreDateHourFootfall;
CREATE TABLE clean.StoreDateHourFootfall (
    StoreID NVARCHAR(20) NOT NULL, ObservationDate DATE NOT NULL, HourOfDay INT NOT NULL,
    Visitors INT NULL, SourceYear INT NOT NULL,
    PRIMARY KEY (StoreID, ObservationDate, HourOfDay)
);
INSERT INTO clean.StoreDateHourFootfall
SELECT StoreID, ObservationDate, HourOfDay,
       MAX(VisitorCount), -- Safely handles the 5 duplicate hours
       MAX(SourceYear)
FROM clean.StoreFootfall
WHERE ObservationDate IS NOT NULL AND HourOfDay BETWEEN 8 AND 19
GROUP BY StoreID, ObservationDate, HourOfDay;
GO

-- 4. Store-date daily summaries
IF OBJECT_ID('clean.StoreDateSales','U') IS NOT NULL DROP TABLE clean.StoreDateSales;
SELECT StoreID, SalesDate, SourceYear, SUM(NetSalesCAD) AS NetSalesCAD, SUM(Purchases) AS Purchases
INTO clean.StoreDateSales FROM clean.StoreDateHourSales GROUP BY StoreID, SalesDate, SourceYear;

IF OBJECT_ID('clean.StoreDateFootfall','U') IS NOT NULL DROP TABLE clean.StoreDateFootfall;
SELECT StoreID, ObservationDate, SourceYear, SUM(Visitors) AS Visitors, COUNT(*) AS ObservedHours,
       SUM(CASE WHEN Visitors IS NULL THEN 1 ELSE 0 END) AS MissingHours
INTO clean.StoreDateFootfall FROM clean.StoreDateHourFootfall GROUP BY StoreID, ObservationDate, SourceYear;
GO

USE RDAMP_Group2;
GO

-- Keys still unique after append
SELECT 'TxID dupes'      AS Check1, COUNT(*) AS Failures FROM (
  SELECT TransactionID FROM clean.SalesTransactions
  GROUP BY TransactionID HAVING COUNT(*) > 1) x
UNION ALL
SELECT 'LineID dupes', COUNT(*) FROM (
  SELECT SalesLineID FROM clean.SalesLineItems
  GROUP BY SalesLineID HAVING COUNT(*) > 1) x;
GO

-- Date range and invalid dates
SELECT SourceYear,
       MIN(TransactionDateTime) AS MinDt, MAX(TransactionDateTime) AS MaxDt,
       SUM(CASE WHEN TransactionDateTime IS NULL THEN 1 ELSE 0 END) AS InvalidTxDates
FROM clean.SalesTransactions GROUP BY SourceYear;

SELECT SourceYear,
       MIN(ObservationDate) AS MinDt, MAX(ObservationDate) AS MaxDt,
       SUM(CASE WHEN ObservationDate IS NULL THEN 1 ELSE 0 END) AS InvalidFootfallDates
FROM clean.StoreFootfall GROUP BY SourceYear;
GO

-- Footfall hour range + duplicates (this explains the 13,145 vs 13,140)
SELECT SourceYear,
       MIN(HourOfDay) AS MinH, MAX(HourOfDay) AS MaxH,
       SUM(CASE WHEN HourOfDay NOT BETWEEN 8 AND 19 THEN 1 ELSE 0 END) AS OutOfRange
FROM clean.StoreFootfall GROUP BY SourceYear;

SELECT StoreID, ObservationDate, HourOfDay, COUNT(*) AS Dupes
FROM clean.StoreFootfall
GROUP BY StoreID, ObservationDate, HourOfDay
HAVING COUNT(*) > 1;
GO

-- Missing visitors (must stay NULL, never 0)
SELECT SourceYear,
       COUNT(*) AS Rows,
       SUM(CASE WHEN VisitorCount IS NULL THEN 1 ELSE 0 END) AS MissingVisitors,
       CAST(100.0 * SUM(CASE WHEN VisitorCount IS NULL THEN 1 ELSE 0 END) / COUNT(*) AS DECIMAL(5,2)) AS MissingPct
FROM clean.StoreFootfall GROUP BY SourceYear;
GO

-- Unmatched references
SELECT COUNT(*) AS LinesWithoutTx
FROM clean.SalesLineItems li
LEFT JOIN clean.SalesTransactions t ON t.TransactionID = li.TransactionID
WHERE t.TransactionID IS NULL;

SELECT TransactionType, COUNT(*) AS Rows,
       SUM(CASE WHEN OriginalTransactionID IS NULL THEN 1 ELSE 0 END) AS MissingOriginal
FROM clean.SalesTransactions GROUP BY TransactionType;
GO

-- Store allocation
SELECT StoreID, SourceYear, COUNT(*) AS TxRows
FROM clean.SalesTransactions
GROUP BY StoreID, SourceYear ORDER BY StoreID, SourceYear;

SELECT StoreID, SourceYear, COUNT(*) AS FootfallRows
FROM clean.StoreFootfall
GROUP BY StoreID, SourceYear ORDER BY StoreID, SourceYear;
GO

-- Type conversion failures
SELECT COUNT(*) AS BadQuantity   FROM clean.SalesLineItems WHERE Quantity          IS NULL;
SELECT COUNT(*) AS BadUnitPrice  FROM clean.SalesLineItems WHERE UnitPriceCAD      IS NULL;
SELECT COUNT(*) AS BadDiscount   FROM clean.SalesLineItems WHERE DiscountAmountCAD IS NULL;
GO


USE RDAMP_Group2;
GO

-- Store-date-hour sales and purchases
IF OBJECT_ID('clean.StoreDateHourSales','U') IS NOT NULL DROP TABLE clean.StoreDateHourSales;
CREATE TABLE clean.StoreDateHourSales (
    StoreID        NVARCHAR(20)  NOT NULL,
    SalesDate      DATE          NOT NULL,
    HourOfDay      INT           NOT NULL,
    NetSalesCAD    DECIMAL(19,2) NOT NULL,
    Purchases      INT           NOT NULL,
    SourceYear     INT           NOT NULL,
    PRIMARY KEY (StoreID, SalesDate, HourOfDay)
);

INSERT INTO clean.StoreDateHourSales (StoreID, SalesDate, HourOfDay, NetSalesCAD, Purchases, SourceYear)
SELECT
    t.StoreID,
    CAST(t.TransactionDateTime AS DATE)   AS SalesDate,
    DATEPART(HOUR, t.TransactionDateTime) AS HourOfDay,
    SUM(li.LineNetSalesCAD)               AS NetSalesCAD,
    COUNT(DISTINCT CASE WHEN t.TransactionType = 'Sale' THEN t.TransactionID END) AS Purchases,
    t.SourceYear
FROM clean.SalesTransactions t
JOIN clean.SalesLineItems    li ON li.TransactionID = t.TransactionID
WHERE t.TransactionDateTime IS NOT NULL
GROUP BY t.StoreID, CAST(t.TransactionDateTime AS DATE),
         DATEPART(HOUR, t.TransactionDateTime), t.SourceYear;
GO

-- Store-date-hour footfall (no zero-fill)
IF OBJECT_ID('clean.StoreDateHourFootfall','U') IS NOT NULL DROP TABLE clean.StoreDateHourFootfall;
CREATE TABLE clean.StoreDateHourFootfall (
    StoreID          NVARCHAR(20) NOT NULL,
    ObservationDate  DATE         NOT NULL,
    HourOfDay        INT          NOT NULL,
    Visitors         INT          NULL,
    SourceYear       INT          NOT NULL,
    PRIMARY KEY (StoreID, ObservationDate, HourOfDay)
);

-- If the 5 duplicate rows exist in 2025, take SUM once per key:
INSERT INTO clean.StoreDateHourFootfall (StoreID, ObservationDate, HourOfDay, Visitors, SourceYear)
SELECT StoreID, ObservationDate, HourOfDay,
       SUM(VisitorCount) AS Visitors,
       MAX(SourceYear)   AS SourceYear
FROM clean.StoreFootfall
WHERE ObservationDate IS NOT NULL
  AND HourOfDay BETWEEN 8 AND 19
GROUP BY StoreID, ObservationDate, HourOfDay;
GO

-- Daily sales (roll up from hour)
IF OBJECT_ID('clean.StoreDateSales','U') IS NOT NULL DROP TABLE clean.StoreDateSales;
SELECT StoreID, SalesDate, SourceYear,
       SUM(NetSalesCAD) AS NetSalesCAD,
       SUM(Purchases)   AS Purchases
INTO clean.StoreDateSales
FROM clean.StoreDateHourSales
GROUP BY StoreID, SalesDate, SourceYear;
GO

-- Daily footfall with observed-hour count
IF OBJECT_ID('clean.StoreDateFootfall','U') IS NOT NULL DROP TABLE clean.StoreDateFootfall;
SELECT StoreID, ObservationDate, SourceYear,
       SUM(Visitors)  AS Visitors,
       COUNT(*)       AS ObservedHours,
       SUM(CASE WHEN Visitors IS NULL THEN 1 ELSE 0 END) AS MissingHours
INTO clean.StoreDateFootfall
FROM clean.StoreDateHourFootfall
GROUP BY StoreID, ObservationDate, SourceYear;
GO

USE RDAMP_Group2;
GO

-- Store-year Q1 summary
IF OBJECT_ID('clean.Q1_StoreYear','U') IS NOT NULL DROP TABLE clean.Q1_StoreYear;

WITH sales AS (
    SELECT StoreID, SourceYear,
           SUM(NetSalesCAD) AS NetSalesCAD,
           SUM(Purchases)   AS Purchases
    FROM clean.StoreDateSales GROUP BY StoreID, SourceYear
),
foot AS (
    SELECT StoreID, SourceYear,
           SUM(Visitors)     AS Visitors,
           SUM(ObservedHours) AS ObservedHours
    FROM clean.StoreDateFootfall
    WHERE Visitors IS NOT NULL
    GROUP BY StoreID, SourceYear
),
matched AS (   -- purchases and visitors over exactly the same hours
    SELECT f.StoreID, f.SourceYear,
           SUM(COALESCE(s.Purchases, 0)) AS MatchedPurchases,
           SUM(f.Visitors)               AS MatchedVisitors,
           COUNT(f.Visitors)             AS MatchedHours  -- <--- FIXED HERE
    FROM clean.StoreDateHourFootfall f
    LEFT JOIN clean.StoreDateHourSales s
      ON s.StoreID = f.StoreID AND s.SalesDate = f.ObservationDate AND s.HourOfDay = f.HourOfDay
    WHERE f.Visitors IS NOT NULL
    GROUP BY f.StoreID, f.SourceYear
)
SELECT s.StoreID, s.SourceYear,
       s.NetSalesCAD, s.Purchases,
       COALESCE(f.Visitors, 0)      AS KnownVisitors,
       COALESCE(f.ObservedHours, 0) AS ObservedHours,
       COALESCE(m.MatchedPurchases,0) AS MatchedPurchases,
       COALESCE(m.MatchedVisitors,0)  AS MatchedVisitors,
       CASE WHEN m.MatchedVisitors > 0
            THEN 100.0 * m.MatchedPurchases / m.MatchedVisitors END AS ConversionPct,
       CASE WHEN m.MatchedHours > 0
            THEN 1.0 * COALESCE(f.Visitors, 0) / m.MatchedHours END  AS VisitorsPerObservedHour,
       CASE WHEN s.SourceYear = 2024 THEN s.NetSalesCAD / 366.0 ELSE s.NetSalesCAD / 365.0 END AS MeanDailyNetSales,
       CASE WHEN m.MatchedHours > 0
            THEN 1.0 * m.MatchedHours / (CASE WHEN s.SourceYear = 2024 THEN 366*12 ELSE 365*12 END) END AS FootfallCoverage
INTO clean.Q1_StoreYear
FROM sales s
LEFT JOIN foot    f ON f.StoreID = s.StoreID AND f.SourceYear = s.SourceYear
LEFT JOIN matched m ON m.StoreID = s.StoreID AND m.SourceYear = s.SourceYear;
GO

SELECT * FROM clean.Q1_StoreYear ORDER BY StoreID, SourceYear;

SELECT SourceYear,
       100.0 * SUM(MatchedPurchases) / NULLIF(SUM(MatchedVisitors), 0) AS GroupConversionPct
FROM clean.Q1_StoreYear
GROUP BY SourceYear;

-- 1. Check the updated row counts
SELECT 'Transactions' AS TableName, COUNT(*) AS TotalRows FROM clean.SalesTransactions
UNION ALL SELECT 'LineItems', COUNT(*) FROM clean.SalesLineItems;

-- 2. Check the Q1 summary
SELECT * FROM clean.Q1_StoreYear ORDER BY StoreID, SourceYear;

-- 3. Check the Q2 daily usable days
SELECT StoreID, SourceYear, COUNT(*) AS UsableDays
FROM clean.Q2_Daily
WHERE All12HoursAvailable = 1 AND Visitors IS NOT NULL
GROUP BY StoreID, SourceYear ORDER BY StoreID, SourceYear;

-- 3. Check the Q2 daily usable days
SELECT StoreID, SourceYear, COUNT(*) AS UsableDays
FROM clean.Q2_Daily
WHERE All12HoursAvailable = 1 AND Visitors IS NOT NULL
GROUP BY StoreID, SourceYear ORDER BY StoreID, SourceYear;

SELECT name FROM sys.tables 
WHERE name IN ('StoreDateHourSales', 'StoreDateHourFootfall', 'StoreDateSales', 'StoreDateFootfall');

USE RDAMP_Group2;
GO

-- Drop if it accidentally exists
IF OBJECT_ID('clean.Q2_Daily','U') IS NOT NULL 
    DROP TABLE clean.Q2_Daily;
GO

-- Create the table structure
CREATE TABLE clean.Q2_Daily (
    StoreID             NVARCHAR(20) NOT NULL,
    ObservationDate     DATE         NOT NULL,
    SourceYear          INT          NOT NULL,
    NetSalesCAD         DECIMAL(19,2) NOT NULL,
    Visitors            INT          NULL,
    ObservedHours       INT          NOT NULL,
    MissingHours        INT          NOT NULL,
    All12HoursAvailable INT          NOT NULL
);
GO

-- Insert the data
INSERT INTO clean.Q2_Daily
    (StoreID, ObservationDate, SourceYear, NetSalesCAD, Visitors, ObservedHours, MissingHours, All12HoursAvailable)
SELECT 
    f.StoreID, 
    f.ObservationDate, 
    f.SourceYear,
    COALESCE(s.NetSalesCAD, 0) AS NetSalesCAD,
    f.Visitors,
    f.ObservedHours,
    f.MissingHours,
    CASE WHEN f.ObservedHours = 12 AND f.MissingHours = 0 THEN 1 ELSE 0 END AS All12HoursAvailable
FROM clean.StoreDateFootfall f
LEFT JOIN clean.StoreDateSales s
  ON s.StoreID = f.StoreID AND s.SalesDate = f.ObservationDate;
GO

SELECT StoreID, SourceYear, COUNT(*) AS UsableDays
FROM clean.Q2_Daily
WHERE All12HoursAvailable = 1 AND Visitors IS NOT NULL
GROUP BY StoreID, SourceYear ORDER BY StoreID, SourceYear;

SELECT * FROM clean.Q1_StoreYear;
SELECT * FROM clean.Q1_Monthly;
SELECT * FROM clean.Q2_Daily;

