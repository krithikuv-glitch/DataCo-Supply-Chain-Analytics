-- Q1: Which markets generate the highest revenue and profit?
SELECT
    Market,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Profit,
    ROUND(
        SUM(`Order Profit Per Order`) / SUM(Sales) * 100, 2
    ) AS Profit_Margin_Percentage
FROM supply_chain
GROUP BY Market
ORDER BY Total_Profit DESC;

-- Q2: Which product categories generate high sales but relatively low profitability?
SELECT
    `Category Name`,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Profit,
    ROUND(
        SUM(`Order Profit Per Order`) / SUM(Sales) * 100, 2
    ) AS Profit_Margin_Percentage
FROM supply_chain
GROUP BY `Category Name`
ORDER BY Total_Revenue DESC;

-- Q3: Which products are generating negative profit?
SELECT
    `Product Name`,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Profit,
    COUNT(DISTINCT `Order Id`) AS Total_Orders
FROM supply_chain
GROUP BY `Product Name`
HAVING SUM(`Order Profit Per Order`) < 0
ORDER BY Total_Profit ASC;

-- Q4: Who are the top 10 customers contributing the most revenue?

SELECT
    `Customer Id`,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    COUNT(DISTINCT `Order Id`) AS Total_Orders,
    ROUND(
        SUM(Sales) / COUNT(DISTINCT `Order Id`), 2
    ) AS Average_Order_Value
FROM supply_chain
GROUP BY `Customer Id`
ORDER BY Total_Revenue DESC
LIMIT 10;

-- Q5: Which customer segments generate the highest profit?

SELECT
    `Customer Segment`,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Profit,
    ROUND(
        SUM(`Order Profit Per Order`) / SUM(Sales) * 100, 2
    ) AS Profit_Margin_Percentage,
    COUNT(DISTINCT `Order Id`) AS Total_Orders
FROM supply_chain
GROUP BY `Customer Segment`
ORDER BY Total_Profit DESC;

-- Q6: Which regions generate the highest revenue and profit?
SELECT
    `Order Region`,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Profit,
    ROUND(
        SUM(`Order Profit Per Order`) / SUM(Sales) * 100, 2
    ) AS Profit_Margin_Percentage,
    COUNT(DISTINCT `Order Id`) AS Total_Orders
FROM supply_chain
GROUP BY `Order Region`
ORDER BY Total_Revenue DESC;

-- Q7: Which countries generate the highest revenue?
SELECT
    `Order Country`,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    COUNT(DISTINCT `Order Id`) AS Total_Orders,
    ROUND(AVG(Sales), 2) AS Average_Sales
FROM supply_chain
GROUP BY `Order Country`
ORDER BY Total_Revenue DESC
LIMIT 10;

-- Q8: Which shipping modes have the highest late-delivery rates?
SELECT
    `Shipping Mode`,
    COUNT(DISTINCT `Order Id`) AS Total_Orders,
    COUNT(DISTINCT
        CASE
            WHEN Delivery_Performance = 'Late'
            THEN `Order Id`
        END
    ) AS Late_Orders,
    ROUND(COUNT(DISTINCT
            CASE
                WHEN Delivery_Performance = 'Late'
                THEN `Order Id`
            END
        ) * 100 /COUNT(DISTINCT `Order Id`), 2) AS Late_Delivery_Rate
FROM supply_chain
GROUP BY `Shipping Mode`
ORDER BY Late_Delivery_Rate DESC;

-- Q9: Which regions experience the most delivery delays?
SELECT
    `Order Region`,
    COUNT(DISTINCT `Order Id`) AS Total_Orders,
    COUNT(DISTINCT
        CASE
            WHEN Delivery_Performance = 'Late'
            THEN `Order Id`
        END
    ) AS Late_Orders,
    ROUND(COUNT(DISTINCT
            CASE
                WHEN Delivery_Performance = 'Late'
                THEN `Order Id`
            END
        ) * 100.0 /COUNT(DISTINCT `Order Id`), 2) AS Late_Delivery_Rate,
    ROUND(AVG(Actual_Delivery_Days), 2) AS Average_Delivery_Days
FROM supply_chain
GROUP BY `Order Region`
ORDER BY Late_Delivery_Rate DESC;

-- Q10: How does monthly profitability change over time?
SELECT
    DATE_FORMAT(
        STR_TO_DATE(`order date (DateOrders)`, '%Y-%m-%d %H:%i:%s'),
        '%Y-%m' ) AS Order_Month,
    ROUND(SUM(Sales), 2) AS Total_Revenue,
    ROUND(SUM(`Order Profit Per Order`), 2) AS Total_Profit,
    ROUND(SUM(`Order Profit Per Order`) / SUM(Sales) * 100,2) AS Profit_Margin_Percentage
FROM supply_chain
GROUP BY Order_Month
ORDER BY Order_Month;

-- Q11: Which markets have the highest suspected-fraud orders?
SELECT
    Market,
    COUNT(DISTINCT `Order Id`) AS Suspected_Fraud_Orders
FROM supply_chain
WHERE `Order Status` = 'SUSPECTED_FRAUD'
GROUP BY Market
ORDER BY Suspected_Fraud_Orders DESC;

-- Q12: Which customer segments have the highest suspected-fraud rates?
SELECT
    `Customer Segment`,
    COUNT(DISTINCT `Order Id`) AS Total_Orders,
    COUNT(DISTINCT
        CASE
            WHEN `Order Status` = 'SUSPECTED_FRAUD'
            THEN `Order Id`
        END
    ) AS Suspected_Fraud_Orders,
    ROUND(COUNT(DISTINCT
            CASE
                WHEN `Order Status` = 'SUSPECTED_FRAUD'
                THEN `Order Id`
            END
        ) * 100.0 /COUNT(DISTINCT `Order Id`),2) AS Suspected_Fraud_Rate
FROM supply_chain
GROUP BY `Customer Segment`
ORDER BY Suspected_Fraud_Rate DESC;

