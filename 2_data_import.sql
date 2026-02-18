-- Use Database
USE pizzahut;

-- Load orders data
LOAD DATA INFILE 'D:/Pizza-Sales-SQL-Analysis/orders.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Load order_details data
LOAD DATA INFILE 'D:/Pizza-Sales-SQL-Analysis/order_details.csv'
INTO TABLE order_details
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Load pizzas data
LOAD DATA INFILE 'D:/Pizza-Sales-SQL-Analysis/pizzas.csv'
INTO TABLE pizzas
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Load pizza_types data
LOAD DATA INFILE 'D:/Pizza-Sales-SQL-Analysis/pizza_types.csv'
INTO TABLE pizza_types
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
