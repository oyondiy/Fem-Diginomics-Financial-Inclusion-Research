FemDigiNomics Portfolio Project
Data Pipeline: Excel → Python → SQL → Power BI
📋 Project Overview
This portfolio project demonstrates a complete end-to-end data pipeline for the FemDigiNomics Women's Financial Inclusion Program. The project addresses a critical gap in traditional credit scoring models that often overlook the impact of care responsibilities, health shocks, and digital access on women's financial resilience.

The Core Problem: Conventional financial assessment models fail to capture the complex realities of women's lives, including unpaid care work, health-related financial burdens, informal economic activities, and limited digital access. This leads to financial products and lending decisions that inadequately address women's needs.

🎯 Research Framework
1. The Problem Statement
Despite increasing efforts to promote financial inclusion across Africa, many low-income women continue to face barriers to accessing affordable financial services, expanding their enterprises, and achieving economic resilience. There is a significant shortage of community-generated, gender-responsive data that accurately reflects women's lived experiences, resulting in financial products, lending decisions, and public policies that inadequately address women's needs.

2. Core Research Objective
To identify the key drivers of financial exclusion among low-income women in Kenya by quantifying the impact of health shocks, care burdens, and digital access on lending readiness, and to propose evidence-based recommendations for the FemDigiNomics Women's Financial Inclusion and Lending Readiness Scorecard.

3. Research Questions & Key Findings
Theme 1: The Invisible Economy – Health Shocks and Financial Vulnerability
RQ1: To what extent do health shocks influence women's debt-to-income ratio and lending readiness?

Key Finding: Health shocks do not dramatically lower lending readiness scores on their own, but they compound financial vulnerability through lower income, higher care burdens, and increased debt-to-income strain. The Vulnerability Index — combining debt, income, and health — better captures the full financial reality of women.

RQ2: How do household medical expenditures affect women's savings behaviour and access to credit?

Key Finding: Healthcare costs affect 64% of women, and those with high medical expenses have a 72% higher vulnerability index and 4.8% lower lending readiness. Savings rates remain high across all groups — suggesting that women prioritize savings as a survival strategy, even when facing medical burdens.

Theme 2: The Care Penalty – Unpaid Care Work and Economic Exclusion
RQ3: How does the burden of unpaid care work influence household income and business performance?

Key Finding: Care burden creates a devastating economic penalty. Women with very high care burdens earn 44% less, have 31% lower business profits, and have 20% lower lending readiness than women with low care burdens.

RQ4: Are women with higher unpaid care burdens less likely to be classified as lending ready?

Key Finding: Women with very high care burdens are 58% less likely to be classified as 'lending ready' than women with low care burdens. This is not because they are bad borrowers — it is because conventional lending models ignore the economic value of care work.

Theme 3: Digital Divide – Digital Inclusion and Financial Empowerment
RQ5: Does digital financial inclusion predict higher savings behaviour and lending readiness?

Key Finding: Women with mobile money earn 12% more, but their savings and lending readiness are unchanged from non-users. Access to digital financial services does not automatically lead to financial inclusion — products must be designed for women's actual economic lives.

RQ6: How does internet accessibility influence business income and financial literacy?

Key Finding: Women with daily internet access earn 13.5% more, have 20% higher profits, and have 29% higher financial literacy than those without access. However, this does not translate into higher lending readiness — revealing a critical gap between digital literacy and creditworthiness.

Theme 4: Women's Financial Resilience Index
RQ7: Can a multidimensional Women's Financial Resilience Index better predict lending readiness than household income alone?

Key Finding: Women with high resilience are 4.4 times more likely to be classified as lending ready than women with low resilience (57.43% vs 12.94%). The index outperforms income alone as a predictor of creditworthiness because it captures structural barriers that conventional models ignore.

🧪 Research Hypotheses
Hypothesis	Statement	Status
H₁	Women who experience health-related financial shocks will have significantly lower lending readiness scores	✅ Supported
H₂	Women with higher Care Burden Scores are significantly more likely to be classified as Not Lending Ready, irrespective of household income	✅ Supported
H₃	Women with higher levels of digital financial inclusion will exhibit significantly higher savings and lending readiness scores	❌ Partially Supported (higher income, but not savings/readiness)
H₄	The Women's Financial Vulnerability Index will be a stronger predictor of lending readiness than household income alone	✅ Supported
H₅	The Digital Capability Score will be positively associated with business income and overall financial literacy	✅ Supported
🛠️ Technical Implementation
Data Pipeline Architecture
text
Excel/CSV → Python (Pandas) → MySQL → Power BI
Pipeline Steps
📥 Data Loading – Import Master_Analytical_Table.csv (5,000 women respondents)

🔍 Data Profiling – Identify data types, missing values, and duplicates

🧹 Data Cleaning – Handle impossible values (-5), standardize text fields, fix typos

🔢 Feature Engineering – Create composite indices:

Vulnerability Index – Debt/Income ratio adjusted for health shocks

Care Burden Score – Quantifies unpaid care responsibilities

Digital Capability Score – Combines mobile money use + digital literacy

💾 Export to MySQL – Clean data stored in fem_diginomics.women_data

📊 SQL Analysis – 8 analytical queries addressing all research questions

📈 Power BI – Visual dashboard (not included in this repo)

📁 Repository Structure
text
FemDigiNomics/
├── FemDigiNomics.ipynb          # Complete Python data pipeline
├── femisql.sql                   # Analytical SQL queries
├── README.md                     # This file
└── requirements.txt             # Python dependencies
🗄️ Key Variables
Primary Outcome Variable
lending_readiness_score – Composite score (0-150) indicating creditworthiness

Engineered Composite Indices
Index	Components	Interpretation
Vulnerability_Index	total_debt / total_income (×1.5 if health shock)	Higher = more financially vulnerable
Care_Burden_Score	(children_under5 × 2) + (elderly_dependents × 1.5) + (caregiving_hours / 8)	Higher = greater care burden
Digital_Capability_Score	mobile_money_use (5 if Yes) + digital_literacy_score	Higher = digitally empowered
Key Predictor Variables
Health: chronic_illness, lost_income_due_to_illness, household_medical_expenses

Care: children_under5, elderly_dependents, caregiving_hours_week

Digital: mobile_money_use, internet_access, digital_literacy_score

📊 SQL Queries Summary
Query	Focus	Key Insight
Q1	Health shocks vs vulnerability/lending	Health shocks compound debt and care burdens
Q2	Medical expenditure impact	High medical costs = 72% higher vulnerability
Q3	Care burden vs income/business	Very high care burden = 44% lower income
Q4	Care burden vs lending readiness	58% less likely to be lending ready
Q5	Mobile money vs savings/readiness	Higher income but no savings/readiness improvement
Q6	Internet access vs business/literacy	Daily internet = 13.5% higher income
Q7	Resilience Index vs lending	High resilience = 4.4× more likely lending ready
Q8	Enumerator quality check	Framework for data quality monitoring