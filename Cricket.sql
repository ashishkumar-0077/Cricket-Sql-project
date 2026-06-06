CREATE DATABASE Cricket_project;

USE Cricket_project;

SELECT * FROM cricket_data1 LIMIT 10;

UPDATE cricket_data1
SET start_date = STR_TO_DATE(start_date, '%d-%m-%Y');

UPDATE cricket_data1
SET end_date = STR_TO_DATE(end_date, '%d-%m-%Y');

UPDATE cricket_data1
SET start_date = LEFT(start_date, 10);

UPDATE cricket_data1
SET end_date = LEFT(end_date, 10);

ALTER TABLE cricket_data1
MODIFY start_date DATE;

ALTER TABLE cricket_data1
MODIFY end_date DATE;

-- Q1: Total matches played
SELECT COUNT(*) AS total_matches
FROM cricket_data1;

-- Q2: हर season में कितने matches हुए?
SELECT season, COUNT(*) AS total_matches
FROM cricket_data1
GROUP BY season;

-- Q3: सबसे ज्यादा match जीतने वाली टीम
SELECT winner, COUNT(*) AS wins
FROM cricket_data1
GROUP BY winner
ORDER BY wins DESC
LIMIT 1;

-- Q4: Top 5 winning teams
SELECT winner, COUNT(*) AS wins
FROM cricket_data1
GROUP BY winner
ORDER BY wins DESC
LIMIT 5;

-- Q5: Toss जीतिर match जीतने वाली टीम कितनी बार?
SELECT COUNT(*) AS toss_wins_match_wins
FROM cricket_data1
WHERE toss_won = winner;

-- Q6: Toss जीतिर batting vs bowling decision analysis
SELECT decision, COUNT(*) AS total
FROM cricket_data1
GROUP BY decision;

-- Q7: Highest score (1st inning)
SELECT MAX(first_inning_score) AS highest_score
FROM cricket_data1;

-- Q8: Lowest score (1st inning)
SELECT MIN(first_inning_score) AS lowest_score
FROM cricket_data1;

-- Q9: Highest run chase (2nd inning)
SELECT MAX(second_inning_score) AS highest_score_chase
FROM cricket_data1;

-- Q10: Player of the match सबसे ज्यादा बार किसे ममला?
SELECT pom, COUNT(*) AS awards
FROM cricket_data1
GROUP BY pom
ORDER BY awards DESC
LIMIT 1;

-- Q11: Top 5 Player of the Match
SELECT pom, COUNT(*) AS awards
FROM cricket_data1
GROUP BY pom
ORDER BY awards DESC
LIMIT 5;

-- Q12: Home team vs Away team performance
SELECT home_team, COUNT(*) AS home_matches
FROM cricket_data1
GROUP BY home_team;

SELECT away_team, COUNT(*) AS away_matches
FROM cricket_data1
GROUP BY away_team;

-- Q13: िौन सा venue सबसे ज्यादा matches host िरता है?
SELECT venue_name , COUNT(*) AS matches
FROM cricket_data1
GROUP BY venue_name
ORDER BY matches DESC
LIMIT 5;

-- Q14: Matches where team won by chasing
SELECT COUNT(*) AS win_matches
FROM cricket_data1
WHERE second_inning_score > first_inning_score;

-- Q15: Matches where team defended score
SELECT COUNT(*) AS defend_matches
FROM cricket_data1
WHERE second_inning_score < first_inning_score;

-- Q16: हर season िा winner count
SELECT season, winner , COUNT(*) AS wins
FROM cricket_data1
GROUP BY season, winner
ORDER BY season,wins DESC;

-- Q17: सबसे ज्यादा toss जीतने वाली team
SELECT toss_won, COUNT(*) AS toss_win
FROM cricket_data1
GROUP BY toss_won
ORDER BY toss_win DESC
LIMIT 1;

-- Q18: Avg score per match
SELECT AVG(first_inning_score) AS score_fist,
AVG(second_inning_score) AS second_score
FROM cricket_data1;

-- Q19: Close matches (difference < 10 runs)
SELECT * FROM cricket_data1
WHERE ABS(first_inning_score-second_inning_score) <10
LIMIT 10;

-- Q20: Team-wise win percentage
SELECT winner, COUNT(*)*100.0/(SELECT COUNT(*) FROM cricket_data1) AS win_per
FROM cricket_data1
GROUP BY winner
ORDER BY win_per DESC;