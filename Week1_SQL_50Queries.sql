
-- Week 1 SQL Server Practice – 50 Queries for Claim Processing

-- 1. View all records
SELECT * FROM Claims;

-- 2. First 10 claims
SELECT TOP 10 * FROM Claims;

-- 3. Claims from 'Mumbai'
SELECT * FROM Claims WHERE City = 'Mumbai';

-- 4. Claims of type 'Health'
SELECT * FROM Claims WHERE Claim_Type = 'Health';

-- 5. Sort by highest claim amount
SELECT * FROM Claims ORDER BY Claim_Amount DESC;

-- 6. Claims greater than 1 lakh
SELECT * FROM Claims WHERE Claim_Amount > 100000;

-- 7. Claims less than 5000
SELECT * FROM Claims WHERE Claim_Amount < 5000;

-- 8. Approved claims
SELECT * FROM Claims WHERE Status = 'Approved';

-- 9. Rejected claims
SELECT * FROM Claims WHERE Status = 'Rejected';

-- 10. Pending claims
SELECT * FROM Claims WHERE Status = 'Pending';

-- 11. Total number of claims
SELECT COUNT(*) AS total_claims FROM Claims;

-- 12. Count of claims by type
SELECT Claim_Type, COUNT(*) AS count_by_type FROM Claims GROUP BY Claim_Type;

-- 13. Average claim amount by city
SELECT City, AVG(Claim_Amount) AS avg_claim FROM Claims GROUP BY City;

-- 14. Highest claim amount by city
SELECT City, MAX(Claim_Amount) AS max_claim FROM Claims GROUP BY City;

-- 15. Lowest claim amount by type
SELECT Claim_Type, MIN(Claim_Amount) AS min_claim FROM Claims GROUP BY Claim_Type;

-- 16. Cities with more than 50 claims
SELECT City, COUNT(*) AS total FROM Claims GROUP BY City HAVING COUNT(*) > 50;

-- 17. Total approved claim amount
SELECT SUM(Claim_Amount) AS total_approved FROM Claims WHERE Status = 'Approved';

-- 18. Total rejected claim amount
SELECT SUM(Claim_Amount) AS total_rejected FROM Claims WHERE Status = 'Rejected';

-- 19. Number of claims by agent
SELECT Agent_ID, COUNT(*) AS claim_count FROM Claims GROUP BY Agent_ID;

-- 20. Average claim amount by agent
SELECT Agent_ID, AVG(Claim_Amount) AS avg_by_agent FROM Claims GROUP BY Agent_ID;

-- 21. Claims with missing agent info
SELECT * FROM Claims WHERE Agent_ID IS NULL;

-- 22. Claims with no city name
SELECT * FROM Claims WHERE City IS NULL OR City = '';

-- 23. Claims with amount between 10000 and 50000
SELECT * FROM Claims WHERE Claim_Amount BETWEEN 10000 AND 50000;

-- 24. Claim amount grouped by status
SELECT Status, SUM(Claim_Amount) AS total_amount FROM Claims GROUP BY Status;

-- 25. City-wise claim type distribution
SELECT City, Claim_Type, COUNT(*) AS total FROM Claims GROUP BY City, Claim_Type;

-- 26. Claims from 'Delhi' sorted by amount
SELECT * FROM Claims WHERE City = 'Delhi' ORDER BY Claim_Amount DESC;

-- 27. Agents who handled more than 10 claims
SELECT Agent_ID, COUNT(*) AS total FROM Claims GROUP BY Agent_ID HAVING COUNT(*) > 10;

-- 28. Top 5 cities by claim volume
SELECT TOP 5 City, COUNT(*) AS total FROM Claims GROUP BY City ORDER BY total DESC;

-- 29. Top 5 agents by claim amount
SELECT TOP 5 Agent_ID, SUM(Claim_Amount) AS total FROM Claims GROUP BY Agent_ID ORDER BY total DESC;

-- 30. Top 5 highest claim amounts
SELECT TOP 5 * FROM Claims ORDER BY Claim_Amount DESC;

-- 31. Bottom 5 lowest claim amounts
SELECT TOP 5 * FROM Claims ORDER BY Claim_Amount ASC;

-- 32. Agents with total claim amount > 1 lakh
SELECT Agent_ID, SUM(Claim_Amount) AS total FROM Claims GROUP BY Agent_ID HAVING SUM(Claim_Amount) > 100000;

-- 33. Rejected claims from 'Chennai'
SELECT * FROM Claims WHERE Status = 'Rejected' AND City = 'Chennai';

-- 34. Claims starting with 'A' (customer name)
SELECT * FROM Claims WHERE Customer_Name LIKE 'A%';
 
-- 35. Claims ending with 'n'
SELECT * FROM Claims WHERE Customer_Name LIKE '%n';

-- 36. Claims submitted by Agent 5
SELECT * FROM Claims WHERE Agent_ID = 5;

-- 37. List distinct claim types
SELECT DISTINCT Claim_Type FROM Claims;

-- 38. List all unique cities
SELECT DISTINCT City FROM Claims;

-- 39. Approved health claims
SELECT * FROM Claims WHERE Claim_Type = 'Health' AND Status = 'Approved';

-- 40. Total claims amount for each city
SELECT City, SUM(Claim_Amount) AS total_amount FROM Claims GROUP BY City;

-- 41. City with highest total claim amount
SELECT TOP 1 City, SUM(Claim_Amount) AS total FROM Claims GROUP BY City ORDER BY total DESC;

-- 42. Agent with most claims
SELECT TOP 1 Agent_ID, COUNT(*) AS total FROM Claims GROUP BY Agent_ID ORDER BY total DESC;

-- 43. City with least number of claims
SELECT TOP 1 City, COUNT(*) AS total FROM Claims GROUP BY City ORDER BY total ASC;

-- 44. Claims from cities starting with 'B'
SELECT * FROM Claims WHERE City LIKE 'B%';
 
-- 45. Rejected auto claims
SELECT * FROM Claims WHERE Status = 'Rejected' AND Claim_Type = 'Auto';

-- 46. Count of each status
SELECT Status, COUNT(*) FROM Claims GROUP BY Status;

-- 47. Agent performance by claim type
SELECT Agent_ID, Claim_Type, COUNT(*) AS total FROM Claims GROUP BY Agent_ID, Claim_Type;

-- 48. Claims from Tier-1 cities (example)
SELECT * FROM Claims WHERE City IN ('Mumbai', 'Delhi', 'Bangalore', 'Chennai', 'Hyderabad');

-- 49. Claims excluding Health
SELECT * FROM Claims WHERE Claim_Type != 'Health';

-- 50. Top 10 pending claims by amount
SELECT TOP 10 * FROM Claims WHERE Status = 'Pending' ORDER BY Claim_Amount DESC;
