# Digital Financial Inclusion: Cameroon vs Ghana

An exploratory analysis of financial inclusion, mobile money, and digital financial usage in Cameroon and Ghana using the World Bank Global Findex Database 2025.

## Project Question

How has digital financial inclusion evolved in Cameroon and Ghana from 2011 to 2024, and what do the differences reveal about potential areas of opportunity for fintech?

## Why Cameroon and Ghana?

The project initially considered Rwanda as the comparison country. However, the available Global Findex observations for Rwanda ended in 2017, while Cameroon and Ghana both had observations extending through 2024.

Ghana was therefore selected to allow a more recent and comparable analysis.

## Data

**Source:** World Bank Global Findex Database 2025

**Countries:** Cameroon and Ghana

**Period:** 2011–2024

**Key indicators:**
- Account ownership
- Bank or similar financial institution account ownership
- Mobile money account ownership
- Digital payment usage
- Mobile/internet bill payment
- Borrowing activity
- Domestic remittances
- Mobile money users reporting that mobile money meets their financial needs
- Mobile money users who would like to open a bank account

## Tools

- Microsoft Excel — data extraction, cleaning, exploratory analysis, visualization, and dashboard
- MySQL — database creation, data querying, aggregation, and analytical SQL
- Python — planned extension
- Power BI — planned extension
- 
## Dashboard Preview

![Financial Inclusion Dashboard](financial_inclusion_dashboard.png)

## Key Findings

### 1. Mobile money has become a major part of financial access

Between 2014 and 2024, mobile-money account ownership increased by approximately 53 percentage points in Cameroon and 65 percentage points in Ghana, compared with approximately 10 and 4 percentage points respectively for bank-account ownership.

### 2. Ghana maintains higher overall account ownership

Account ownership increased from approximately 15% to 61% in Cameroon and from 29% to 81% in Ghana between 2011 and 2024.

The 2024 gap between the two countries was approximately 20 percentage points.

### 3. Digital payment usage has grown substantially

By 2024, digital-payment usage reached approximately 60% in Cameroon and 80% in Ghana.

However, digital bill payment remained much lower at approximately 16% and 15%, respectively.

### 4. Mobile money and traditional banking may serve complementary needs

In 2024, most mobile-money users reported that mobile money met their financial needs: approximately 64% in Cameroon and 70% in Ghana.

At the same time, 33% of mobile-money users in Cameroon and 28% in Ghana reported that they would like to open a bank account.

This raises a further question about which financial needs mobile money does not fully address.

## Fintech Questions for Further Research

The descriptive findings raise several questions that would require additional data to answer:

- What factors explain the persistent difference in account ownership between Cameroon and Ghana?
- Do transaction costs, accessibility, convenience, infrastructure, or product functionality influence the preference for mobile money?
- Why is digital bill payment much less common than broader digital-payment activity?
- What financial needs drive mobile-money users to still seek traditional bank accounts?
- How might fintech providers address underserved needs without assuming that mobile money and traditional banking are substitutes?

These are hypotheses for further investigation rather than causal conclusions from this dataset.

## Methodological Limitations

- Some indicators are unavailable for all survey years.
- Missing observations are treated as missing values rather than zero.
- Indicators do not always use the same denominator; some apply to all adults aged 15+, while others apply to specific subgroups.
- The analysis is descriptive and does not establish causation.
- The comparison covers only Cameroon and Ghana and should not be generalized to Africa as a whole.
- Rwanda was considered initially but excluded from the final comparison because comparable observations were not available through 2024.

## Repository Contents

- `Cameroon_Ghana_Fintech_Analysis.xlsx` — Excel analysis and dashboard
- `financial_inclusion_analysis_portfolio.sql` — SQL database setup, data insertion, exploratory queries, and analytical queries

## Project Development

This project is being developed in phases.

**Completed**
- Excel data preparation and exploratory analysis
- Excel dashboard
- MySQL database and analytical queries

**Planned**
- Python-based analysis and visualization
- Interactive Power BI dashboard
- Potential expansion to additional African countries

## Source

World Bank. *Global Findex Database 2025.*

The analysis uses selected indicators from the Global Findex Database. Indicator definitions and subgroup denominators should be considered when interpreting the results.
