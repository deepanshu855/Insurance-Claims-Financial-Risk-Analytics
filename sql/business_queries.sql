-- Insurelytics: business queries
-- Run ONE query at a time: click inside it and press Ctrl + Enter.

USE insurelytics;

-- Q1: Which claim types happen most, and which cause the most damage?
-- Learn: GROUP BY, COUNT, SUM, AVG
SELECT claim_type,
       COUNT(*) AS total_claims,
       SUM(damage_amount) AS total_damage,
       ROUND(AVG(damage_amount), 2) AS avg_damage
FROM claims
GROUP BY claim_type
ORDER BY total_damage DESC;

-- Q2: Which product has the most contracts and highest listed premium?
-- Note: listed premium includes cancelled and expired contracts; it is not revenue.
SELECT product,
       COUNT(*) AS total_contracts,
       SUM(annual_premium) AS listed_premium
FROM contracts
GROUP BY product
ORDER BY listed_premium DESC;

-- Q3: What is the status of our contracts, as a share of all contracts?
-- Learn: window function SUM(...) OVER () gives the grand total
SELECT status,
       COUNT(*) AS total_contracts,
       ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS percentage
FROM contracts
GROUP BY status
ORDER BY total_contracts DESC;

-- Q4: What is the status of claims, and how much damage is in each?
SELECT status,
       COUNT(*) AS total_claims,
       SUM(damage_amount) AS total_damage,
       SUM(indemnified_amount) AS total_paid
FROM claims
GROUP BY status
ORDER BY total_claims DESC;

-- Q5: Which product receives the most claims?
-- Learn: INNER JOIN keeps only rows that match in both tables
SELECT c.product,
       COUNT(*) AS total_claims,
       SUM(cl.damage_amount) AS total_damage
FROM contracts AS c
INNER JOIN claims AS cl ON cl.contract_id = c.contract_id
GROUP BY c.product
ORDER BY total_claims DESC;

-- Q6: How do contracts and claims differ across cities?
-- Learn: LEFT JOIN keeps contracts that have no claim
-- DISTINCT stops a contract with 2 claims being counted twice
SELECT c.city,
       COUNT(DISTINCT c.contract_id) AS total_contracts,
       COUNT(cl.claim_id) AS total_claims,
       ROUND(COUNT(cl.claim_id) * 100.0 / COUNT(DISTINCT c.contract_id), 2)
           AS claims_per_100_contracts
FROM contracts AS c
LEFT JOIN claims AS cl ON cl.contract_id = c.contract_id
GROUP BY c.city
ORDER BY claims_per_100_contracts DESC;

-- Q7: How do contracts and claims differ across risk zones?
SELECT c.risk_zone,
       COUNT(DISTINCT c.contract_id) AS total_contracts,
       COUNT(cl.claim_id) AS total_claims,
       ROUND(COUNT(cl.claim_id) * 100.0 / COUNT(DISTINCT c.contract_id), 2)
           AS claims_per_100_contracts
FROM contracts AS c
LEFT JOIN claims AS cl ON cl.contract_id = c.contract_id
GROUP BY c.risk_zone
ORDER BY claims_per_100_contracts DESC;

-- Q8: How does the amount paid compare with listed premium, by product?
-- Learn: CTE (WITH). Add up claims per contract first, then join.
-- Note: this is a rough comparison, NOT a true loss ratio.
WITH paid_per_contract AS (
    SELECT contract_id, SUM(indemnified_amount) AS paid
    FROM claims
    GROUP BY contract_id
)
SELECT c.product,
       SUM(c.annual_premium) AS listed_premium,
       SUM(p.paid) AS total_paid,
       ROUND(SUM(p.paid) * 100.0 / SUM(c.annual_premium), 2) AS paid_to_premium_pct
FROM contracts AS c
LEFT JOIN paid_per_contract AS p ON p.contract_id = c.contract_id
GROUP BY c.product
ORDER BY paid_to_premium_pct DESC;

-- Q9: How many claims occurred in each year?
-- Note: the latest year may be incomplete.
SELECT YEAR(occurrence_date_clean) AS claim_year,
       COUNT(*) AS total_claims,
       SUM(damage_amount) AS total_damage
FROM claims
GROUP BY YEAR(occurrence_date_clean)
ORDER BY claim_year;

-- Q10: How are contracts spread across age groups?
-- Learn: CASE creates categories
SELECT CASE
           WHEN client_age IS NULL THEN 'Unknown'
           WHEN client_age < 30 THEN 'Under 30'
           WHEN client_age < 45 THEN '30-44'
           WHEN client_age < 60 THEN '45-59'
           ELSE '60+'
       END AS age_group,
       COUNT(*) AS total_contracts,
       ROUND(AVG(annual_premium), 2) AS avg_premium
FROM contracts
GROUP BY age_group
ORDER BY total_contracts DESC;

-- Q11: Which contracts have more than one claim?
-- Learn: HAVING filters groups. An empty result is also an answer.
SELECT contract_id,
       COUNT(*) AS total_claims,
       SUM(damage_amount) AS total_damage
FROM claims
GROUP BY contract_id
HAVING COUNT(*) > 1
ORDER BY total_claims DESC, total_damage DESC;

-- Q12: Which claims are above the average damage?
-- Learn: subquery (a query inside a query)
SELECT claim_id, claim_type, damage_amount
FROM claims
WHERE damage_amount > (SELECT AVG(damage_amount) FROM claims)
ORDER BY damage_amount DESC;

-- Q13: What are the 3 largest claims in each claim type?
-- Learn: ROW_NUMBER ranks rows inside each group
WITH ranked AS (
    SELECT claim_id,
           claim_type,
           damage_amount,
           ROW_NUMBER() OVER (PARTITION BY claim_type
                              ORDER BY damage_amount DESC) AS position_in_type
    FROM claims
)
SELECT claim_type, position_in_type, claim_id, damage_amount
FROM ranked
WHERE position_in_type <= 3
ORDER BY claim_type, position_in_type;
