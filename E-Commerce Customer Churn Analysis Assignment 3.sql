USE ecomm;

-- E-Commerce Customer Churn Analysis


-- 1. Data Cleaning:

-- a. Find the rounded mean of WarehouseToHome:

SELECT ROUND(AVG(WarehouseToHome)) AS Average_Distance
FROM customer_churn;

-- Fill missing WarehouseToHome values with the mean:

SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET WarehouseToHome = 16
WHERE WarehouseToHome IS NULL;

SET SQL_SAFE_UPDATES = 1;

-- Check missing WarehouseToHome values:

SELECT COUNT(*) AS Missing_Distance
FROM customer_churn
WHERE WarehouseToHome IS NULL;


-- b. Find the rounded mean of HourSpendOnApp:

SELECT ROUND(AVG(HourSpendOnApp)) AS Average_App_Hours
FROM customer_churn;

-- Fill missing HourSpendOnApp values with the mean:

SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET HourSpendOnApp = 3
WHERE HourSpendOnApp IS NULL;

SET SQL_SAFE_UPDATES = 1;

-- Check missing HourSpendOnApp values:

SELECT COUNT(*) AS Missing_App_Hours
FROM customer_churn
WHERE HourSpendOnApp IS NULL;


-- c. Find the rounded mean of OrderAmountHikeFromlastYear:

SELECT ROUND(AVG(OrderAmountHikeFromlastYear)) AS Average_Order_Hike
FROM customer_churn;

-- Fill missing OrderAmountHikeFromlastYear values with the mean:

SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET OrderAmountHikeFromlastYear = 16
WHERE OrderAmountHikeFromlastYear IS NULL;

SET SQL_SAFE_UPDATES = 1;

-- Check missing OrderAmountHikeFromlastYear values:

SELECT COUNT(*) AS Missing_Order_Hike
FROM customer_churn
WHERE OrderAmountHikeFromlastYear IS NULL;


-- d. Find the rounded mean of DaySinceLastOrder:

SELECT ROUND(AVG(DaySinceLastOrder)) AS Average_Days_Since_Order
FROM customer_churn;

-- Fill missing DaySinceLastOrder values with the mean:

SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET DaySinceLastOrder = 5
WHERE DaySinceLastOrder IS NULL;

SET SQL_SAFE_UPDATES = 1;

-- Check missing DaySinceLastOrder values:

SELECT COUNT(*) AS Missing_Days_Since_Order
FROM customer_churn
WHERE DaySinceLastOrder IS NULL;


-- e. Find the mode of Tenure:

SELECT Tenure AS Mode_Tenure
FROM customer_churn
WHERE Tenure IS NOT NULL
GROUP BY Tenure
ORDER BY COUNT(*) DESC, Tenure ASC
LIMIT 1;

-- Fill missing Tenure values with the mode:

SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET Tenure = 1
WHERE Tenure IS NULL;

SET SQL_SAFE_UPDATES = 1;

-- Check missing Tenure values:

SELECT COUNT(*) AS Missing_Tenure
FROM customer_churn
WHERE Tenure IS NULL;


-- f. Find the mode of CouponUsed:

SELECT CouponUsed AS Mode_Coupon_Used
FROM customer_churn
WHERE CouponUsed IS NOT NULL
GROUP BY CouponUsed
ORDER BY COUNT(*) DESC, CouponUsed ASC
LIMIT 1;

-- Fill missing CouponUsed values with the mode:

SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET CouponUsed = 1
WHERE CouponUsed IS NULL;

SET SQL_SAFE_UPDATES = 1;

-- Check missing CouponUsed values:

SELECT COUNT(*) AS Missing_Coupon_Used
FROM customer_churn
WHERE CouponUsed IS NULL;


-- g. Find the mode of OrderCount:

SELECT OrderCount AS Mode_Order_Count
FROM customer_churn
WHERE OrderCount IS NOT NULL
GROUP BY OrderCount
ORDER BY COUNT(*) DESC, OrderCount ASC
LIMIT 1;

-- Fill missing OrderCount values with the mode:

SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET OrderCount = 2
WHERE OrderCount IS NULL;

SET SQL_SAFE_UPDATES = 1;

-- Check missing OrderCount values:

SELECT COUNT(*) AS Missing_Order_Count
FROM customer_churn
WHERE OrderCount IS NULL;


-- h. Find WarehouseToHome values greater than 100:

SELECT CustomerID, WarehouseToHome
FROM customer_churn
WHERE WarehouseToHome > 100;

-- Delete the outlier records:

SET SQL_SAFE_UPDATES = 0;

DELETE FROM customer_churn
WHERE WarehouseToHome > 100;

SET SQL_SAFE_UPDATES = 1;

-- Check remaining outliers:

SELECT COUNT(*) AS Remaining_Outliers
FROM customer_churn
WHERE WarehouseToHome > 100;

-- Check the customer count after removing outliers:

SELECT COUNT(*) AS Total_Customers
FROM customer_churn;


-- i. Replace Phone with Mobile Phone in PreferredLoginDevice:

SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET PreferredLoginDevice = 'Mobile Phone'
WHERE PreferredLoginDevice = 'Phone';

SET SQL_SAFE_UPDATES = 1;

-- View the standardized login devices:

SELECT DISTINCT PreferredLoginDevice
FROM customer_churn;


-- j. Replace Mobile with Mobile Phone in PreferedOrderCat:

SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET PreferedOrderCat = 'Mobile Phone'
WHERE PreferedOrderCat = 'Mobile';

SET SQL_SAFE_UPDATES = 1;

-- View the standardized order categories:

SELECT DISTINCT PreferedOrderCat
FROM customer_churn;


-- k. Replace COD with Cash on Delivery:

SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET PreferredPaymentMode = 'Cash on Delivery'
WHERE PreferredPaymentMode = 'COD';

SET SQL_SAFE_UPDATES = 1;


-- l. Replace CC with Credit Card:

SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET PreferredPaymentMode = 'Credit Card'
WHERE PreferredPaymentMode = 'CC';

SET SQL_SAFE_UPDATES = 1;

-- View the standardized payment modes:

SELECT DISTINCT PreferredPaymentMode
FROM customer_churn;



-- 2. Data Transformation:

-- a. Rename PreferedOrderCat to PreferredOrderCat:

ALTER TABLE customer_churn
RENAME COLUMN PreferedOrderCat TO PreferredOrderCat;


-- b. Rename HourSpendOnApp to HoursSpentOnApp:

ALTER TABLE customer_churn
RENAME COLUMN HourSpendOnApp TO HoursSpentOnApp;


-- c. Add the ComplaintReceived column:

ALTER TABLE customer_churn
ADD COLUMN ComplaintReceived VARCHAR(3);

-- Fill ComplaintReceived using the Complain column:

SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET ComplaintReceived = CASE
    WHEN Complain = 1 THEN 'Yes'
    ELSE 'No'
END;

SET SQL_SAFE_UPDATES = 1;

-- View the complaint labels:

SELECT CustomerID, Complain, ComplaintReceived
FROM customer_churn
LIMIT 10;


-- d. Add the ChurnStatus column:

ALTER TABLE customer_churn
ADD COLUMN ChurnStatus VARCHAR(7);

-- Fill ChurnStatus using the Churn column:

SET SQL_SAFE_UPDATES = 0;

UPDATE customer_churn
SET ChurnStatus = CASE
    WHEN Churn = 1 THEN 'Churned'
    ELSE 'Active'
END;

SET SQL_SAFE_UPDATES = 1;

-- View the churn labels:

SELECT CustomerID, Churn, ChurnStatus
FROM customer_churn
LIMIT 10;


-- e. Drop the original Churn and Complain columns:

ALTER TABLE customer_churn
DROP COLUMN Churn;

ALTER TABLE customer_churn
DROP COLUMN Complain;

-- View the updated table structure:

DESCRIBE customer_churn;



-- 3. Data Exploration and Analysis:

-- 1. Count of churned and active customers:

SELECT ChurnStatus, COUNT(*) AS Total_Customers
FROM customer_churn
GROUP BY ChurnStatus
ORDER BY ChurnStatus;


-- 2. Average tenure and total cashback of churned customers:

SELECT ROUND(AVG(Tenure), 2) AS Average_Tenure,
       SUM(CashbackAmount) AS Total_Cashback
FROM customer_churn
WHERE ChurnStatus = 'Churned';


-- 3. Percentage of churned customers who complained:

SELECT ROUND(
    100.0 * SUM(
        CASE
            WHEN ComplaintReceived = 'Yes' THEN 1
            ELSE 0
        END
    ) / NULLIF(COUNT(*), 0), 2
) AS Complaint_Percentage
FROM customer_churn
WHERE ChurnStatus = 'Churned';


-- 4. City tier with the most churned Laptop & Accessory customers:

SELECT CityTier, COUNT(*) AS Churned_Customers
FROM customer_churn
WHERE ChurnStatus = 'Churned'
  AND PreferredOrderCat = 'Laptop & Accessory'
GROUP BY CityTier
ORDER BY COUNT(*) DESC, CityTier ASC
LIMIT 1;


-- 5. Most preferred payment mode among active customers:

SELECT PreferredPaymentMode, COUNT(*) AS Total_Customers
FROM customer_churn
WHERE ChurnStatus = 'Active'
GROUP BY PreferredPaymentMode
ORDER BY COUNT(*) DESC, PreferredPaymentMode ASC
LIMIT 1;


-- 6. Total order amount hike for single customers using mobile phones:
-- Mobile phones for ordering is interpreted as the login device.

SELECT SUM(OrderAmountHikeFromlastYear) AS Total_Order_Amount_Hike
FROM customer_churn
WHERE MaritalStatus = 'Single'
  AND PreferredLoginDevice = 'Mobile Phone';


-- 7. Average number of registered devices among UPI customers:

SELECT ROUND(AVG(NumberOfDeviceRegistered), 2) AS Average_Devices
FROM customer_churn
WHERE PreferredPaymentMode = 'UPI';


-- 8. City tier with the highest number of customers:

SELECT CityTier, COUNT(*) AS Total_Customers
FROM customer_churn
GROUP BY CityTier
ORDER BY COUNT(*) DESC, CityTier ASC
LIMIT 1;


-- 9. Gender that used the highest number of coupons:

SELECT Gender, SUM(CouponUsed) AS Total_Coupons
FROM customer_churn
GROUP BY Gender
ORDER BY SUM(CouponUsed) DESC, Gender ASC
LIMIT 1;


-- 10. Customer count and maximum app hours in each order category:

SELECT PreferredOrderCat,
       COUNT(*) AS Total_Customers,
       MAX(HoursSpentOnApp) AS Maximum_App_Hours
FROM customer_churn
GROUP BY PreferredOrderCat
ORDER BY PreferredOrderCat;


-- 11. Total orders for credit card customers with maximum satisfaction:

SELECT SUM(OrderCount) AS Total_Orders
FROM customer_churn
WHERE PreferredPaymentMode = 'Credit Card'
  AND SatisfactionScore = (
      SELECT MAX(SatisfactionScore)
      FROM customer_churn);


-- 12. Average satisfaction score of customers who complained:

SELECT ROUND(AVG(SatisfactionScore), 2) AS Average_Satisfaction
FROM customer_churn
WHERE ComplaintReceived = 'Yes';


-- 13. Order categories preferred by customers who used over 5 coupons:

SELECT DISTINCT PreferredOrderCat
FROM customer_churn
WHERE CouponUsed > 5
ORDER BY PreferredOrderCat;


-- 14. Top 3 order categories with the highest average cashback:

SELECT PreferredOrderCat,
       ROUND(AVG(CashbackAmount), 2) AS Average_Cashback
FROM customer_churn
GROUP BY PreferredOrderCat
ORDER BY AVG(CashbackAmount) DESC, PreferredOrderCat ASC
LIMIT 3;


-- 15. Payment modes with average tenure of 10 months and over 500 orders:

SELECT PreferredPaymentMode,
       AVG(Tenure) AS Average_Tenure,
       SUM(OrderCount) AS Total_Orders
FROM customer_churn
GROUP BY PreferredPaymentMode
HAVING AVG(Tenure) = 10
   AND SUM(OrderCount) > 500
ORDER BY PreferredPaymentMode;


-- 16. Churn status breakdown for each warehouse distance category:

SELECT CASE
           WHEN WarehouseToHome <= 5 THEN 'Very Close Distance'
           WHEN WarehouseToHome <= 10 THEN 'Close Distance'
           WHEN WarehouseToHome <= 15 THEN 'Moderate Distance'
           ELSE 'Far Distance'
       END AS Distance_Category,
       ChurnStatus,
       COUNT(*) AS Total_Customers
FROM customer_churn
GROUP BY Distance_Category, ChurnStatus
ORDER BY MIN(WarehouseToHome), ChurnStatus;


-- 17. Married customers in City Tier 1 with above-average order counts:

SELECT *
FROM customer_churn
WHERE MaritalStatus = 'Married'
  AND CityTier = 1
  AND OrderCount > (
      SELECT AVG(OrderCount)
      FROM customer_churn
  )
ORDER BY CustomerID;



-- 4. Customer Returns:

-- a. Create the customer_returns table:

CREATE TABLE customer_returns (
    ReturnID INT PRIMARY KEY,
    CustomerID INT,
    ReturnDate DATE,
    RefundAmount DECIMAL(10,2));

-- Insert the given return records:

INSERT INTO customer_returns
(ReturnID, CustomerID, ReturnDate, RefundAmount)
VALUES
(1001, 50022, '2023-01-01', 2130),
(1002, 50316, '2023-01-23', 2000),
(1003, 51099, '2023-02-14', 2290),
(1004, 52321, '2023-03-08', 2510),
(1005, 52928, '2023-03-20', 3000),
(1006, 53749, '2023-04-17', 1740),
(1007, 54206, '2023-04-21', 3250),
(1008, 54838, '2023-04-30', 1990);

-- View the return records:

SELECT *
FROM customer_returns;


-- b. Return and customer details for churned customers who complained:

SELECT customer_churn.*,
       customer_returns.ReturnID,
       customer_returns.ReturnDate,
       customer_returns.RefundAmount
FROM customer_churn
INNER JOIN customer_returns
ON customer_churn.CustomerID = customer_returns.CustomerID
WHERE customer_churn.ChurnStatus = 'Churned'
  AND customer_churn.ComplaintReceived = 'Yes'
ORDER BY customer_returns.ReturnID;