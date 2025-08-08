- Aggregate functions
-- 1. total runs per player
SELECT p.name, SUM(s.runs) AS total_runs
FROM players p 
JOIN scores s 
on p.player_id = s.player_id
GROUP BY p.name
ORDER BY total_runs DESC;



-- Group by + having
-- 2. players with batting average > 50 (avg per match)
SELECT p.name, ROUND(SUM(s.runs)/COUNT(DISTINCT s.match_id),2) AS batting_avg
FROM players p 
JOIN scores s 
on p.player_id = s.player_id
GROUP BY p.name 
HAVING batting_avg > 50;


-- joins
-- 3. total wickets by bowlers
SELECT p.name, SUM(s.wickets) AS total_wickets
FROM players p 
JOIN scores s 
on p.player_id = s.player_id
WHERE p.role IN ('Bowler','All-rounder')
GROUP BY p.name 
ORDER BY total_wickets DESC;


-- case when
-- 4. performance label
SELECT distinct(p.name), s.match_id, s.runs,
  CASE
    WHEN s.runs >= 100 THEN 'Century'
    WHEN s.runs >= 50 THEN 'Half-Century'
    ELSE 'Low Score'
  END AS performance
FROM players p 
JOIN scores s 
on p.player_id = s.player_id


-- subquery
-- 5. players who ever scored above overall average runs in any match
SELECT DISTINCT p.name
FROM players p 
JOIN scores s 
on p.player_id = s.player_id
WHERE s.runs > (SELECT AVG(runs) FROM scores);


-- window functions
-- 6. rank players by runs in each format 
SELECT p.name, m.format, s.runs,
  RANK() OVER (PARTITION BY m.format ORDER BY s.runs DESC) AS rank_in_format
FROM players p
JOIN scores s
on p.player_id = s.player_id
JOIN matches m 
on s.match_id = m.match_id