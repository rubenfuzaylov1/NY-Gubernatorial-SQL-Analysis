-- Inspect records
SELECT * FROM election_results ORDER BY election_year, category, demographic;

-- Calculate 2026 margins
SELECT category, demographic, democratic_pct, republican_pct, democratic_pct - republican_pct AS dem_margin FROM election_results WHERE election_year = 2026 ORDER BY dem_margin DESC;

-- Compare years using self join
SELECT a.category, a.demographic,
    a.democratic_pct - a.republican_pct AS margin_2022,
    b.democratic_pct - b.republican_pct AS margin_2026,
    (b.democratic_pct - b.republican_pct) -
    (a.democratic_pct - a.republican_pct) AS swing
FROM election_results AS a
JOIN election_results AS b
    ON a.category = b.category AND a.demographic = b.demographic
WHERE a.election_year = 2022 AND b.election_year = 2026
ORDER BY swing DESC;

-- Filter racial demographics
SELECT * FROM election_results WHERE category = 'Race' ORDER BY demographic, election_year;

-- Validate record counts
SELECT election_year, category, COUNT(*) AS total_records FROM election_results GROUP BY election_year, category ORDER BY election_year, category;

-- Classify party leads
SELECT election_year, category, demographic, democratic_pct - republican_pct AS margin, CASE WHEN democratic_pct > republican_pct THEN 'Democratic' WHEN republican_pct > democratic_pct THEN 'Republican' ELSE 'Tie' END AS winning_party FROM election_results ORDER BY election_year, margin DESC;

-- Rank swings using CTE and window function
WITH demographic_swings AS (
SELECT a.category, a.demographic,
    a.democratic_pct - a.republican_pct AS margin_2022,
    b.democratic_pct - b.republican_pct AS margin_2026,
    (b.democratic_pct - b.republican_pct) -
    (a.democratic_pct - a.republican_pct) AS swing
FROM election_results AS a
JOIN election_results AS b
    ON a.category = b.category AND a.demographic = b.demographic
WHERE a.election_year = 2022 AND b.election_year = 2026
)
SELECT *, RANK() OVER (ORDER BY swing DESC) AS swing_rank FROM demographic_swings ORDER BY swing_rank, category, demographic;
