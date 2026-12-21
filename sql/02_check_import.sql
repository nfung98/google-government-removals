-- 02: Check the import (row count should be 30,040) and preview rows
USE GoogleRemovals;
GO

SELECT COUNT(*) AS row_count
FROM dbo.raw_removal_requests;

SELECT TOP 10 *
FROM dbo.raw_removal_requests;
