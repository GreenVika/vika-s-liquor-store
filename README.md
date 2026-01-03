# 🍾 Vika’s Liquor Store Relational Database System

## 📌 Project Overview

Vika’s Liquor Store Relational Database System is a MySQL-based database project designed to manage inventory, sales, suppliers, customers, and store attendants for a retail liquor store.

The project emphasizes **proper database design**, **normalization**, and **SQL implementation** to support accurate record-keeping and efficient querying.

---

## 🎯 Project Objectives

* Design a structured **relational database**
* Enforce **data integrity and consistency**
* Track **products, stock, and sales**
* Maintain supplier and customer records
* Apply **normalization principles (up to 3NF)**

---

## 🗂️ Database Tables

The database consists of the following tables:

### 1️⃣ `categories`

Stores liquor categories (e.g., Wines, Spirits, Beers)

* `category_id` (PK)
* `category_name`

### 2️⃣ `products`

Stores liquor product details

* `product_id` (PK)
* `product_name`
* `category_id` (FK)
* `price`
* `stock_quantity`

### 3️⃣ `suppliers`

Stores supplier information

* `supplier_id` (PK)
* `supplier_name`
* `contact_number`

### 4️⃣ `customers`

Stores customer details

* `customer_id` (PK)
* `customer_name`
* `phone_number`

### 5️⃣ `users`

Stores shop attendants / system users

* `user_id` (PK)
* `username`
* `role`

### 6️⃣ `sales`

Records sales transactions

* `sale_id` (PK)
* `product_id` (FK)
* `customer_id` (FK)
* `user_id` (FK)
* `quantity_sold`
* `sale_date`

---

## 🔗 Database Relationships

* Each **product** belongs to one **category**
* Each **sale** references:

  * a product
  * a customer
  * a store attendant (user)
* Foreign keys enforce **referential integrity**

---

## 🛠️ Technologies Used

* **MySQL**
* **SQL**
* **MySQL Workbench / phpMyAdmin**
* **ER Diagram Modeling**

---

## 🧱 Database Design Principles

* Normalized to **Third Normal Form (3NF)**
* Proper use of:

  * Primary keys
  * Foreign keys
  * NOT NULL & UNIQUE constraints
* Reduced data redundancy

---

## 📄 SQL Functionality Included

* `CREATE TABLE` statements
* `INSERT INTO` queries for sample data
* `SELECT` queries with `JOIN`s
* Filtering and aggregation for reports

---

## 🚀 How to Run the Project

1. Install **MySQL Server**
2. Open **MySQL Workbench** or **phpMyAdmin**
3. Create the database:

   ```sql
   CREATE DATABASE vikas_liquor_store;
   ```
4. Select the database:

   ```sql
   USE vikas_liquor_store;
   ```
5. Run the SQL script to create tables and insert data
6. Execute queries to retrieve and analyze records

---

## 📊 Use Cases

* Monitor available stock
* Track daily sales
* Manage supplier records
* Retrieve sales summaries
* Maintain customer information

---

## 📚 Learning Outcomes

* Practical relational database design
* Writing structured and optimized SQL queries
* Understanding real-world inventory and sales systems
* Applying normalization and integrity constraints

---

## 👩🏽‍💻 Author

**GreenVika**
Software Engineering Enthusiast | Data Analyst

---

## 📜 License

This project is for **academic and learning purposes only**.
