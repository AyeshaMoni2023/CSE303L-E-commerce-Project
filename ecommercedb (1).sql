-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 02, 2026 at 04:07 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `ecommercedb`
--

-- --------------------------------------------------------

--
-- Table structure for table `category`
--

CREATE TABLE `category` (
  `Category_ID` int(11) NOT NULL,
  `Category_Name` varchar(100) NOT NULL,
  `Description` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `category`
--

INSERT INTO `category` (`Category_ID`, `Category_Name`, `Description`) VALUES
(1, 'Electronics', 'Electronic devices and accessories'),
(2, 'Fashion', 'Clothing, shoes and accessories'),
(3, 'Books', 'Educational and general books'),
(4, 'Home Appliances', 'Appliances for household use'),
(5, 'Sports', 'Sports equipment and accessories');

-- --------------------------------------------------------

--
-- Table structure for table `customer`
--

CREATE TABLE `customer` (
  `Customer_ID` int(11) NOT NULL,
  `Full_Name` varchar(100) NOT NULL,
  `Email` varchar(100) NOT NULL,
  `Phone_Number` varchar(20) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL,
  `Registration_Date` date DEFAULT curdate(),
  `Membership_Level` varchar(20) DEFAULT 'Standard',
  `Password` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customer`
--

INSERT INTO `customer` (`Customer_ID`, `Full_Name`, `Email`, `Phone_Number`, `Address`, `Registration_Date`, `Membership_Level`, `Password`) VALUES
(1, 'Ayesha Eshat', 'ayesha_eshat25@gmail.com', '01712445678', 'Block-C, Basundhara,Dhaka', '2026-12-02', 'Standard', '$2y$10$UjmyLH31vptiasIa0leEvuQD9AIGGaMaz6x2ot8VUjLmvpqctXLrK'),
(2, 'Ayesha Rahman', 'ayesha@gmail.com', '01711111111', 'Uttara, Dhaka', '2026-01-10', 'Gold', ''),
(3, 'Tanvir Ahmed', 'tanvir@gmail.com', '01822222222', 'Mirpur, Dhaka', '2026-02-15', 'Standard', ''),
(4, 'Nusrat Jahan', 'nusrat@gmail.com', '01933333333', 'Dhanmondi, Dhaka', '2026-03-20', 'Silver', ''),
(5, 'Sakib Hasan', 'sakib@gmail.com', '01644444444', 'Gulshan, Dhaka', '2026-04-05', 'Platinum', ''),
(6, 'Farhan Kabir', 'farhan@gmail.com', '01555555555', 'Bashundhara, Dhaka', '2026-05-12', 'Standard', '');

-- --------------------------------------------------------

--
-- Table structure for table `inventory`
--

CREATE TABLE `inventory` (
  `Warehouse_ID` int(11) NOT NULL,
  `Product_ID` int(11) NOT NULL,
  `Stock_Quantity` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `inventory`
--

INSERT INTO `inventory` (`Warehouse_ID`, `Product_ID`, `Stock_Quantity`) VALUES
(2, 2, 25),
(3, 3, 15),
(4, 4, 0),
(5, 5, 20);

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `Order_ID` int(11) NOT NULL,
  `Order_Date` datetime DEFAULT current_timestamp(),
  `Order_Status` enum('Pending','Processing','Shipped','Delivered','Cancelled') DEFAULT 'Pending',
  `Shipping_Address` varchar(255) DEFAULT NULL,
  `Total_Amount` decimal(10,2) DEFAULT 0.00,
  `Customer_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`Order_ID`, `Order_Date`, `Order_Status`, `Shipping_Address`, `Total_Amount`, `Customer_ID`) VALUES
(1, '2026-06-01 10:30:00', 'Delivered', 'Uttara, Dhaka', 75000.00, 1),
(2, '2026-06-05 14:15:00', 'Processing', 'Mirpur, Dhaka', 2400.00, 2),
(3, '2026-06-10 11:00:00', 'Shipped', 'Dhanmondi, Dhaka', 850.00, 3),
(4, '2026-06-15 16:45:00', 'Pending', 'Gulshan, Dhaka', 15000.00, 4),
(5, '2026-06-20 09:20:00', 'Cancelled', 'Bashundhara, Dhaka', 2500.00, 5);

-- --------------------------------------------------------

--
-- Table structure for table `order_detail`
--

CREATE TABLE `order_detail` (
  `Order_ID` int(11) NOT NULL,
  `Product_ID` int(11) NOT NULL,
  `Product_Quantity` int(11) NOT NULL CHECK (`Product_Quantity` > 0),
  `Unit_Price` decimal(10,2) NOT NULL,
  `Subtotal` decimal(10,2) GENERATED ALWAYS AS (`Product_Quantity` * `Unit_Price`) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_detail`
--

INSERT INTO `order_detail` (`Order_ID`, `Product_ID`, `Product_Quantity`, `Unit_Price`) VALUES
(2, 2, 2, 1200.00),
(3, 3, 1, 850.00),
(4, 4, 1, 15000.00),
(5, 5, 1, 2500.00);

-- --------------------------------------------------------

--
-- Table structure for table `order_log`
--

CREATE TABLE `order_log` (
  `Log_ID` int(11) NOT NULL,
  `Order_ID` int(11) NOT NULL,
  `Customer_ID` int(11) DEFAULT NULL,
  `Order_Date` datetime DEFAULT NULL,
  `Total_Amount` decimal(10,2) DEFAULT NULL,
  `Deletion_Date` date DEFAULT curdate(),
  `Deletion_Time` time DEFAULT curtime()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_log`
--

INSERT INTO `order_log` (`Log_ID`, `Order_ID`, `Customer_ID`, `Order_Date`, `Total_Amount`, `Deletion_Date`, `Deletion_Time`) VALUES
(1, 101, 1, '2026-05-01 10:30:00', 5000.00, '2026-05-10', '11:30:00'),
(2, 102, 2, '2026-05-02 12:00:00', 2500.00, '2026-05-11', '12:15:00'),
(3, 103, 3, '2026-05-03 14:30:00', 850.00, '2026-05-12', '14:45:00'),
(4, 104, 4, '2026-05-04 16:00:00', 12000.00, '2026-05-13', '16:20:00'),
(5, 105, 5, '2026-05-05 09:00:00', 3000.00, '2026-05-14', '09:30:00');

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `Payment_ID` int(11) NOT NULL,
  `Order_ID` int(11) NOT NULL,
  `Payment_Date` datetime DEFAULT current_timestamp(),
  `Amount` decimal(10,2) NOT NULL,
  `Tax` decimal(10,2) DEFAULT 0.00,
  `Discount` decimal(10,2) DEFAULT 0.00,
  `Final_Amount` decimal(10,2) DEFAULT 0.00,
  `Payment_Method` enum('Cash','Card','Mobile Banking','Online Payment') DEFAULT NULL,
  `Payment_Status` enum('Pending','Completed','Failed','Refunded') DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`Payment_ID`, `Order_ID`, `Payment_Date`, `Amount`, `Tax`, `Discount`, `Final_Amount`, `Payment_Method`, `Payment_Status`) VALUES
(1, 1, '2026-06-01 10:35:00', 40000.00, 2000.00, 0.00, 42000.00, 'Card', 'Completed'),
(2, 1, '2026-06-01 11:00:00', 35000.00, 1750.00, 750.00, 36000.00, 'Mobile Banking', 'Completed'),
(3, 2, '2026-06-05 14:20:00', 2400.00, 120.00, 120.00, 2400.00, 'Cash', 'Completed'),
(4, 3, '2026-06-10 11:05:00', 850.00, 42.50, 0.00, 892.50, 'Online Payment', 'Completed'),
(5, 4, '2026-06-15 16:50:00', 15000.00, 750.00, 250.00, 15500.00, 'Card', 'Pending');

-- --------------------------------------------------------

--
-- Table structure for table `product`
--

CREATE TABLE `product` (
  `Product_ID` int(11) NOT NULL,
  `Product_Name` varchar(100) NOT NULL,
  `Brand` varchar(100) DEFAULT NULL,
  `Price` decimal(10,2) NOT NULL,
  `Stock_Quantity` int(11) DEFAULT 0,
  `Description` varchar(255) DEFAULT NULL,
  `Availability_Status` enum('In Stock','Out of Stock','Discontinued') DEFAULT 'In Stock',
  `Category_ID` int(11) DEFAULT NULL,
  `Supplier_ID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product`
--

INSERT INTO `product` (`Product_ID`, `Product_Name`, `Brand`, `Price`, `Stock_Quantity`, `Description`, `Availability_Status`, `Category_ID`, `Supplier_ID`) VALUES
(2, 'T-Shirt', 'Yellow', 1000.00, 25, 'Cotton Winter T-shirt', 'In Stock', 2, 2),
(3, 'Database System Concepts', 'McGraw Hill', 850.00, 15, 'DBMS academic textbook', 'In Stock', 3, 3),
(4, 'Microwave Oven', 'Samsung', 15000.00, 0, 'Digital microwave oven', 'Out of Stock', 4, 4),
(5, 'Football', 'Adidas', 2500.00, 20, 'Professional football', 'In Stock', 5, 5),
(6, 'Laptop', 'Dell', 85000.00, 10, 'Core i7', 'In Stock', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `supplier`
--

CREATE TABLE `supplier` (
  `Supplier_ID` int(11) NOT NULL,
  `Company_Name` varchar(100) NOT NULL,
  `Contact_Person` varchar(100) DEFAULT NULL,
  `Phone_Number` varchar(20) DEFAULT NULL,
  `Email` varchar(100) DEFAULT NULL,
  `Address` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `supplier`
--

INSERT INTO `supplier` (`Supplier_ID`, `Company_Name`, `Contact_Person`, `Phone_Number`, `Email`, `Address`) VALUES
(1, 'Tech World Ltd.', 'Rahim Ahmed', '01712345678', 'techworld@gmail.com', 'Dhaka, Bangladesh'),
(2, 'Style House', 'Nusrat Jahan', '01812345678', 'stylehouse@gmail.com', 'Uttara, Dhaka'),
(3, 'Book Corner Ltd.', 'Sakib Hasan', '01912345678', 'bookcorner@gmail.com', 'Mirpur, Dhaka'),
(4, 'Home Essentials', 'Farhan Kabir', '01612345678', 'homeessentials@gmail.com', 'Dhanmondi, Dhaka'),
(5, 'Sports Zone', 'Tanvir Islam', '01512345678', 'sportszone@gmail.com', 'Gulshan, Dhaka');

-- --------------------------------------------------------

--
-- Table structure for table `supplier_product`
--

CREATE TABLE `supplier_product` (
  `Supplier_ID` int(11) NOT NULL,
  `Product_ID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `supplier_product`
--

INSERT INTO `supplier_product` (`Supplier_ID`, `Product_ID`) VALUES
(1, 3),
(2, 2),
(3, 3),
(5, 5);

-- --------------------------------------------------------

--
-- Table structure for table `warehouse`
--

CREATE TABLE `warehouse` (
  `Warehouse_ID` int(11) NOT NULL,
  `Warehouse_Name` varchar(100) NOT NULL,
  `Location` varchar(255) DEFAULT NULL,
  `Storage_Capacity` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `warehouse`
--

INSERT INTO `warehouse` (`Warehouse_ID`, `Warehouse_Name`, `Location`, `Storage_Capacity`) VALUES
(1, 'Dhaka Central Warehouse', 'Uttara, Dhaka', 5000),
(2, 'Mirpur Storage Center', 'Mirpur, Dhaka', 3000),
(3, 'Chittagong Warehouse', 'Agrabad, Chittagong', 4000),
(4, 'Sylhet Storage Center', 'Zindabazar, Sylhet', 2500),
(5, 'Gazipur Distribution Center', 'Gazipur, Bangladesh', 6000);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `category`
--
ALTER TABLE `category`
  ADD PRIMARY KEY (`Category_ID`);

--
-- Indexes for table `customer`
--
ALTER TABLE `customer`
  ADD PRIMARY KEY (`Customer_ID`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- Indexes for table `inventory`
--
ALTER TABLE `inventory`
  ADD PRIMARY KEY (`Warehouse_ID`,`Product_ID`),
  ADD KEY `Product_ID` (`Product_ID`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`Order_ID`),
  ADD KEY `Customer_ID` (`Customer_ID`);

--
-- Indexes for table `order_detail`
--
ALTER TABLE `order_detail`
  ADD PRIMARY KEY (`Order_ID`,`Product_ID`),
  ADD KEY `Product_ID` (`Product_ID`);

--
-- Indexes for table `order_log`
--
ALTER TABLE `order_log`
  ADD PRIMARY KEY (`Log_ID`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`Payment_ID`),
  ADD KEY `Order_ID` (`Order_ID`);

--
-- Indexes for table `product`
--
ALTER TABLE `product`
  ADD PRIMARY KEY (`Product_ID`),
  ADD KEY `Category_ID` (`Category_ID`),
  ADD KEY `Supplier_ID` (`Supplier_ID`);

--
-- Indexes for table `supplier`
--
ALTER TABLE `supplier`
  ADD PRIMARY KEY (`Supplier_ID`);

--
-- Indexes for table `supplier_product`
--
ALTER TABLE `supplier_product`
  ADD PRIMARY KEY (`Supplier_ID`,`Product_ID`),
  ADD KEY `Product_ID` (`Product_ID`);

--
-- Indexes for table `warehouse`
--
ALTER TABLE `warehouse`
  ADD PRIMARY KEY (`Warehouse_ID`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `category`
--
ALTER TABLE `category`
  MODIFY `Category_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `customer`
--
ALTER TABLE `customer`
  MODIFY `Customer_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `Order_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `order_log`
--
ALTER TABLE `order_log`
  MODIFY `Log_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `Payment_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `product`
--
ALTER TABLE `product`
  MODIFY `Product_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `supplier`
--
ALTER TABLE `supplier`
  MODIFY `Supplier_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `warehouse`
--
ALTER TABLE `warehouse`
  MODIFY `Warehouse_ID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `inventory`
--
ALTER TABLE `inventory`
  ADD CONSTRAINT `inventory_ibfk_1` FOREIGN KEY (`Warehouse_ID`) REFERENCES `warehouse` (`Warehouse_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `inventory_ibfk_2` FOREIGN KEY (`Product_ID`) REFERENCES `product` (`Product_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`Customer_ID`) REFERENCES `customer` (`Customer_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `order_detail`
--
ALTER TABLE `order_detail`
  ADD CONSTRAINT `order_detail_ibfk_1` FOREIGN KEY (`Order_ID`) REFERENCES `orders` (`Order_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `order_detail_ibfk_2` FOREIGN KEY (`Product_ID`) REFERENCES `product` (`Product_ID`) ON UPDATE CASCADE;

--
-- Constraints for table `payment`
--
ALTER TABLE `payment`
  ADD CONSTRAINT `payment_ibfk_1` FOREIGN KEY (`Order_ID`) REFERENCES `orders` (`Order_ID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `product`
--
ALTER TABLE `product`
  ADD CONSTRAINT `product_ibfk_1` FOREIGN KEY (`Category_ID`) REFERENCES `category` (`Category_ID`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `product_ibfk_2` FOREIGN KEY (`Supplier_ID`) REFERENCES `supplier` (`Supplier_ID`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `supplier_product`
--
ALTER TABLE `supplier_product`
  ADD CONSTRAINT `supplier_product_ibfk_1` FOREIGN KEY (`Supplier_ID`) REFERENCES `supplier` (`Supplier_ID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `supplier_product_ibfk_2` FOREIGN KEY (`Product_ID`) REFERENCES `product` (`Product_ID`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
