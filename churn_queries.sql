-- Bank Customer Churn Analysis: 14 SQL queries (table: customers)

-- Q1. Overall KPIs
SELECT COUNT(*) AS total_customers,
       SUM(Churned) AS churned_customers,
       ROUND(AVG(Churned)*100,2) AS churn_rate_pct,
       ROUND(AVG(Balance),0) AS avg_balance
FROM customers;

-- Q2. Churn by city
SELECT City, COUNT(*) AS customers, SUM(Churned) AS churned,
       ROUND(AVG(Churned)*100,2) AS churn_rate_pct
FROM customers GROUP BY City ORDER BY churn_rate_pct DESC;

-- Q3. Churn by gender
SELECT Gender, COUNT(*) AS customers, SUM(Churned) AS churned,
       ROUND(AVG(Churned)*100,2) AS churn_rate_pct
FROM customers GROUP BY Gender;

-- Q4. Churn by age group
SELECT CASE WHEN Age < 30 THEN '18-29'
            WHEN Age < 40 THEN '30-39'
            WHEN Age < 50 THEN '40-49'
            WHEN Age < 60 THEN '50-59'
            ELSE '60+' END AS age_group,
       COUNT(*) AS customers, SUM(Churned) AS churned,
       ROUND(AVG(Churned)*100,2) AS churn_rate_pct
FROM customers GROUP BY age_group ORDER BY age_group;

-- Q5. Churn by number of products
SELECT Num_Products, COUNT(*) AS customers,
       ROUND(AVG(Churned)*100,2) AS churn_rate_pct
FROM customers GROUP BY Num_Products ORDER BY Num_Products;

-- Q6. Active vs inactive members
SELECT CASE WHEN Is_Active_Member=1 THEN 'Active' ELSE 'Inactive' END AS status,
       COUNT(*) AS customers, ROUND(AVG(Churned)*100,2) AS churn_rate_pct
FROM customers GROUP BY Is_Active_Member;

-- Q7. Churned vs retained: average profile
SELECT CASE WHEN Churned=1 THEN 'Churned' ELSE 'Retained' END AS customer_type,
       ROUND(AVG(Age),1) AS avg_age,
       ROUND(AVG(Credit_Score),0) AS avg_credit_score,
       ROUND(AVG(Balance),0) AS avg_balance,
       ROUND(AVG(Estimated_Salary),0) AS avg_salary,
       ROUND(AVG(Tenure_Years),1) AS avg_tenure
FROM customers GROUP BY Churned;

-- Q8. Churn by tenure band
SELECT CASE WHEN Tenure_Years <= 2 THEN '0-2 yrs'
            WHEN Tenure_Years <= 5 THEN '3-5 yrs'
            ELSE '6-10 yrs' END AS tenure_band,
       COUNT(*) AS customers, ROUND(AVG(Churned)*100,2) AS churn_rate_pct
FROM customers GROUP BY tenure_band ORDER BY tenure_band;

-- Q9. Complaint vs churn
SELECT CASE WHEN Complain=1 THEN 'Complained' ELSE 'No complaint' END AS complaint_status,
       COUNT(*) AS customers, ROUND(AVG(Churned)*100,2) AS churn_rate_pct
FROM customers GROUP BY Complain;

-- Q10. Balance lost: total balance of churned customers by city
SELECT City, SUM(Balance) AS balance_lost
FROM customers WHERE Churned=1
GROUP BY City ORDER BY balance_lost DESC;

-- Q11. Credit score band vs churn
SELECT CASE WHEN Credit_Score < 500 THEN 'Poor (<500)'
            WHEN Credit_Score < 650 THEN 'Fair (500-649)'
            WHEN Credit_Score < 750 THEN 'Good (650-749)'
            ELSE 'Excellent (750+)' END AS credit_band,
       COUNT(*) AS customers, ROUND(AVG(Churned)*100,2) AS churn_rate_pct
FROM customers GROUP BY credit_band;

-- Q12. Top 10 at-risk customers (still with the bank, inactive, high balance)
SELECT Customer_ID, Name, City, Age, Balance, Num_Products, Complain
FROM customers
WHERE Churned=0 AND Is_Active_Member=0
ORDER BY Balance DESC, Complain DESC
LIMIT 10;

-- Q13. Churn rank of each city within gender (window function)
SELECT Gender, City, ROUND(AVG(Churned)*100,2) AS churn_rate_pct,
       RANK() OVER (PARTITION BY Gender ORDER BY AVG(Churned) DESC) AS churn_rank
FROM customers GROUP BY Gender, City;

-- Q14. High-risk segment: inactive + complained + 3 or more products
SELECT COUNT(*) AS customers, ROUND(AVG(Churned)*100,2) AS churn_rate_pct
FROM customers
WHERE Is_Active_Member=0 AND Complain=1 AND Num_Products>=3;

