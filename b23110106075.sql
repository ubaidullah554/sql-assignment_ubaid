-- Create Customers table
CREATE TABLE "Customers"(
"CustomerID" SERIAL PRIMARY KEY NOT NULL,
"CustomerName" VARCHAR(255),
"City" VARCHAR(255),
"State" VARCHAR(255),
"JoinDate" DATE
);




-- Create Cars table
CREATE TABLE "Cars"(
"CarID" SERIAL PRIMARY KEY NOT NULL,
"Model" VARCHAR(255),
"Brand" VARCHAR(255),
"Year" INT,
"Price" NUMERIC(10,2),
"Color" VARCHAR(255),
"InventoryCount" INT
);



--Create Salespersons table
CREATE TABLE "Salespersons"(
"SalespersonID" SERIAL PRIMARY KEY NOT NULL,
"Name" VARCHAR(255),
"Department" VARCHAR(255),
"HireDate" DATE
);


-- Create Sales table
CREATE TABLE "Sales"(
"SaleID" SERIAL PRIMARY KEY NOT NULL,
"CustomerID" INT REFERENCES "Customers"("CustomerID"),
"CarID" INT REFERENCES "Cars"("CarID"),
"SaleDate" DATE,
"SalePrice" NUMERIC(10,2),
"SalespersonID" INT REFERENCES "Salespersons"("SalespersonID")
);


-- Create ServiceRecords table
CREATE TABLE "ServiceRecords"(
"RecordID" SERIAL PRIMARY KEY NOT NULL,
"CarID" INT REFERENCES "Cars"("CarID"),
"ServiceDate" DATE,
"ServiceType" VARCHAR(255),
"Cost" NUMERIC(10,2),
"TechnicianID" INT
);

-------------------------------------------------------------------------


-- Insert Customers (10 records)
INSERT INTO "Customers" ("CustomerName", "City", "State", "JoinDate") VALUES
('Ali Khan', 'Lahore', 'Punjab', '2023-01-15'),
('Sara Ahmed', 'Karachi', 'Sindh', '2023-03-10'),
('John Smith', 'Islamabad', 'Capital', '2022-11-25'),
('Ayesha Noor', 'Faisalabad', 'Punjab', '2023-05-18'),
('David Lee', 'Rawalpindi', 'Punjab', '2022-09-30'),
('Fatima Zahra', 'Multan', 'Punjab', '2023-04-05'),
('Michael Brown', 'Peshawar', 'KPK', '2023-02-20'),
('Hina Malik', 'Quetta', 'Balochistan', '2022-12-14'),
('Omar Farooq', 'Sialkot', 'Punjab', '2023-06-09'),
('Sana Khan', 'Hyderabad', 'Sindh', '2023-07-21'),
('Bilal Iqbal', 'Lahore', 'Punjab', '2023-08-15'),
('Maria John', 'Karachi', 'Sindh', '2023-09-10'),
('Usman Tariq', 'Islamabad', 'Capital', '2023-10-05'),
('Zara Yousaf', 'Faisalabad', 'Punjab', '2023-10-20'),
('Imran Ali', 'Multan', 'Punjab', '2023-11-02'),
('Sophia Khan', 'Peshawar', 'KPK', '2023-11-15'),
('Hamza Khan', 'Quetta', 'Balochistan', '2023-12-05'),
('Noor Ali', 'Sialkot', 'Punjab', '2023-12-15'),
('Chris Paul', 'Hyderabad', 'Sindh', '2024-01-10'),
('Ahmad Raza', 'Lahore', 'Punjab', '2024-01-20');


-- Insert Cars (10 records)
INSERT INTO "Cars" ("Model", "Brand", "Year", "Price", "Color", "InventoryCount") VALUES
('Civic', 'Honda', 2023, 4500000.00, 'White', 5),
('City', 'Honda', 2021, 3500000.00, 'Red', 4),
('Accord', 'Honda', 2023, 8000000.00, 'Grey', 2),
('Corolla', 'Toyota', 2022, 4000000.00, 'Black', 3),
('Fortuner', 'Toyota', 2023, 9500000.00, 'White', 1),
('Hilux', 'Toyota', 2023, 8700000.00, 'Silver', 1),
('Camry', 'Toyota', 2022, 7800000.00, 'Blue', 2),
('Yaris', 'Toyota', 2021, 2800000.00, 'Yellow', 3),
('Supra', 'Toyota', 2023, 12500000.00, 'Red', 1),
('Sportage', 'Kia', 2023, 7500000.00, 'Silver', 2),
('Picanto', 'Kia', 2021, 2200000.00, 'Yellow', 6),
('Elantra', 'Hyundai', 2022, 4200000.00, 'Blue', 3),
('Sonata', 'Hyundai', 2022, 6800000.00, 'Black', 2),
('Tucson', 'Hyundai', 2023, 7300000.00, 'White', 1),
('Palisade', 'Hyundai', 2023, 9000000.00, 'Grey', 1);


-- Insert Salespersons (10 records)
INSERT INTO "Salespersons" ("Name", "Department", "HireDate") VALUES
('Bilal Hassan', 'Sales', '2021-06-15'),
('Maria Khan', 'Sales', '2022-02-20'),
('Usman Ali', 'Sales', '2020-11-05'),
('Zara Malik', 'Sales', '2023-01-10'),
('Imran Khan', 'Sales', '2019-08-25'),
('Sophia Lee', 'Sales', '2020-05-30'),
('Hamza Ahmed', 'Sales', '2021-09-14'),
('Noor Fatima', 'Sales', '2023-03-22'),
('Chris Evans', 'Sales', '2018-07-12'),
('Ahmad Raza', 'Sales', '2022-10-18');


-- Insert Sales (10 records)
INSERT INTO "Sales" ("CustomerID", "CarID", "SaleDate", "SalePrice", "SalespersonID") VALUES
(1, 1, '2023-06-10', 4400000.00, 1),
(2, 1, '2023-06-12', 4450000.00, 1),
(3, 1, '2023-06-15', 4500000.00, 1),
(4, 4, '2023-07-05', 3950000.00, 2),
(5, 4, '2023-07-06', 4000000.00, 2),
(6, 4, '2023-07-07', 4050000.00, 2),
(7, 10, '2023-07-08', 7400000.00, 3),
(8, 10, '2023-07-09', 7500000.00, 3),
(9, 10, '2023-07-10', 7550000.00, 3),
(10, 5, '2023-08-01', 4150000.00, 5),
(11, 5, '2023-08-02', 4200000.00, 5),
(12, 5, '2023-08-03', 4250000.00, 5),
(13, 6, '2023-08-04', 7900000.00, 6),
(14, 6, '2023-08-05', 7950000.00, 6),
(15, 6, '2023-08-06', 8000000.00, 6),
(16, 7, '2023-09-01', 9400000.00, 7),
(17, 7, '2023-09-02', 9450000.00, 7),
(18, 7, '2023-09-03', 9500000.00, 7),
(19, 8, '2023-09-04', 2150000.00, 8),
(20, 8, '2023-09-05', 2200000.00, 8),
(1, 8, '2023-09-06', 2250000.00, 8),
(2, 9, '2023-10-01', 6700000.00, 9),
(3, 9, '2023-10-02', 6750000.00, 9),
(4, 9, '2023-10-03', 6800000.00, 9),
(5, 2, '2023-10-04', 4000000.00, 2),
(6, 2, '2023-10-05', 4050000.00, 2),
(7, 2, '2023-10-06', 4100000.00, 2),
(8, 3, '2023-10-07', 8000000.00, 3),
(9, 3, '2023-10-08', 8050000.00, 3),
(10, 3, '2023-10-09', 8100000.00, 3),
(11, 11, '2023-11-01', 2200000.00, 1),
(12, 11, '2023-11-02', 2250000.00, 1),
(13, 11, '2023-11-03', 2300000.00, 1),
(14, 12, '2023-11-04', 4200000.00, 4),
(15, 12, '2023-11-05', 4250000.00, 4),
(16, 12, '2023-11-06', 4300000.00, 4),
(17, 13, '2023-12-01', 6800000.00, 5),
(18, 13, '2023-12-02', 6850000.00, 5),
(19, 13, '2023-12-03', 6900000.00, 5),
(20, 14, '2023-12-04', 7300000.00, 6),
(1, 14, '2023-12-05', 7350000.00, 6),
(2, 14, '2023-12-06', 7400000.00, 6),
(3, 15, '2023-12-07', 9000000.00, 7),
(4, 15, '2023-12-08', 9050000.00, 7),
(5, 15, '2023-12-09', 9100000.00, 7);


-- Insert ServiceRecords 
INSERT INTO "ServiceRecords" ("CarID", "ServiceDate", "ServiceType", "Cost", "TechnicianID") VALUES
(1, '2023-07-01', 'Oil Change', 5000.00, 101),
(2, '2023-08-10', 'Tire Replacement', 25000.00, 102),
(3, '2023-09-15', 'Engine Check', 15000.00, 103),
(4, '2023-10-20', 'Battery Replacement', 12000.00, 101),
(5, '2023-11-05', 'Brake Service', 8000.00, 102),
(6, '2023-11-25', 'Wheel Alignment', 6000.00, 104),
(7, '2023-12-15', 'Transmission Check', 20000.00, 105),
(8, '2023-06-28', 'Oil Change', 5500.00, 101),
(9, '2023-07-30', 'Tire Rotation', 3000.00, 102),
(10, '2023-08-22', 'AC Service', 7000.00, 103),
(11, '2023-08-25', 'Suspension Service', 35000.00, 104),
(12, '2023-09-01', 'Engine Overhaul', 80000.00, 105);


-----------------------------------------------------------------------------------------------

--Part 1: Basic Aggregate Functions

--Find the total number of customers in the database.
SELECT COUNT(*) AS total_customers
FROM "Customers";



--Calculate the average sale price of all car sales.
SELECT AVG("SalePrice") AS average_sale_price
FROM "Sales";



--Find the most expensive car ever sold.
SELECT "Model", "SalePrice"
FROM "Cars"
NATURAL JOIN "Sales"
ORDER BY "SalePrice" DESC
LIMIT 1;



--Determine the total inventory count of all cars in the showroom.
SELECT SUM("InventoryCount") AS inventory_count FROM "Cars";



--Find the earliest and most recent sale dates.
SELECT MIN("SaleDate") AS earliest_sale,
MAX("SaleDate") AS latest_sale FROM "Sales";



--------------------------------------------------------------------------------------------

--Part 2: GROUP BY Exercises

--Group cars by brand and count how many models each brand has.
SELECT "Brand", COUNT(DISTINCT "Model") AS model_count FROM "Cars" GROUP BY "Brand";



--Calculate the total sales amount for each salesperson.
SELECT sp."SalespersonID",
sp."Name",
SUM(s."SalePrice") AS total_sales_amount
FROM "Sales" s
JOIN "Salespersons" sp ON s."SalespersonID" = sp."SalespersonID"
GROUP BY sp."SalespersonID", sp."Name";



--Find the average sale price for each car model.
SELECT c."Model" , AVG(s."SalePrice") AS average_sale_price
FROM "Sales" s
full JOIN "Cars" c ON s."CarID" = c."CarID"
GROUP BY c."Model";


-- For each service type, find the average service cost
SELECT "ServiceType",
AVG("Cost") AS average_cost
FROM "ServiceRecords"
GROUP BY "ServiceType";



-- Count of cars by brand and color combination
SELECT "Brand","Color",
COUNT(*) AS brand_color_count
FROM "Cars"
GROUP BY "Brand", "Color";


---------------------------------------------------------------------------------------------------
--Part 3: HAVING Clause Exercises

-- Identify brands that offer more than five different car models
SELECT "Brand", COUNT(DISTINCT "Model") AS model_count
FROM "Cars"
GROUP BY "Brand"
HAVING COUNT(DISTINCT "Model") > 5;



-- List car models that have been sold more than 10 times
SELECT c."Model",
       COUNT(s."SaleID") AS times_sold
FROM "Sales" s
JOIN "Cars" c ON s."CarID" = c."CarID"
GROUP BY c."Model"
HAVING COUNT(s."SaleID") > 10;



--Find salespersons whose average sale price is greater than 50,000.
SELECT sp."SalespersonID",
sp."Name",AVG(s."SalePrice") AS avg_sale_price
FROM "Sales" s
JOIN "Salespersons" sp ON s."SalespersonID" = sp."SalespersonID"
GROUP BY sp."SalespersonID", sp."Name"
HAVING AVG(s."SalePrice") > 50000;


--Identify months that had more than 20 sales.
SELECT DATE_TRUNC('month', "SaleDate")::date AS month,
COUNT(*) AS sales_count
FROM "Sales"
GROUP BY DATE_TRUNC('month', "SaleDate")::date
HAVING COUNT(*) > 20
ORDER BY month;


--Find service types where the average cost is greater than 500.
SELECT "ServiceType",
AVG("Cost") AS avg_cost
FROM "ServiceRecords"
GROUP BY "ServiceType"
HAVING AVG("Cost") > 500;