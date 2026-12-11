-- Run in a new SQLite database.
-- Sources: Fox News Voter Analysis 2022 NY Governor, pp. 1,2,3,6; 2026 Fox News Voter Poll NY Governor, pp. 2,4,7.
CREATE TABLE election_results (
    election_year INTEGER,
    category TEXT,
    demographic TEXT,
    electorate_pct REAL,
    democratic_pct REAL,
    republican_pct REAL,
    PRIMARY KEY (election_year, category, demographic)
);

INSERT INTO election_results VALUES
(2022, 'Age', '18-29', 11.0, 61.0, 38.0),
(2022, 'Age', '30-44', 23.0, 59.0, 40.0),
(2022, 'Age', '45-64', 35.0, 44.0, 55.0),
(2022, 'Age', '65+', 30.0, 55.0, 45.0),
(2022, 'Education', 'College graduate', 47.0, 58.0, 42.0),
(2022, 'Education', 'No college degree', 53.0, 48.0, 51.0),
(2022, 'Gender', 'Female', 52.0, 56.0, 44.0),
(2022, 'Gender', 'Male', 48.0, 49.0, 50.0),
(2022, 'Race', 'Black', 11.0, 82.0, 17.0),
(2022, 'Race', 'Hispanic', 11.0, 64.0, 35.0),
(2022, 'Race', 'Other', 8.0, 58.0, 41.0),
(2022, 'Race', 'White', 69.0, 46.0, 54.0),
(2026, 'Age', '18-29', 10.0, 70.0, 29.0),
(2026, 'Age', '30-44', 22.0, 68.0, 32.0),
(2026, 'Age', '45-64', 34.0, 58.0, 41.0),
(2026, 'Age', '65+', 34.0, 53.0, 47.0),
(2026, 'Education', 'College graduate', 54.0, 69.0, 31.0),
(2026, 'Education', 'No college degree', 46.0, 49.0, 50.0),
(2026, 'Gender', 'Female', 53.0, 65.0, 35.0),
(2026, 'Gender', 'Male', 46.0, 54.0, 46.0),
(2026, 'Race', 'Black', 9.0, 91.0, 8.0),
(2026, 'Race', 'Hispanic', 9.0, 75.0, 25.0),
(2026, 'Race', 'Other', 9.0, 70.0, 29.0),
(2026, 'Race', 'White', 74.0, 53.0, 47.0);
