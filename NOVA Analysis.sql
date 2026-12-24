Create database Nova;

Use Nova;

SELECT * FROM nova.`clean branch`;

Select count(*) from  nova.`clean branch`;

INSERT INTO nova.`clean branch`
(BranchID, BranchName, City, State, Region, BranchType, DateOpened, BranchManager, StaffCount, BranchSizeSqFt, HasATM)
VALUES
('BR012','Port Harcourt GRA Branch','Port Harcourt','Rivers','South South','Semi-Urban','2021-01-21','Precious Garba',43,1500,'No'),
('BR013','Port Harcourt Trans Amadi Branch','Port Harcourt','Rivers','South South','Urban','2012-12-12','Uchenna Fashola',32,4000,'Yes'),
('BR014','Port Harcourt Rumuola Branch','Port Harcourt','Rivers','South South','Urban','2005-07-06','Daniel Bassey',11,2600,'Yes'),
('BR015','Port Harcourt Diobu Branch','Port Harcourt','Rivers','South South','Urban','2008-04-08','Amaka Nwachukwu',15,1200,'No');

Select count(*) from  nova.`clean branch`;

SELECT * FROM nova.`clean customer`;
SELECT * FROM nova.`clean product`;
SELECT * FROM nova.`clean transaction`;

-- transactions with no matching branch. MUST return 0.
SELECT COUNT(*) AS Orphan_Transactions
FROM nova.`clean transaction` t
LEFT JOIN nova.`clean branch` b ON t.BranchID = b.BranchID
WHERE b.BranchID IS NULL;

-- DEFINITIONS USED BELOW
--   Revenue       = ActualFeeCollected_NGN + InterestIncome_NGN
--   Profit        = Revenue - EstimatedCostToServe_NGN
--   Transaction value (money moved) = TransactionAmount_NGN  (NOT revenue)

-------------------------- BUSINESS QUESTION -----------------------------------------------

----- 1.	Which branch generates the highest revenue, and how does branch performance compare across the bank?

SELECT nova.`clean branch`.BranchID,
       nova.`clean branch`.BranchName,
       ROUND(SUM(ActualFeeCollected_NGN + InterestIncome_NGN), 2) AS Total_Revenue,
       ROUND(SUM(ActualFeeCollected_NGN + InterestIncome_NGN - EstimatedCostToServe_NGN), 2) AS Total_Profit
FROM nova.`clean branch`
INNER JOIN nova.`clean transaction`
  ON nova.`clean branch`.BranchID = nova.`clean transaction`.BranchID
GROUP BY nova.`clean branch`.BranchID, nova.`clean branch`.BranchName
ORDER BY Total_Revenue DESC;

----- 2.	Which customer segment contributes the most revenue, and which segments contribute the least?
SELECT nova.`clean customer`.CustomerSegment,
       ROUND(SUM(ActualFeeCollected_NGN + InterestIncome_NGN), 2) AS Total_Revenue,
       ROUND(SUM(ActualFeeCollected_NGN + InterestIncome_NGN - EstimatedCostToServe_NGN), 2) AS Total_Profit
FROM nova.`clean customer`
INNER JOIN nova.`clean transaction`
  ON nova.`clean customer`.CustomerID = nova.`clean transaction`.CustomerID
GROUP BY nova.`clean customer`.CustomerSegment
ORDER BY Total_Revenue DESC;

----- 3.	Which banking product records the highest transaction volume?
SELECT nova.`clean product`.ProductID,
       nova.`clean product`.ProductName,
       COUNT(TransactionID) AS Transaction_Volume,
       ROUND(SUM(TransactionAmount_NGN), 0) AS Transaction_Value,
       ROUND(SUM(ActualFeeCollected_NGN + InterestIncome_NGN), 2) AS Total_Revenue
FROM nova.`clean product`
INNER JOIN nova.`clean transaction`
  ON nova.`clean product`.ProductID = nova.`clean transaction`.ProductID
GROUP BY nova.`clean product`.ProductID, nova.`clean product`.ProductName
ORDER BY Transaction_Volume DESC;

----- 4.	Is monthly revenue growing, stable, or declining over time?

WITH monthly AS (
    SELECT `Month`,
           FIELD(`Month`, 'January','February','March','April','May','June',
                          'July','August','September','October','November','December') AS Month_No,
           SUM(ActualFeeCollected_NGN + InterestIncome_NGN) AS Revenue
    FROM nova.`clean transaction`
    GROUP BY `Month`
)
SELECT `Month`,
       ROUND(Revenue, 2) AS Total_Revenue,
       ROUND((Revenue - LAG(Revenue) OVER (ORDER BY Month_No)) * 100
             / LAG(Revenue) OVER (ORDER BY Month_No), 1) AS MoM_Growth_Pct
FROM monthly
ORDER BY Month_No;

----- 5.	How do fee waivers affect profitability
SELECT FeeWaived,
       COUNT(TransactionID) AS Total_Transaction,
       ROUND(SUM(ActualFeeCollected_NGN + InterestIncome_NGN), 2) AS Total_Revenue,
       ROUND(SUM(ActualFeeCollected_NGN + InterestIncome_NGN - EstimatedCostToServe_NGN), 2) AS Total_Profit,
       ROUND(SUM(ActualFeeCollected_NGN + InterestIncome_NGN - EstimatedCostToServe_NGN) * 100
             / SUM(ActualFeeCollected_NGN + InterestIncome_NGN), 1) AS Profit_Margin_Pct,
       ROUND(SUM(CASE WHEN FeeWaived = 'Yes' THEN FeeCharged_NGN ELSE 0 END), 2) AS Waived_Fee_Value
FROM nova.`clean transaction`
GROUP BY FeeWaived
ORDER BY Total_Revenue DESC;
    
    
    ----------- KPI VERIFICATIONS ----------------------
    ----- 1.  Total Customer 
    Select count(*) from  nova.`clean customer`;
    
   -- 2. Total Revenue, Profit and Margin 
SELECT ROUND(SUM(ActualFeeCollected_NGN + InterestIncome_NGN), 2) AS Total_Revenue,
       ROUND(SUM(ActualFeeCollected_NGN + InterestIncome_NGN - EstimatedCostToServe_NGN), 2) AS Total_Profit,
       ROUND(SUM(ActualFeeCollected_NGN + InterestIncome_NGN - EstimatedCostToServe_NGN) * 100
             / SUM(ActualFeeCollected_NGN + InterestIncome_NGN), 1) AS Profit_Margin_Pct
FROM nova.`clean transaction`;

-- 2b. Profit by Transaction Type 
SELECT TransactionType,
       ROUND(SUM(ActualFeeCollected_NGN + InterestIncome_NGN - EstimatedCostToServe_NGN), 2) AS Total_Profit
FROM nova.`clean transaction`
GROUP BY TransactionType
ORDER BY Total_Profit DESC;

    ----- 3. Transaction Success Rate
  SELECT ROUND(SUM(CASE WHEN TransactionStatus = 'Successful' THEN 1 ELSE 0 END) * 100 / COUNT(*), 2) AS Transaction_Success_rate
FROM nova.`clean transaction`;
    
    ----- 3b. Per Transaction Status Rate
    Select 
    TransactionStatus, count(*) as Total_Count, 
     Round(count(*) * 100 / (select count(*) from nova.`clean transaction`),2) as Pecentage
     From nova.`clean transaction`
     Group by TransactionStatus
     Order by  Pecentage Desc;
     
    ----- 4. Average Customer Satisfaction 
Select round(avg(CustomerSatisfactionScore), 2) as Avg_Customer_Satisfaction_Score
	From nova.`clean transaction`;

    
    
    
    
    
    
    
