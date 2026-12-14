USE EcommerceDB;
GO

-- Query price history
-- From the lab: Note that the temporal table shows both the current price 
-- and the previous price with their respective time ranges.
SELECT
    ProductID,
    CurrentPrice,
    SysStartTime,
    SysEndTime
FROM
    ProductPrice
    FOR SYSTEM_TIME ALL
WHERE ProductID = 1;
