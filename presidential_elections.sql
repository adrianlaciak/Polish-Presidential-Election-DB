-- Create database
CREATE DATABASE Presidential_election;

-- Use database
USE Presidential_election;
GO

-- Relational data model
CREATE TABLE Voivodeship (
	id INT IDENTITY PRIMARY KEY,
	name NVARCHAR(50)
);

CREATE TABLE County (
	id INT IDENTITY PRIMARY KEY,
	name VARCHAR(50),
	voivodeship_id INT FOREIGN KEY REFERENCES Voivodeship(id)
);

CREATE TABLE Municipality (
	id INT IDENTITY PRIMARY KEY,
	name VARCHAR(50),
	county_id INT FOREIGN KEY REFERENCES County(id)
);

CREATE TABLE Commission (
	id INT IDENTITY PRIMARY KEY,
	commission_number TINYINT,
	headquarters NVARCHAR(MAX),
	precinct_type NVARCHAR(50),
	area_type NVARCHAR(50),
	municipality_id INT FOREIGN KEY REFERENCES Municipality(id)
);

ALTER TABLE Commission
ALTER COLUMN commission_number INT;

CREATE TABLE Results (
	id INT IDENTITY PRIMARY KEY,
	commission_id INT FOREIGN KEY REFERENCES Commission(id),
	ballots_received INT,
	eligible_voters INT,
	unused_ballots INT,
	ballots_issued_in_person INT,
	ballots_sent_by_mail TINYINT,
	total_ballots_issued INT,
	voters_voting_by_proxy TINYINT,
	voters_with_voting_certificate TINYINT,
	returned_envelopes_by_mail TINYINT,
	ballot_envelopes_in_ballot_box_by_mail TINYINT,
	ballots_taken_from_box INT,
	ballots_taken_from_box_by_mail TINYINT,
	invalid_ballots TINYINT,
	valid_ballots INT,
	invalid_votes TINYINT,
	invalid_votes_multiple_marks TINYINT,
	invalid_votes_no_mark TINYINT,
	invalid_votes_other TINYINT,
	total_valid_votes_for_all_candidates INT
);

ALTER TABLE Results
ALTER COLUMN invalid_votes INT;

ALTER TABLE Results
ALTER COLUMN voters_with_voting_certificate INT;

CREATE TABLE Candidates (
	id TINYINT IDENTITY PRIMARY KEY,
	name NVARCHAR(50)
);

CREATE TABLE Votes (
	id INT IDENTITY PRIMARY KEY,
	results_id INT FOREIGN KEY REFERENCES Results(id),
	candidates_id TINYINT FOREIGN KEY REFERENCES Candidates(id),
	quantity_of_votes INT
);

-- Inserting data into relational models
INSERT INTO Voivodeship (name)
	SELECT
		DISTINCT voivodeship
	FROM Raw_first_round
	WHERE voivodeship IS NOT NULL;

INSERT INTO County (name, voivodeship_id)
	SELECT
		DISTINCT r.county,
		v.id
	FROM Raw_first_round  r
	INNER JOIN Voivodeship  v
		ON r.voivodeship = v.name;

INSERT INTO Municipality (name, county_id)
	SELECT
		DISTINCT r.municipality,
		c.id
	FROM Raw_first_round  r
	INNER JOIN County  c
		ON r.county = c.name;

INSERT INTO Commission (commission_number, headquarters, precinct_type, area_type, municipality_id)
	SELECT r.commission_number,
		r.headquarters,
		r.precinct_type,
		r.area_type,
		m.id
	FROM Raw_first_round  r
	INNER JOIN Municipality  m
		ON r.municipality = m.name;

INSERT INTO Candidates (name)
VALUES
	('Artur Bartoszewicz'), 
	('Magdalena Biejat'), 
	('Grzegorz Braun'), 
	('Szymon Ho³ownia'), 
	('Marek Jakubiak'), 
	('Maciej Maciak'),
	('S³awomir Mentzen'),
	('Karol Nawrocki'),
	('Joanna Senyszyn'),
	('Krzysztof Stanowski'),
	('Rafa³ Trzaskowski'),
	('Marek Woch'),
	('Adrian Zandberg');

INSERT INTO Results (
	commission_id,
	ballots_received,
	eligible_voters,
	unused_ballots,
	ballots_issued_in_person,
	ballots_sent_by_mail,
	total_ballots_issued,
	voters_voting_by_proxy,
	voters_with_voting_certificate,
	returned_envelopes_by_mail,
	ballot_envelopes_in_ballot_box_by_mail,
	ballots_taken_from_box,
	ballots_taken_from_box_by_mail,
	invalid_ballots,
	valid_ballots,
	invalid_votes,
	invalid_votes_multiple_marks,
	invalid_votes_no_mark,
	invalid_votes_other,
	total_valid_votes_for_all_candidates)
	SELECT
		c.id,
		r.ballots_received,
		r.eligible_voters,
		r.unused_ballots,
		r.ballots_issued_in_person,
		r.ballots_sent_by_mail,
		r.total_ballots_issued,
		r.voters_voting_by_proxy,
		r.voters_with_voting_certificate,
		r.returned_envelopes_by_mail,
		r.ballot_envelopes_in_ballot_box_by_mail,
		r.ballots_taken_from_box,
		r.ballots_taken_from_box_by_mail,
		r.invalid_ballots,
		r.valid_ballots,
		r.invalid_votes,
		r.invalid_votes_multiple_marks,
		r.invalid_votes_no_mark,
		r.invalid_votes_other,
		r.total_valid_votes_for_all_candidates
	FROM Commission  c
	INNER JOIN Raw_first_round  r
		ON c.commission_number = r.commission_number
		AND c.headquarters = r.headquarters;

INSERT INTO Votes (results_id, candidates_id, quantity_of_votes)

SELECT rs.id, cand.id, rf.[Bartoszewicz_artur]
FROM Results rs
JOIN Commission cm 
    ON rs.commission_id = cm.id
JOIN Raw_first_round rf
    ON cm.commission_number = rf.commission_number
   AND cm.headquarters = rf.headquarters
JOIN Candidates cand
    ON cand.name = 'Artur Bartoszewicz'

UNION ALL
SELECT rs.id, cand.id, rf.[Biejat_Magdalena_Agnieszka]
FROM Results rs
JOIN Commission cm 
    ON rs.commission_id = cm.id
JOIN Raw_first_round rf
    ON cm.commission_number = rf.commission_number
   AND cm.headquarters = rf.headquarters
JOIN Candidates cand
    ON cand.name = 'Magdalena Biejat'

UNION ALL
SELECT rs.id, cand.id, rf.[Braun_Grzegorz_Micha³]
FROM Results rs
JOIN Commission cm 
    ON rs.commission_id = cm.id
JOIN Raw_first_round rf
    ON cm.commission_number = rf.commission_number
   AND cm.headquarters = rf.headquarters
JOIN Candidates cand
    ON cand.name = 'Grzegorz Braun'

UNION ALL
SELECT rs.id, cand.id, rf.[Ho³ownia_Szymon_Franciszek]
FROM Results rs
JOIN Commission cm 
    ON rs.commission_id = cm.id
JOIN Raw_first_round rf
    ON cm.commission_number = rf.commission_number
   AND cm.headquarters = rf.headquarters
JOIN Candidates cand
    ON cand.name = 'Szymon Ho³ownia'

UNION ALL
SELECT rs.id, cand.id, rf.[Jakubiak_Marek]
FROM Results rs
JOIN Commission cm 
    ON rs.commission_id = cm.id
JOIN Raw_first_round rf
    ON cm.commission_number = rf.commission_number
   AND cm.headquarters = rf.headquarters
JOIN Candidates cand
    ON cand.name = 'Marek Jakubiak'

UNION ALL
SELECT rs.id, cand.id, rf.[Maciak_Maciej]
FROM Results rs
JOIN Commission cm 
    ON rs.commission_id = cm.id
JOIN Raw_first_round rf
    ON cm.commission_number = rf.commission_number
   AND cm.headquarters = rf.headquarters
JOIN Candidates cand
    ON cand.name = 'Maciej Maciak'

UNION ALL
SELECT rs.id, cand.id, rf.[Mentzen_S³awomir_Jerzy]
FROM Results rs
JOIN Commission cm 
    ON rs.commission_id = cm.id
JOIN Raw_first_round rf
    ON cm.commission_number = rf.commission_number
   AND cm.headquarters = rf.headquarters
JOIN Candidates cand
    ON cand.name = 'S³awomir Mentzen'

UNION ALL
SELECT rs.id, cand.id, rf.[Nawrocki_Karol_Tadeusz]
FROM Results rs
JOIN Commission cm 
    ON rs.commission_id = cm.id
JOIN Raw_first_round rf
    ON cm.commission_number = rf.commission_number
   AND cm.headquarters = rf.headquarters
JOIN Candidates cand
    ON cand.name = 'Karol Nawrocki'

UNION ALL
SELECT rs.id, cand.id, rf.[Senyszyn_Joanna]
FROM Results rs
JOIN Commission cm 
    ON rs.commission_id = cm.id
JOIN Raw_first_round rf
    ON cm.commission_number = rf.commission_number
   AND cm.headquarters = rf.headquarters
JOIN Candidates cand
    ON cand.name = 'Joanna Senyszyn'

UNION ALL
SELECT rs.id, cand.id, rf.[Stanowski_Krzysztof_Jakub]
FROM Results rs
JOIN Commission cm 
    ON rs.commission_id = cm.id
JOIN Raw_first_round rf
    ON cm.commission_number = rf.commission_number
   AND cm.headquarters = rf.headquarters
JOIN Candidates cand
    ON cand.name = 'Krzysztof Stanowski'

UNION ALL
SELECT rs.id, cand.id, rf.[Trzaskowski_Rafa³_Kazimierz]
FROM Results rs
JOIN Commission cm 
    ON rs.commission_id = cm.id
JOIN Raw_first_round rf
    ON cm.commission_number = rf.commission_number
   AND cm.headquarters = rf.headquarters
JOIN Candidates cand
    ON cand.name = 'Rafa³ Trzaskowski'

UNION ALL
SELECT rs.id, cand.id, rf.[Woch_Marek_Marian]
FROM Results rs
JOIN Commission cm 
    ON rs.commission_id = cm.id
JOIN Raw_first_round rf
    ON cm.commission_number = rf.commission_number
   AND cm.headquarters = rf.headquarters
JOIN Candidates cand
    ON cand.name = 'Marek Woch'

UNION ALL
SELECT rs.id, cand.id, rf.[Zandberg_Adrian_Tadeusz]
FROM Results rs
JOIN Commission cm 
    ON rs.commission_id = cm.id
JOIN Raw_first_round rf
    ON cm.commission_number = rf.commission_number
   AND cm.headquarters = rf.headquarters
JOIN Candidates cand
    ON cand.name = 'Adrian Zandberg';

-- Indexes
USE Presidential_election;
GO

CREATE NONCLUSTERED INDEX IDX_County_voivodeship_id
ON County(voivodeship_id);

CREATE NONCLUSTERED INDEX IDX_Municipality_county_id
ON Municipality(county_id);

CREATE NONCLUSTERED INDEX IDX_Commission_municipality_id
ON Commission(municipality_id);

CREATE NONCLUSTERED INDEX IDX_Commission_area_type
ON Commission(area_type);

CREATE NONCLUSTERED INDEX IDX_Results_commission_id
ON Results(commission_id);

CREATE NONCLUSTERED INDEX IDX_Votes_results_id
ON Votes(results_id);

CREATE NONCLUSTERED INDEX IDX_Votes_candidates_id
ON Votes(candidates_id);

CREATE NONCLUSTERED INDEX IDX_Votes_results_candidates
ON Votes(results_id, candidates_id, quantity_of_votes);

-- Views

	-- Candidates' results in each voivodeship
	CREATE VIEW vw_VoivodeshipResults AS
	SELECT 
		voi.name AS Voivodeship,
		ca.name AS Candidate,
		CAST(SUM(vot.quantity_of_votes) * 100.0 / SUM(r.total_valid_votes_for_all_candidates) AS DECIMAL(4,2)) AS [Results]
	FROM Candidates  ca
	JOIN Votes  vot
		ON ca.id = vot.candidates_id
	JOIN Results  r
		ON vot.results_id = r.id
	JOIN Commission  com
		ON r.commission_id = com.id
	JOIN Municipality  m
		ON com.municipality_id = m.id
	JOIN County  cou
		ON m.county_id = cou.id
	JOIN Voivodeship  voi
		ON cou.voivodeship_id = voi.id
	GROUP BY
		voi.name,
		ca.name;

	-- Voter turnout per voivodeship
	CREATE VIEW vw_VoterTurnout AS
	SELECT
		voi.name AS Voivodeship,
		CAST(SUM(r.valid_ballots) * 100.0 / SUM(r.eligible_voters) AS DECIMAL(4,2)) AS [Voter turnout]
	FROM Results  r
	JOIN Commission  com
		ON r.commission_id = com.id
	JOIN Municipality  m
		ON com.municipality_id = m.id
	JOIN County  cou
		ON m.county_id = cou.id
	JOIN Voivodeship  voi
		ON cou.voivodeship_id = voi.id
	GROUP BY voi.name

-- Stored procedures
CREATE PROCEDURE VoivodeshipResults
	@Voivodeship VARCHAR(25)
AS
BEGIN
	SELECT
		voi.name AS [Voivodeship],
		ca.name AS [Candidate],
		CONVERT(VARCHAR,CAST(SUM(v.quantity_of_votes) * 100.0 / SUM(r.total_valid_votes_for_all_candidates) AS DECIMAL(4,2))) + '%' AS [Voter turnout]
	FROM Voivodeship  voi
	JOIN County  cou
		ON voi.id = cou.voivodeship_id
	JOIN Municipality  m
		ON cou.id = m.county_id
	JOIN Commission  com
		ON m.id = com.municipality_id
	JOIN Results  r
		ON com.id = r.commission_id
	JOIN Votes  v
		ON r.id = v.results_id
	JOIN Candidates  ca
		ON v.candidates_id = ca.id
	WHERE voi.name = @Voivodeship
	GROUP BY 
		voi.name,
		ca.name
	ORDER BY SUM(v.quantity_of_votes) * 100.0 / SUM(r.total_valid_votes_for_all_candidates) DESC
END;

EXEC VoivodeshipResults @Voivodeship = 'mazowieckie'

-- Average voter turnout per voivodeship
SELECT 
	v.name AS [Voivodeship],
	CAST((SUM(r.total_ballots_issued)*100.0)/SUM(r.eligible_voters) AS DECIMAL(4,2)) AS [Voter turnout]
FROM Results  r
JOIN Commission  co
	ON r.commission_id = co.id
JOIN Municipality  m
	ON co.municipality_id = m.id
JOIN County  c
	ON m.county_id = c.id
JOIN Voivodeship  v
	ON c.voivodeship_id = v.id
GROUP BY v.name
ORDER BY [Voter turnout] DESC;

--Top 3 kandydatów w ka¿dym wojewodztwie z RANK() w PARTITION BY.
-- Top 3 candidates in each voivodeship


-- Number of polling stations where a candidate exceeded 50% of votes
SELECT 
	ca.name AS [Candidate],
	COUNT(CASE
		WHEN v.quantity_of_votes * 1.0 / r.total_valid_votes_for_all_candidates > 0.5
		THEN 1
		END) AS [Number of polling stations where a candidate exceeded 50% of votes]
FROM Candidates  ca
JOIN Votes  v
	ON ca.id = v.candidates_id
JOIN Results  r
	ON v.results_id = r.id
JOIN Commission  co
	ON r.commission_id = co.id
WHERE r.total_valid_votes_for_all_candidates > 0
GROUP BY ca.name
HAVING COUNT(CASE
		WHEN v.quantity_of_votes * 1.0 / r.total_valid_votes_for_all_candidates > 0.5
		THEN 1
		END) > 0
ORDER BY [Number of polling stations where a candidate exceeded 50% of votes] DESC;

-- Comparison of results in urban vs rural areas
SELECT
	ca.name AS [Candidate],
	SUM(v.quantity_of_votes) AS [Quantity of votes],
	SUM(CASE WHEN co.area_type IN ('miasto', 'dzielnica w m.st. Warszawa') THEN v.quantity_of_votes ELSE 0 END) AS [Urban],
	SUM(CASE WHEN co.area_type = 'wieœ' THEN v.quantity_of_votes ELSE 0 END) AS [Rural],
	SUM(CASE WHEN co.area_type NOT IN ('miasto', 'dzielnica w m.st. Warszawa', 'wieœ') THEN v.quantity_of_votes ELSE 0 END) AS [Other]
FROM Candidates  ca
JOIN Votes  v
	ON ca.id = v.candidates_id
JOIN Results  r
	ON v.results_id = r.id
JOIN Commission  co
	ON r.commission_id = co.id
GROUP BY ca.name
ORDER BY [Quantity of votes] DESC;

-- Counties where candidate X won but voter turnout was below the national average
WITH NationalTurnout AS (
	SELECT
		SUM(r.total_valid_votes_for_all_candidates) * 100.0 / SUM(r.eligible_voters) AS NationalTurnout
	FROM Results  r
),
CountyTurnout AS (
	SELECT 
		cou.name AS County,
		SUM(r.total_valid_votes_for_all_candidates) * 100.0 / SUM(r.eligible_voters) AS CountyTurnout
	FROM Results  r
	JOIN Commission  com
		ON r.commission_id = com.id
	JOIN Municipality  m
		ON com.municipality_id = m.id
	JOIN County  cou
		ON m.county_id = cou.id
	GROUP BY cou.name
),
CountyWinner AS (
	SELECT 
		ca.name AS Candidate,
		cou.name AS County,
		SUM(vot.quantity_of_votes) AS QuantityOfVotes,
		RANK() OVER (PARTITION BY cou.id ORDER BY SUM(vot.quantity_of_votes) DESC) AS rnk
	FROM Candidates  ca
	JOIN Votes  vot
		ON ca.id = vot.candidates_id
	JOIN Results  r
		ON vot.results_id = r.id
	JOIN Commission  com
		ON r.commission_id = com.id
	JOIN Municipality  m 
		ON com.municipality_id = m.id
	JOIN County  cou
		ON m.county_id = cou.id
	GROUP BY 
		ca.name,
		cou.name,
		cou.id
)
SELECT
	cw.Candidate AS [Candidate],
	COUNT(ct.County) AS [Counties where candidate won but county turnout was lower than national turnout]
FROM CountyWinner  cw
JOIN CountyTurnout  ct 
	ON cw.County = ct.County
CROSS JOIN NationalTurnout  nt
WHERE cw.rnk = 1
	AND 
	ct.CountyTurnout < nt.NationalTurnout
GROUP BY cw.Candidate
ORDER BY [Counties where candidate won but county turnout was lower than national turnout] DESC;

--Wyniki kandydatów w komisjach, gdzie g³osowa³o wiêcej ni¿ 1000 osób.
SELECT 
	c.name AS [Candidate],
	CONVERT(VARCHAR,CAST(SUM(v.quantity_of_votes) * 100.0 / SUM(r.total_valid_votes_for_all_candidates) AS DECIMAL(4,2))) + '%' AS [Results in commisions with over 1000 voters]
FROM Candidates  c
JOIN Votes  v
	ON c.id = v.candidates_id
JOIN Results  r
	ON v.results_id = r.id
WHERE r.valid_ballots > 1000
GROUP BY c.name
ORDER BY SUM(v.quantity_of_votes) * 100.0 / SUM(r.total_valid_votes_for_all_candidates) DESC;

-- Standart deviation of candidate support within voivodeship
SELECT
	ca.name AS [Candidate],
	voi.name AS [Voivodeship],
	CAST(STDEV(vot.quantity_of_votes * 1.0 / r.total_valid_votes_for_all_candidates) AS DECIMAL(5,4)) AS [STDEV],
	CAST(VAR(vot.quantity_of_votes * 1.0 / r.total_valid_votes_for_all_candidates) AS DECIMAL(5,4)) AS [VAR]
FROM Candidates  ca
JOIN Votes  vot
	ON ca.id = vot.candidates_id
JOIN Results  r
	ON vot.results_id = r.id
JOIN Commission  com
	ON r.commission_id = com.id
JOIN Municipality  m
	ON com.municipality_id = m.id
JOIN County  cou
	ON m.county_id = cou.id
JOIN Voivodeship  voi
	ON cou.voivodeship_id = voi.id
WHERE r.total_valid_votes_for_all_candidates > 0
GROUP BY 
	ca.name,
	voi.name
ORDER BY 
	ca.name,
	voi.name;
	
-- Ranking of counties by number of invalid votes
SELECT
	cou.name AS [County],
	SUM(r.invalid_votes) AS [Invalid votes],
	CAST(SUM(r.invalid_votes) * 1.0 / SUM(r.valid_ballots) AS DECIMAL(5,4)) AS [% of invalid votes]
FROM County  cou
JOIN Municipality  m
	ON cou.id = m.county_id
JOIN Commission  com
	ON m.id = com.municipality_id
JOIN Results  r
	ON com.id = r.commission_id
GROUP BY cou.name
HAVING SUM(r.invalid_votes) > 100
ORDER BY 
	[% of invalid votes] DESC,
	[Invalid votes] DESC;

-- Share of invalid votes in urban and rural areas
SELECT
	CASE
		WHEN c.area_type IN ('miasto', 'dzielnica w m.st. Warszawa') THEN 'Urban'
		WHEN c.area_type = 'wieœ' THEN 'Rural'
		ELSE 'Urban / Rural'
	END AS [Area type],
	SUM(r.invalid_votes) AS [Sum of invalid votes],
	CAST(SUM(r.invalid_votes) * 100.0 / SUM(r.ballots_taken_from_box) AS DECIMAL(4,2)) AS [% of invalid votes]
FROM Results  r
JOIN Commission  c
	ON r.commission_id = c.id
GROUP BY 
	CASE
		WHEN c.area_type IN ('miasto', 'dzielnica w m.st. Warszawa') THEN 'Urban'
		WHEN c.area_type = 'wieœ' THEN 'Rural'
		ELSE 'Urban / Rural'
	END
ORDER BY 
	[% of invalid votes] DESC,
	[Sum of invalid votes] DESC;

-- Top 5 voivodeship with the highest number of voters by proxy
SELECT 
	v.name AS [Voivodeship],
	SUM(r.voters_voting_by_proxy) AS [Voters voting by proxy]
FROM Results  r
JOIN Commission  c
	ON r.commission_id = c.id
JOIN Municipality  m
	ON c.municipality_id = m.id
JOIN County  co
	ON m.county_id = co.id
JOIN Voivodeship  v
	ON co.voivodeship_id = v.id
GROUP BY v.name
ORDER BY [Voters voting by proxy] DESC;

-- Percentage of votes cast by mail in each voivodeship
SELECT
	v.name AS [Voivodeship],
	SUM(r.returned_envelopes_by_mail) AS [Voters by mail],
	CAST(SUM(r.returned_envelopes_by_mail) * 100.0 / SUM(r.ballots_taken_from_box) AS DECIMAL(4,2)) AS [% of voters by mail]
FROM Results  r
JOIN Commission  c
	ON r.commission_id = c.id
JOIN Municipality  m
	ON c.municipality_id = m.id
JOIN County  co
	ON m.county_id = co.id
JOIN Voivodeship  v
	ON co.voivodeship_id = v.id
GROUP BY v.name
ORDER BY 
	[% of voters by mail] DESC,
	[Voters by mail] DESC;

-- Candidate who most frequently came in 2nd place in polling stations
WITH ranking AS
	(SELECT
		ca.name AS [Candidate],
		co.id,
		v.quantity_of_votes,
		RANK() OVER(PARTITION BY co.id ORDER BY v.quantity_of_votes DESC) AS Position
	FROM Candidates  ca
	JOIN Votes  v
		ON ca.id = v.candidates_id
	JOIN Results  r
		ON v.results_id = r.id
	JOIN Commission  co
		ON r.commission_id = co.id
)
SELECT
	[Candidate],
	COUNT(*) AS [Number of times being in 2nd place]
FROM ranking
WHERE Position = 2
GROUP BY [Candidate]
ORDER BY [Number of times being in 2nd place] DESC;

-- List of polling stations with the most evenly distributed votes
SELECT
	r.commission_id AS [Commission],
	SUM(r.valid_ballots) AS [Valid ballots],
	MAX(v.quantity_of_votes) - MIN(v.quantity_of_votes) AS [Difference between first and last place]
FROM Results  r
JOIN Votes  v
	ON r.id = v.results_id
JOIN Commission  co
	ON r.commission_id = co.id
JOIN Candidates  ca
	ON v.candidates_id = ca.id
GROUP BY r.commission_id
HAVING SUM(r.valid_ballots) > 0
ORDER BY
	[Difference between first and last place],
	[Valid ballots] DESC;

-- Average voter turnout in rural and urban polling stations
SELECT
	CASE
		WHEN c.area_type IN ('miasto', 'dzielnica w m.st. Warszawa') THEN 'Urban'
		WHEN c.area_type = 'wieœ' THEN 'Rural'
		ELSE 'Urban / Rural'
	END AS [Area type],
	CAST(SUM(r.total_ballots_issued) * 100.0 / SUM(r.eligible_voters) AS DECIMAL(4,2)) AS [Voter turnout]
FROM Commission  c
JOIN Results  r
	ON c.id = r.commission_id
GROUP BY
	CASE
			WHEN c.area_type IN ('miasto', 'dzielnica w m.st. Warszawa') THEN 'Urban'
			WHEN c.area_type = 'wieœ' THEN 'Rural'
			ELSE 'Urban / Rural'
		END
ORDER BY [Voter turnout] DESC;
