-- SQL Advent Calendar - Day 24
-- Title: New Year Goals - User Type Analysis
-- Difficulty: hard
--
-- Question:
-- As the New Year begins, the goals tracker team wants to understand how user types differ. How many completed goals does the average user have in each user_type?
--
-- As the New Year begins, the goals tracker team wants to understand how user types differ. How many completed goals does the average user have in each user_type?
--

-- Table Schema:
-- Table: user_goals
--   user_id: INT
--   user_type: VARCHAR
--   goal_id: INT
--   goal_status: VARCHAR
--

-- My Solution:

WITH completed_goals AS (
SELECT  user_type, goal_status, COUNT(goal_id) AS goals_count
  FROM user_goals
GROUP BY user_id, user_type, goal_status
  HAVING goal_status = 'Completed'
)

SELECT ROUND(AVG(goals_count),2) AS average_count, user_type
  FROM completed_goals
GROUP BY user_type;
