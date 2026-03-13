-- Create the Menu table
CREATE TABLE Menu (
    ItemID INT PRIMARY KEY,
    ItemName VARCHAR(100),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    IsAvailable BOOLEAN
);

-- Insert sample data into the table
INSERT INTO Menu (ItemID, ItemName, Category, Price, IsAvailable) VALUES
(1, 'Zinger Burger', 'Burgers', 650, TRUE),
(2, 'Beef Burger', 'Burgers', 750, TRUE),
(3, 'Double Patty Burger', 'Burgers', 950, TRUE),
(4, 'Chicken Burger', 'Burgers', 550, FALSE),
(5, 'Veggie Burger', 'Burgers', 450, TRUE),
(6, 'Chicken Pizza', 'Pizza', 1200, TRUE),
(7, 'Fries', 'Sides', 300, TRUE),
(8, 'Cheese Burger', 'Burgers', 780, TRUE),
(9, 'Premium Wagyu Burger', 'Burgers', 5000, TRUE);

-- Query to retrieve required items
SELECT ItemName, Price
FROM Menu
WHERE Category = 'Burgers'
AND Price < 800
AND IsAvailable = TRUE
ORDER BY Price ASC;