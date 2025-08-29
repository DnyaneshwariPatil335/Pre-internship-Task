
-- Week 1 SQL Practice for Claim Processing

-- 1. View first 10 rows
SELECT * FROM claims
LIMIT 10;

-- 2. Filter: Claims from 'Mumbai'
SELECT * FROM claims
WHERE City = 'Mumbai';

-- 3. Sort: High-value claims
SELECT Claim_ID, Customer_Name, Claim_Amount
FROM claims
ORDER BY Claim_Amount DESC
LIMIT 5;

-- 4. Count: Claims by City
SELECT City, COUNT(*) AS total_claims
FROM claims
GROUP BY City
ORDER BY total_claims DESC;

-- 5. Claims by Type
SELECT Claim_Type, COUNT(*) AS count_type
FROM claims
GROUP BY Claim_Type;

-- 6. Average Claim Amount by Type
SELECT Claim_Type, AVG(Claim_Amount) AS avg_amount
FROM claims
GROUP BY Claim_Type;

-- 7. Filter High-Volume Cities
SELECT City, COUNT(*) AS total
FROM claims
GROUP BY City
HAVING COUNT(*) > 100;

-- 8. Join Example (Claims + Agents)
SELECT c.Claim_ID, c.Customer_Name, a.Agent_Name
FROM claims c
JOIN agents a ON c.Agent_ID = a.Agent_ID;

-- 9. Create Claims Table (Simulation)
CREATE TABLE claims (
    Claim_ID INT PRIMARY KEY,
    Customer_Name TEXT,
    City TEXT,
    Claim_Type TEXT,
    Claim_Amount FLOAT,
    Agent_ID INT,
    Status TEXT
);

-- 10. Insert Sample Claim
INSERT INTO claims VALUES
(101, 'Amit Sharma', 'Delhi', 'Auto', 56000, 4, 'Approved');
