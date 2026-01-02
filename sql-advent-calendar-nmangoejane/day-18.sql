-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

WITH first_ranking AS (
  
SELECT quiz_date, subject, score,
RANK() OVER ( PARTITION BY subject ORDER BY quiz_date)
  AS first_ranked
FROM daily_quiz_scores
  
  )
,
  last_ranking AS (
  
SELECT quiz_date, subject, score,
RANK() OVER ( PARTITION BY subject ORDER BY quiz_date DESC)
  AS last_ranked
FROM daily_quiz_scores)
  
SELECT quiz_date, subject, score
  FROM first_ranking
WHERE first_ranked = 1
UNION ALL
SELECT quiz_date, subject, score
  FROM last_ranking
WHERE last_ranked = 1
ORDER BY subject;
