-- SQL Advent Calendar - Day 15
-- Title: The Grinch's Mischief Tracker
-- Difficulty: hard
--
-- Question:
-- The Grinch is tracking his daily mischief scores to see how his behavior changes over time. Can you find how many points his score increased or decreased each day compared to the previous day?
--
-- The Grinch is tracking his daily mischief scores to see how his behavior changes over time. Can you find how many points his score increased or decreased each day compared to the previous day?
--

-- Table Schema:
-- Table: grinch_mischief_log
--   log_date: DATE
--   mischief_score: INTEGER
--

-- My Solution:

WITH points_increase AS(
SELECT  log_date,
  mischief_score,
  LAG(mischief_score) OVER (
        ORDER BY log_date
    ) as previous_points,
    mischief_score - LAG(mischief_score) OVER (
        ORDER BY log_date
    ) as increase_points
FROM grinch_mischief_log
  ),
points_decrease AS(
SELECT  log_date,
  mischief_score,
    LEAD(mischief_score) OVER (
        ORDER BY log_date
    ) as next_points,
    LEAD(mischief_score) OVER (
        ORDER BY log_date
    ) - mischief_score as decrease_points
FROM grinch_mischief_log 
  )

SELECT i.log_date,
  i.increase_points,
  d.decrease_points
FROM points_increase i
JOIN points_decrease d
ON i.log_date = d.log_date;
