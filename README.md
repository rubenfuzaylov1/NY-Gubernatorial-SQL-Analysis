# New York Gubernatorial Election Analysis (2022–2026)

## Project Overview

A comparative demographic analysis of the 2022 and 2026 New York gubernatorial elections using SQL (SQLite) and Microsoft Excel. This project examines changes in voting preferences across 12 demographic groups.


## Interactive Power BI Dashboard

(dashboard.png)

(NY%20Gubernatorial%20Analysis.pbix)


## Technical Skills Demonstrated

- Relational database design and primary keys
- Data insertion and validation
- Data filtering and sorting
- SQL self-joins
- Aggregate functions and GROUP BY
- Conditional logic using CASE WHEN
- Common Table Expressions (CTEs)
- Window functions using RANK()
- CSV data extraction
- Excel data visualization

## Dataset

The database contains 24 records across two election years and four demographic categories: age, gender, race and education.

## Key Findings

Based on the current dataset:

- Voters aged 45–64 recorded the largest Democratic margin increase, at 28 percentage points.
- College graduates shifted 22 percentage points toward Democrats.
- Hispanic voters shifted 21 percentage points toward Democrats.
- Voters aged 65 and older recorded a 4-point shift toward Republicans.

## Tools Used

SQLite, SQL, Microsoft Excel and GitHub.

## Methodology and Limitations

Electoral margins are calculated by subtracting Republican vote share from Democratic vote share. Electoral swings represent the difference between the 2026 and 2022 margins, measured in percentage points.

All 24 input records were cross-checked against the original published survey tables.

The 2022 survey was conducted by NORC, while the 2026 survey was conducted by SSRS using a revised polling methodology. Differences in sampling, survey methods and demographic definitions may affect comparability. Results represent survey-based estimates rather than individual voter transitions.

Data Sources

2022 Fox News Voter Analysis conduced by NORC — New York gubernatorial election.

2026 Fox News Voter Poll conducted by SSRS — New York gubernatorial election.
