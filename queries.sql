-- Query 1: List all restaurants
SELECT * FROM Restaurants;

-- Query 2: Restaurants located in Delhi with their ratings
SELECT name, rating
FROM Restaurants
WHERE address LIKE '%Delhi%';

-- Query 3: Menu items priced above 300
SELECT * FROM Menu_Items
WHERE price > 300.00;

-- Query 4: Customers from Bangalore
SELECT name, phone
FROM Customers
WHERE address LIKE '%Bangalore%';

-- Query 5: Delivery partners using a Car
SELECT name
FROM Delivery_Partners
WHERE vehicle_type = 'Car';

-- Query 6: All pending orders with amounts
SELECT order_id, total_amount
FROM Orders
WHERE status = 'Pending';

-- Query 7: Restaurant and category for a specific menu item
SELECT R.name AS Restaurant_Name, MI.category
FROM Restaurants R
JOIN Menu_Items MI ON R.restaurant_id = MI.restaurant_id
WHERE MI.item_id = 49;

-- Query 8: Full order details with customer and restaurant names
SELECT C.name AS Customer_Name, R.name AS Restaurant_Name, O.order_date
FROM Orders O
JOIN Customers C ON O.customer_id = C.customer_id
JOIN Restaurants R ON O.restaurant_id = R.restaurant_id;

-- Query 9: Average rating of all restaurants
SELECT AVG(rating) AS Average_Restaurant_Rating
FROM Restaurants;

-- Query 10: Number of menu items per category
SELECT category, COUNT(item_id) AS Total_Items
FROM Menu_Items
GROUP BY category;

-- Query 11: Highest order amount
SELECT MAX(total_amount) AS Highest_Order_Amount
FROM Orders;

-- Query 12: Total revenue from delivered orders
SELECT SUM(total_amount) AS Total_Delivered_Revenue
FROM Orders
WHERE status = 'Delivered';

-- Query 13: Minimum price of Main Course items
SELECT MIN(price) AS Min_Main_Course_Price
FROM Menu_Items
WHERE category = 'Main Course';