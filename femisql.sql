SELECT * FROM fem_diginomics.women_data;
-- Q1: Do women who experience health shocks have higher vulnerability and lower lending readiness?
-- USE fem_diginomics;  -- Uncomment if needed

SELECT 
    -- Group by health shock status
    CASE 
        WHEN chronic_illness = 'Yes' OR lost_income_due_to_illness = 'Yes' 
        THEN 'Experienced Health Shock'
        ELSE 'No Health Shock'
    END AS Health_Status,
    
    -- Count women
    COUNT(*) AS Woman_Count,
    
    -- Average lending readiness score
    ROUND(AVG(lending_readiness_score), 2) AS Avg_Lending_Score,
    
    -- Average Vulnerability Index (debt/income adjusted for health)
    ROUND(AVG(Vulnerability_Index), 3) AS Avg_Vulnerability_Index,
    
    -- Average debt and income for context
    ROUND(AVG(total_debt), 2) AS Avg_Debt,
    ROUND(AVG(total_income), 2) AS Avg_Income,
    
    -- Debt-to-Income ratio (raw, not adjusted)
    ROUND(AVG(total_debt / NULLIF(total_income, 0)), 3) AS Avg_Debt_to_Income_Ratio,
    
    -- Percentage with savings
    ROUND(AVG(CASE WHEN monthly_savings > 0 THEN 1 ELSE 0 END) * 100, 2) AS Pct_With_Savings,
    
    -- Average care burden
    ROUND(AVG(Care_Burden_Score), 2) AS Avg_Care_Burden
    
FROM women_data
GROUP BY Health_Status
ORDER BY Avg_Lending_Score ASC;

-- Q2: How does household medical expenditure impact savings and credit access?
SELECT 
    -- Group by medical expense level (quartiles)
    CASE 
        WHEN household_medical_expenses = 0 THEN 'No Medical Expenses'
        WHEN household_medical_expenses <= 2000 THEN 'Low (< 2,000)'
        WHEN household_medical_expenses <= 5000 THEN 'Medium (2,000 - 5,000)'
        ELSE 'High (> 5,000)'
    END AS Medical_Expense_Level,
    
    -- Count women
    COUNT(*) AS Woman_Count,
    
    -- Average savings
    ROUND(AVG(monthly_savings), 2) AS Avg_Savings,
    
    -- Average lending readiness
    ROUND(AVG(lending_readiness_score), 2) AS Avg_Lending_Score,
    
    -- Average monthly income
    ROUND(AVG(total_income), 2) AS Avg_Income,
    
    -- Average debt
    ROUND(AVG(total_debt), 2) AS Avg_Debt,
    
    -- Vulnerability Index
    ROUND(AVG(Vulnerability_Index), 3) AS Avg_Vulnerability_Index,
    
    -- Percentage with savings
    ROUND(AVG(CASE WHEN monthly_savings > 0 THEN 1 ELSE 0 END) * 100, 2) AS Pct_With_Savings
    
FROM women_data
GROUP BY Medical_Expense_Level
ORDER BY Avg_Lending_Score ASC;

-- Q3: How does care burden correlate with income and business growth?
SELECT 
    -- Group by Care Burden Score (quartiles)
    CASE 
        WHEN Care_Burden_Score <= 2.5 THEN 'Low Care Burden'
        WHEN Care_Burden_Score <= 5.5 THEN 'Medium Care Burden'
        WHEN Care_Burden_Score <= 8.0 THEN 'High Care Burden'
        ELSE 'Very High Care Burden'
    END AS Care_Burden_Level,
    
    -- Count women
    COUNT(*) AS Woman_Count,
    
    -- Average income
    ROUND(AVG(total_income), 2) AS Avg_Income,
    
    -- Average business income
    ROUND(AVG(business_income), 2) AS Avg_Business_Income,
    
    -- Average monthly profit
    ROUND(AVG(avg_monthly_profit), 2) AS Avg_Profit,
    
    -- Average lending readiness
    ROUND(AVG(lending_readiness_score), 2) AS Avg_Lending_Score,
    
    -- Average Vulnerability Index
    ROUND(AVG(Vulnerability_Index), 3) AS Avg_Vulnerability_Index,
    
    -- Average savings
    ROUND(AVG(monthly_savings), 2) AS Avg_Savings,
    
    -- Percentage with business
    ROUND(AVG(CASE WHEN business_income > 0 THEN 1 ELSE 0 END) * 100, 2) AS Pct_With_Business
    
FROM women_data
GROUP BY Care_Burden_Level
ORDER BY Care_Burden_Level;


-- Q4: Does care burden reduce the likelihood of being lending ready?
SELECT 
    -- Group by Care Burden Score (quartiles)
    CASE 
        WHEN Care_Burden_Score <= 2.5 THEN 'Low Care Burden'
        WHEN Care_Burden_Score <= 5.5 THEN 'Medium Care Burden'
        WHEN Care_Burden_Score <= 8.0 THEN 'High Care Burden'
        ELSE 'Very High Care Burden'
    END AS Care_Burden_Level,
    
    -- Count women
    COUNT(*) AS Woman_Count,
    
    -- Number and percentage classified as "Lending Ready"
    SUM(CASE WHEN lending_readiness_score >= 50 THEN 1 ELSE 0 END) AS Lending_Ready_Count,
    ROUND(AVG(CASE WHEN lending_readiness_score >= 50 THEN 1 ELSE 0 END) * 100, 2) AS Pct_Lending_Ready,
    
    -- Number and percentage classified as "Not Lending Ready"
    SUM(CASE WHEN lending_readiness_score < 50 THEN 1 ELSE 0 END) AS Not_Lending_Ready_Count,
    ROUND(AVG(CASE WHEN lending_readiness_score < 50 THEN 1 ELSE 0 END) * 100, 2) AS Pct_Not_Lending_Ready,
    
    -- Average lending readiness score (for reference)
    ROUND(AVG(lending_readiness_score), 2) AS Avg_Lending_Score
    
FROM women_data
GROUP BY Care_Burden_Level
ORDER BY Care_Burden_Level;


-- Q5: Does mobile money usage and digital literacy predict higher savings and lending readiness?
SELECT 
    -- Group by mobile money usage
    mobile_money_use,
    
    -- Count women
    COUNT(*) AS Woman_Count,
    
    -- Average digital capability score
    ROUND(AVG(Digital_Capability_Score), 2) AS Avg_Digital_Score,
    
    -- Average savings
    ROUND(AVG(monthly_savings), 2) AS Avg_Savings,
    
    -- Average lending readiness
    ROUND(AVG(lending_readiness_score), 2) AS Avg_Lending_Score,
    
    -- Percentage classified as lending ready
    ROUND(AVG(CASE WHEN lending_readiness_score >= 50 THEN 1 ELSE 0 END) * 100, 2) AS Pct_Lending_Ready,
    
    -- Average income
    ROUND(AVG(total_income), 2) AS Avg_Income,
    
    -- Average Vulnerability Index
    ROUND(AVG(Vulnerability_Index), 3) AS Avg_Vulnerability_Index,
    
    -- Average care burden
    ROUND(AVG(Care_Burden_Score), 2) AS Avg_Care_Burden,
    
    -- Average internet access level (converting to numeric for comparison)
    ROUND(AVG(CASE 
        WHEN internet_access = 'Daily' THEN 3
        WHEN internet_access = 'Weekly' THEN 2
        WHEN internet_access = 'Never' THEN 1
        ELSE 0
    END), 2) AS Avg_Internet_Access_Score
    
FROM women_data
GROUP BY mobile_money_use
ORDER BY mobile_money_use DESC;


-- Q6: How does internet access frequency correlate with business income and financial literacy?
SELECT 
    -- Group by internet access frequency
    internet_access,
    
    -- Count women
    COUNT(*) AS Woman_Count,
    
    -- Average business income
    ROUND(AVG(business_income), 2) AS Avg_Business_Income,
    
    -- Average profit
    ROUND(AVG(avg_monthly_profit), 2) AS Avg_Profit,
    
    -- Average total income
    ROUND(AVG(total_income), 2) AS Avg_Total_Income,
    
    -- Average financial literacy (overall)
    ROUND(AVG(overall_financial_literacy), 2) AS Avg_Financial_Literacy,
    
    -- Average lending readiness
    ROUND(AVG(lending_readiness_score), 2) AS Avg_Lending_Score,
    
    -- Percentage lending ready
    ROUND(AVG(CASE WHEN lending_readiness_score >= 50 THEN 1 ELSE 0 END) * 100, 2) AS Pct_Lending_Ready,
    
    -- Average care burden
    ROUND(AVG(Care_Burden_Score), 2) AS Avg_Care_Burden,
    
    -- Average digital capability score
    ROUND(AVG(Digital_Capability_Score), 2) AS Avg_Digital_Score
    
FROM women_data
GROUP BY internet_access
ORDER BY 
    CASE 
        WHEN internet_access = 'Daily' THEN 1
        WHEN internet_access = 'Weekly' THEN 2
        WHEN internet_access = 'Never' THEN 3
        ELSE 4
    END;
    
    
  -- Q7 (Corrected): True Resilience Index vs Lending Readiness
WITH resilience_segments AS (
    SELECT 
        participant_id,
        lending_readiness_score,
        Vulnerability_Index,
        Care_Burden_Score,
        Digital_Capability_Score,
        total_income,
        
        -- CORRECTED Resilience Index
        -- Normalize to 0-100 scale, where 100 = best resilience
        -- Vulnerability: lower is better (invert)
        -- Care Burden: lower is better (invert)
        -- Digital Score: higher is better
        ROUND(
            (
                (100 - (Vulnerability_Index / (SELECT MAX(Vulnerability_Index) FROM women_data) * 100)) +
                (100 - (Care_Burden_Score / (SELECT MAX(Care_Burden_Score) FROM women_data) * 100)) +
                (Digital_Capability_Score / (SELECT MAX(Digital_Capability_Score) FROM women_data) * 100)
            ) / 3, 2
        ) AS Resilience_Index
    FROM women_data
)
SELECT 
    -- Group by corrected Resilience Index quartiles
    CASE 
        WHEN Resilience_Index <= 25 THEN 'Low Resilience (0-25)'
        WHEN Resilience_Index <= 50 THEN 'Medium-Low (26-50)'
        WHEN Resilience_Index <= 75 THEN 'Medium-High (51-75)'
        ELSE 'High Resilience (76-100)'
    END AS Resilience_Level,
    
    COUNT(*) AS Woman_Count,
    
    ROUND(AVG(lending_readiness_score), 2) AS Avg_Lending_Score,
    
    ROUND(AVG(CASE WHEN lending_readiness_score >= 50 THEN 1 ELSE 0 END) * 100, 2) AS Pct_Lending_Ready,
    
    ROUND(AVG(Vulnerability_Index), 3) AS Avg_Vulnerability,
    
    ROUND(AVG(Care_Burden_Score), 2) AS Avg_Care_Burden,
    
    ROUND(AVG(Digital_Capability_Score), 2) AS Avg_Digital_Score,
    
    ROUND(AVG(total_income), 2) AS Avg_Income
    
FROM resilience_segments
GROUP BY Resilience_Level
ORDER BY 
    CASE 
        WHEN Resilience_Level = 'High Resilience (76-100)' THEN 1
        WHEN Resilience_Level = 'Medium-High (51-75)' THEN 2
        WHEN Resilience_Level = 'Medium-Low (26-50)' THEN 3
        WHEN Resilience_Level = 'Low Resilience (0-25)' THEN 4
    END;


-- Q8: Does enumerator performance affect data quality (completion rates, missing values)?
-- Note: This query assumes you have enumerator_ID and completion/quality columns
-- We need to identify which columns in your data relate to enumerator performance.

-- First, let's see what columns are available in your table
SELECT COLUMN_NAME 
FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_NAME = 'women_data' 
AND (COLUMN_NAME LIKE '%enumerator%' 
     OR COLUMN_NAME LIKE '%survey%' 
     OR COLUMN_NAME LIKE '%completion%'
     OR COLUMN_NAME LIKE '%quality%'
     OR COLUMN_NAME LIKE '%response%');