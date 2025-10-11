# Database Design and Implementation for GlobalGadgetDB
**Project Overview**

GlobalGadgetDB is a fully designed SQL database project designed for an E-Commerce company, a large online retailer. This system It demonstrates a complete end-to-end relational database system for managing customers, products, orders, payments, inventory, and logistics.

This project showcases professional database design, data normalization, and automation using constraints, indexes, views, stored procedures, functions, and triggers, all organized in a clean, modular structure.
The database models a real-world retail system with the following entities and relationships:

**Entity**  --   **Description**

Customers	- Stores customer personal details and segments

Products	- Catalog of items sold by GlobalGadget

Orders	- Links customers with products, order date, and status

Payments	- Records customer payments, methods, and transactions

Inventory	- Tracks product stock levels per warehouse

Suppliers	- Details suppliers who provide products

Shipping	- Manages deliveries and shipment tracking

UserAccounts- Application users for admin and employees


Each table is normalized up to 3NF and includes:
Primary Keys and Foreign Keys
Check constraints for data integrity
Default values and identity columns
Clustered and nonclustered indexes for performance
Sample data (seeded into tables)

**Folder Description**

001-Create-Scripts	- Contains All CREATE TABLE scripts with constraints, indexes, and sample data

003-Stored-Procedures	- Contains stored procedures, functions, and views used for automation and reporting

004-Triggers	- Contains Database triggers to manage automatic updates and enforce business rules

**Key Features**

🔹** Database Design & Constraints:**
Fully normalized tables with primary and foreign keys
CHECK and DEFAULT constraints to enforce data integrity
IDENTITY columns for automatic key generation

🔹 **Performance Optimization:**
Clustered and nonclustered indexes on commonly queried columns
Unique constraints to prevent duplicate transaction IDs

🔹 **Data Automation:**
AFTER UPDATE triggers that automatically adjust inventory levels when orders are shipped or canceled
Stored procedures for managing orders, payments, and customers

🔹 **Analytics Support:**
SQL views and scalar functions for generating KPIs like:
Total sales per region
Top 10 selling products
Monthly order trends
Customer purchase history

ER Diagram:
<img width="703" height="564" alt="image" src="https://github.com/user-attachments/assets/181c0c92-562f-43c4-bfb6-ce2d8a01d8b1" />


License
This project is licensed under the MIT License — you’re free to use, modify, and share it with attribution.
