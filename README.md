# 📊 FemDigiNomics Portfolio Project
### End-to-End Data Analytics Pipeline for Women's Financial Inclusion

**Data Pipeline:** Excel → Python → MySQL → Power BI

---

## 📋 Project Overview

This portfolio project demonstrates a complete end-to-end data analytics pipeline developed for the **FemDigiNomics Women's Financial Inclusion Program**.

The project investigates how **health shocks**, **unpaid care work**, and **digital inclusion** influence women's financial resilience and lending readiness in Kenya.

Traditional credit scoring models often overlook structural barriers faced by women. This project develops new composite indicators that better capture women's financial realities and demonstrates how data analytics can support evidence-based lending decisions.

---

# 📊 Power BI Dashboard

## Dashboard Page 1 – Executive Overview

![Dashboard Page 1](FEMI%20final%201.PNG)

---

## Dashboard Page 2 – Research Insights

![Dashboard Page 2](femi%20final%202.PNG)

---

## Dashboard Page 3 – Geographic & Digital Inclusion Analysis

![Dashboard Page 3](femi%20final%203.PNG)

---

# 🎯 Research Framework

## Problem Statement

Despite growing efforts to improve financial inclusion across Africa, many low-income women continue to face barriers to accessing affordable financial services, expanding businesses, and building financial resilience.

Conventional lending models fail to account for:

- Unpaid care work
- Health-related financial shocks
- Informal income
- Digital exclusion

As a result, many women are incorrectly classified as high-risk borrowers.

---

## Research Objective

To identify the major drivers of financial exclusion among low-income women by quantifying the impact of health shocks, unpaid care work, and digital access on lending readiness.

---

# ❓Research Questions

## Theme 1 — Health Shocks & Financial Vulnerability

### RQ1
To what extent do health shocks influence women's debt-to-income ratio and lending readiness?

**Finding**

Health shocks increase financial vulnerability primarily through higher debt burdens and reduced income rather than directly lowering lending readiness.

---

### RQ2

How do medical expenditures affect savings behaviour and access to credit?

**Finding**

Women experiencing high medical expenses recorded:

- 72% higher vulnerability
- Lower lending readiness
- Similar savings behaviour, indicating savings are treated as a survival mechanism.

---

## Theme 2 — Care Burden

### RQ3

How does unpaid care work influence income and business performance?

**Finding**

Women with very high care burdens experienced:

- 44% lower income
- 31% lower business profit
- 20% lower lending readiness

---

### RQ4

Are women with higher care burdens less likely to become lending ready?

**Finding**

Women with very high care burdens were **58% less likely** to be classified as lending ready.

---

## Theme 3 — Digital Inclusion

### RQ5

Does digital financial inclusion improve savings and lending readiness?

**Finding**

Mobile money users earned more income but showed little improvement in savings behaviour or lending readiness.

---

### RQ6

Does internet accessibility improve business performance?

**Finding**

Daily internet users recorded:

- 13.5% higher income
- 20% higher profits
- 29% higher financial literacy

---

## Theme 4 — Women's Financial Resilience Index

### RQ7

Can a multidimensional resilience index outperform household income?

**Finding**

Highly resilient women were **4.4 times more likely** to be lending ready than women with low resilience.

---

# 🧪 Research Hypotheses

| Hypothesis | Status |
|------------|--------|
| Health shocks reduce lending readiness | ✅ Supported |
| Higher care burden reduces lending readiness | ✅ Supported |
| Digital inclusion improves savings and lending readiness | ⚠️ Partially Supported |
| Vulnerability Index predicts lending readiness better than income | ✅ Supported |
| Digital Capability improves business income and literacy | ✅ Supported |

---

# ⚙️ Data Pipeline

```
Excel / CSV
      │
      ▼
Python (Pandas)
      │
      ▼
Feature Engineering
      │
      ▼
MySQL
      │
      ▼
Power BI Dashboard
```

---

# 🛠 Project Workflow

- Load raw survey data
- Profile variables
- Handle missing values
- Remove impossible values
- Standardize categorical variables
- Engineer composite indices
- Export clean data to MySQL
- Perform SQL analysis
- Develop Power BI dashboard

---

# 📈 Feature Engineering

## Vulnerability Index

Measures financial vulnerability using:

- Debt
- Income
- Health shocks

---

## Care Burden Score

Measures unpaid care work using:

- Children under five
- Elderly dependents
- Weekly caregiving hours

---

## Digital Capability Score

Measures digital inclusion using:

- Mobile money use
- Digital literacy score

---

# 📊 SQL Analysis

| Query | Analysis |
|--------|----------|
| Q1 | Health shocks vs vulnerability |
| Q2 | Medical expenditure analysis |
| Q3 | Care burden vs income |
| Q4 | Care burden vs lending readiness |
| Q5 | Mobile money analysis |
| Q6 | Internet access analysis |
| Q7 | Women's resilience index |
| Q8 | Enumerator quality assessment |

---

# 🗂 Repository Structure

```
FemDigiNomics/

│
├── FemDigiNomics.ipynb
├── femisql.sql
├── Femi dashboard.pbix
├── README.md
├── FEMI final 1.PNG
├── femi final 2.PNG
└── femi final 3.PNG
```

---

# 🖥 Technologies Used

- Python
- Pandas
- NumPy
- MySQL
- SQL
- Power BI
- Excel
- Git
- GitHub

---

# 🚀 How to Run

1. Clone the repository.

```
git clone <repository-url>
```

2. Open the notebook.

```
FemDigiNomics.ipynb
```

3. Execute all cells.

4. Run the SQL queries.

```
femisql.sql
```

5. Open the Power BI dashboard.

```
Femi dashboard.pbix
```

---

# 📌 Key Outcomes

✅ Built a complete end-to-end data analytics pipeline.

✅ Engineered three composite indices to measure women's financial vulnerability.

✅ Answered seven research questions using Python, SQL, and Power BI.

✅ Designed an interactive Power BI dashboard for evidence-based decision-making.

---

# 👤 Author

**Rodgers Oyondi Bosire**

Bachelor of Science in Statistics

Python • SQL • Power BI • Excel • Data Analytics

GitHub Portfolio Project