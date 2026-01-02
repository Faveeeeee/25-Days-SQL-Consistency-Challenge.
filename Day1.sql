-- Challenge: Facebook Marketplace Item Price Analysis.
-- Difficulty: Easy
-- Question 1: Find the average price of items in each category to understand 
-- pricing trends across different product types.

-- Question 2: Which city has the lowest average price? This will help us identify the most affordable cities for buyers

-- Table Schema
-- Table : Listings
  -- city: VARCHAR
  -- price: INT
  -- user_id: INT
  -- category: VARCHAR

-- QUESTION 1 SOLUTION
SELECT category, AVG(price) AS average_price
FROM listings
GROUP BY category
ORDER BY average_price DESC;
  
-- QUESTION 2 SOLUTION
SELECT city, AVG(price) AS average_price
FROM listings
GROUP BY city
ORDER BY average_price ASC
LIMIT 1

  
  