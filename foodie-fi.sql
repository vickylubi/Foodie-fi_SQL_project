--How many customers has Foodie-Fi ever had? Answer: 1000
SELECT COUNT (DISTINCT customer_id)
FROM subscriptions;

--What is the monthly distribution of trial plan start_date values for our dataset - use the start of the month as the group by value
SELECT
	DATE_TRUNC ('month',start_date) AS start_month,
	COUNT (*) AS number_of_trials 
FROM subscriptions
WHERE plan_id = 0
GROUP BY start_month
ORDER BY start_month;

--What plan start_date values occur after the year 2020 for our dataset? Show the breakdown by count of events for each plan_name
SELECT 
		p.plan_name,
        COUNT (*) AS event_count
FROM subscriptions AS s 
JOIN plans AS p
ON s.plan_id = p.plan_id
WHERE s.start_date >'2020-12-31'
GROUP BY p.plan_name
ORDER BY p.plan_name;

--What is the customer count and percentage of customers who have churned rounded to 1 decimal place?
WITH churned_customers AS (
	SELECT COUNT (DISTINCT customer_id) AS churned
	FROM subscriptions
	WHERE plan_id = 4
),
total_customers AS (
	SELECT COUNT (DISTINCT customer_id) AS total
	FROM subscriptions
)

SELECT churned,
       ROUND(100.0 * churned / total, 1) AS churned_percentage
FROM churned_customers, total_customers;

--How many customers have churned straight after their initial free trial - what percentage is this rounded to the nearest whole number?
WITH customer_plans AS (
  SELECT
    customer_id,
    plan_id,
    start_date, 
    ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY start_date) AS plans_order,
	LEAD(plan_id) OVER (PARTITION BY customer_id ORDER BY start_date) AS next_plan_id
  FROM subscriptions 
)

SELECT COUNT (*)
FROM customer_plans 
WHERE plan_id = 0 AND next_plan_id = 4;


--What is the number and percentage of customer plans after their initial free trial?
WITH customer_plans AS (
  SELECT
    customer_id,
    plan_id,
    start_date, 
    ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY start_date) AS plans_order,
	LEAD(plan_id) OVER (PARTITION BY customer_id ORDER BY start_date) AS next_plan_id
  FROM subscriptions 
),
continued_customers AS (
	SELECT COUNT (DISTINCT customer_id) num_customers_after_trial 
	FROM customer_plans
	WHERE plan_id=0 AND next_plan_id IS NOT NULL AND next_plan_id !=4
),
total_num_customers AS (
  SELECT COUNT(DISTINCT customer_id) AS total_trial_count
  FROM subscriptions
  WHERE plan_id = 0
)

SELECT num_customers_after_trial,
       total_trial_count,
	   (num_customers_after_trial * 100.0 / total_trial_count) AS percentage_after_trial
FROM continued_customers, total_num_customers
;


--What is the customer count and percentage breakdown of all 5 plan_name values at 2020-12-31?
WITH latest_plan AS (
  SELECT
    customer_id,
    plan_id,
    start_date, 
    ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY start_date DESC) AS plans_order
  FROM subscriptions 
  WHERE start_date <= '2020-12-31' 
)

SELECT 
	p.plan_name,
	COUNT (*) AS customer_count,
	ROUND (100.00* COUNT(*)/SUM(COUNT(*)) OVER (), 1) AS percentage
FROM latest_plan AS l
JOIN plans AS p 
  ON p.plan_id = l.plan_id 
WHERE plans_order = 1
GROUP BY p.plan_name
ORDER BY customer_count DESC;

--How many customers have upgraded to an annual plan in 2020?
WITH change_plan AS (
	SELECT 
	customer_id,
    plan_id,
    start_date,
	LEAD(plan_id) OVER (PARTITION BY customer_id ORDER BY start_date) AS next_plan_id, 
	LEAD(start_date) OVER (PARTITION BY customer_id ORDER BY start_date) AS next_start_date 
FROM subscriptions 
WHERE start_date <= '2020-12-31'
)

SELECT COUNT (DISTINCT customer_id) AS upgraded_numberof_customers 
FROM change_plan
WHERE next_plan_id = 3 
  AND plan_id != 3
  AND next_start_date BETWEEN '2020-01-01' AND '2020-12-31';
  
--How many days on average does it take for a customer to an annual plan from the day they join Foodie-Fi?
WITH first_joined AS (
	SELECT customer_id,
	       start_date AS joining_date
    FROM subscriptions
	WHERE plan_id = 0
),
     updrade_to_annual AS(
     SELECT customer_id,
	       start_date AS upgrade_date
     FROM subscriptions
	 WHERE plan_id = 3
)

SELECT 
    ROUND(AVG(upgrade_date - joining_date), 2) AS avg_to_upgrade
FROM first_joined f
INNER JOIN updrade_to_annual u 
    ON f.customer_id = u.customer_id;


