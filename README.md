# Polish Presidential Election Database

This repository contains a relational database model and SQL scripts designed to analyze the results of the Polish presidential election. It includes data ingestion, relational modeling, views, indexes, and stored procedures to explore voter turnout, candidate performance, and various election statistics.

## Database Structure

The database consists of the following main tables:

- **Voivodeship** – List of Polish voivodeships (regions)
- **County** – Administrative counties within voivodeships
- **Municipality** – Municipalities within counties
- **Commission** – Voting commissions / polling stations
- **Results** – Voting results per commission
- **Candidates** – List of candidates
- **Votes** – Number of votes each candidate received per commission

## Features

- Create and populate relational tables from raw election data.
- Indexes for efficient queries.
- Views for candidate results and voter turnout per voivodeship.
- Stored procedures to query results for a given voivodeship.
- SQL queries for:
  - Top 3 candidates per voivodeship
  - Number of polling stations where candidates received >50% of votes
  - Comparison of urban vs rural votes
  - Counties won by a candidate with turnout below national average
  - Candidate results in commissions with more than 1000 voters
  - Standard deviation of candidate support
  - Ranking of counties by invalid votes
  - Share of invalid votes in urban and rural areas
  - Top 5 voivodeships with highest number of proxy voters
  - Mail-in voting statistics
  - Candidates frequently finishing 2nd
  - Commissions with the most evenly distributed votes
  - Average turnout in urban and rural polling stations

