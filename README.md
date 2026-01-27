# Sql-Mentor-Perform-Analysis-Project-01
## Objectives
* Learn how to use SQL for data analysis tasks such as aggregation, filtering, and ranking.
* Understand how to calculate and manipulate data in a real-world dataset.
* Gain hands-on experience with SQL functions like COUNT, SUM, AVG, EXTRACT(), and DENSE_RANK().
* Develop skills for performance analysis using SQL by solving different types of data problems related to user performance.

## SQL Mentor User Performance Dataset
Here are the SQL problems I solve 
_____________________________________________________________________________________
## Q1. List All Distinct Users and Their Stats
List all distinct users along with their total submissions and total points earned.
Insights:
* This analysis helps identify most active users based on submission count.
* Users with high submissions but low points may indicate trial-and-error behavior.
* Users with fewer submissions but high points reflect high efficiency and accuracy.
* Useful for understanding overall user engagement and performance distribution.
______________________________________________________________________________________
## Q2. Calculate the Daily Average Points for Each User
Query Goal:
Calculate the average points scored by each user on each day.
Insights:
* Shows daily consistency of users instead of total performance.
* Helps identify users who perform better on specific days.
* Useful to detect learning patterns or performance drops/improvements over time.
* Can be used to analyze user productivity trends on a daily basis.
______________________________________________________________________________________
## Q3. Find the Top 3 Users with the Most Correct Submissions for Each Day
Query Goal:
Find the top 3 users for each day based on correct submissions.
Insights:
* Highlights daily top performers, not just overall leaders.
* Encourages healthy competition among users on a daily level.
* Correct submissions are treated as positive performance signals.
* Useful for building daily leaderboards or rewards systems.
______________________________________________________________________________________
## Q4. Find the Top 5 Users with the Highest Number of Incorrect Submissions
Query Goal:
Identify users with the most incorrect submissions.
Insights:
* Helps spot users who may be struggling or experimenting heavily.
* Useful for targeting personalized feedback or learning support.
* High incorrect attempts may also indicate high engagement, not necessarily poor intent.
* Can be used to improve problem difficulty calibration.
______________________________________________________________________________________
## Q5. Find the Top 10 Performers for Each Week
Query Goal:
Find the top 10 users for each week based on total points.
Insights:
* Enables week-wise performance tracking.
* Identifies consistent weekly performers instead of one-time high scorers.
* Useful for weekly leaderboards, rankings, or incentives.
* Helps analyze long-term engagement trends and competitive behavior.
______________________________________________________________________________________
## Overall Project Value
* Demonstrates strong understanding of:
* Aggregation
* Window functions (DENSE_RANK)
* Date & time analysis
