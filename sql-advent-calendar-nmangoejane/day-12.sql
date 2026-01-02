-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

WITH daily_messages_count AS (
  SELECT 
        DATE_TRUNC('day', m.sent_at) AS active_day,
        u.user_name AS user_name,
        COUNT(*) AS daily_count
  FROM npn_users u
INNER JOIN npn_messages m
ON u.user_id = m.sender_id
GROUP BY 
  u.user_name,
  active_day
),

  RankedDailyCounts AS (
  SELECT
  active_day,
    user_name,
    daily_count,
    DENSE_RANK() OVER (
        PARTITION BY active_day
        ORDER BY daily_count DESC
    ) AS daily_rank
  
FROM
    daily_messages_count
ORDER BY
    user_name,
    daily_rank
  )
  
SELECT
    active_day,
    user_name,
    daily_count,
    daily_rank
FROM
    RankedDailyCounts
WHERE
    daily_rank = 1
ORDER BY
    active_day DESC,
    daily_count DESC;
