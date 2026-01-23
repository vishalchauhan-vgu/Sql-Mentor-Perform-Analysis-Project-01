create database users;

CREATE TABLE user_submissions (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT,
    question_id INT,
    points INT,
    submitted_at TIMESTAMP,
    username VARCHAR(50)
);


select * from user_submissions;

-- - Q.1 List all distinct users and their stats (return user_name, total_submissions, points earned)

select username, count(id) as total_submission,
sum(points) as points_earned
from user_submissions
group by username
order by total_submission desc;

-- Q.2 Calculate the daily average points for each user.
select extract(day from submitted_at) as day , 
username , avg(points) as average_points
from user_submissions
group by 1,2
order by username;

--  Q.3 Find the top 3 users with the most correct submissions for each day.

WITH daily_submission AS (
    SELECT 
        DAY(submitted_at) AS daily,
        username,
        SUM(
            CASE 
                WHEN points > 0 THEN 1 
                ELSE 0 
            END
        ) AS correct_submissions
    FROM user_submissions
    GROUP BY daily, username
),
user_rank AS (
    SELECT
        daily,
        username,
        correct_submissions,
        DENSE_RANK() OVER (
            PARTITION BY daily 
            ORDER BY correct_submissions DESC
        ) AS rnk
    FROM daily_submission
)
SELECT 
    daily,
    username,
    correct_submissions
FROM user_rank
WHERE rnk <= 3;

--  Q.4 Find the top 5 users with the highest number of incorrect submissions.
SELECT username , 
SUM(CASE WHEN points < 0 THEN 1 ELSE 0 END) AS incorrect_submission
FROM user_submissions
GROUP BY 1
ORDER BY incorrect_submission DESC LIMIT 5;

-- Q5: Find the Top 10 Performers for Each Week
SELECT *
FROM (
    SELECT 
        YEARWEEK(submitted_at, 1) AS week_no,
        username,
        SUM(points) AS total_points_earned,
        DENSE_RANK() OVER (
            PARTITION BY YEARWEEK(submitted_at, 1)
            ORDER BY SUM(points) DESC
        ) AS rnk
    FROM user_submissions
    GROUP BY YEARWEEK(submitted_at, 1), username
) t
WHERE rnk <= 10
ORDER BY week_no, rnk;


