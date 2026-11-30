# 🔍 DATA DIGGER
### E-Commerce Store Database Management System

<p align="center">
  <b>A Practical SQL Database Management Project Using MySQL</b>
</p>

---

## 📌 About The Project

**Data Digger** is a MySQL-based E-Commerce Store Database Management System developed to demonstrate practical knowledge of SQL and relational database management.

The project focuses on storing, managing, retrieving, updating, and analyzing e-commerce data through SQL queries. It contains four interconnected tables: Customers, Orders, Products, and OrderDetails.

This project provides hands-on experience with database operations, table relationships, data manipulation, filtering, sorting, aggregate functions, and JOIN operations.

## 🎯 Project Objectives

The main objectives of this project are:

- To understand relational database management using MySQL.
- To create and manage databases and tables.
- To perform INSERT, SELECT, UPDATE, and DELETE operations.
- To establish relationships using Primary Keys and Foreign Keys.
- To retrieve specific records using filtering conditions.
- To analyze product and order information using aggregate functions.
- To calculate sales and revenue.
- To gain practical experience in writing and executing SQL queries.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Database management |
| MySQL Workbench | SQL query execution and database visualization |
| SQL | Database creation, manipulation and analysis |
 
## 🗄️ Database Information

**Database Name:** `Data_Digger`

The database consists of four relational tables.

### 1. Customers Table

Stores information about customers.

| Column | Description |
|---|---|
| CustomerID | Unique customer identification |
| Name | Customer name |
| Email | Customer email address |
| Address | Customer location |

### 2. Orders Table

Stores information about customer orders.

| Column | Description |
|---|---|
| OrderID | Unique order identification |
| CustomerID | Customer reference |
| OrderDate | Date of the order |
| TotalAmount | Total order amount |

### 3. Products Table

Stores product information and stock availability.

| Column | Description |
|---|---|
| ProductID | Unique product identification |
| ProductName | Name of the product |
| Price | Product price |
| Stock | Available stock quantity |

### 4. OrderDetails Table

Stores individual product details associated with orders.

| Column | Description |
|---|---|
| OrderDetailID | Unique order detail identification |
| OrderID | Order reference |
| ProductID | Product reference |
| Quantity | Number of products ordered |

## 🔗 Database Relationships

The database uses Primary Keys and Foreign Keys to establish relationships between tables.

- Customers and Orders are connected through CustomerID.
- Orders and OrderDetails are connected through OrderID.
- Products and OrderDetails are connected through ProductID.

These relationships help maintain data consistency and referential integrity.

## 💻 SQL Concepts Implemented

The following SQL concepts are implemented in this project:

### Database Operations
- CREATE DATABASE
- USE DATABASE
- CREATE TABLE

### Data Manipulation
- INSERT INTO
- UPDATE
- DELETE

### Data Retrieval
- SELECT
- WHERE
- ORDER BY
- BETWEEN
- LIMIT

### Aggregate Functions
- SUM()
- COUNT()
- MAX()
- MIN()
- AVG()

### Relational Database Concepts
- PRIMARY KEY
- FOREIGN KEY
- INNER JOIN
- GROUP BY

## ⚙️ Project Features

The project includes the following functionalities:

1. **Customer Management:** Insert, retrieve, update, and delete customer information.
2. **Order Management:** Manage customer orders and retrieve orders based on specific conditions.
3. **Product Management:** Display products, sort prices, update product prices, and remove out-of-stock products.
4. **Order Details Management:** Retrieve order details and analyze product quantities.
5. **Sales Analysis:** Calculate total revenue using product prices and quantities.
6. **Product Analysis:** Identify the three most ordered products.
7. **Data Filtering:** Retrieve records based on specific conditions and price ranges.
8. **Statistical Analysis:** Calculate highest, lowest, and average order amounts.

## 📊 SQL Queries Performed

The project includes 22 assignment queries distributed across four tables.

| Table | Number of Queries |
|---|---:|
| Customers | 5 |
| Orders | 6 |
| Products | 6 |
| OrderDetails | 5 |
| **Total** | **22** |

Some important query operations include:

- Retrieving all customer records.
- Finding customers by name.
- Updating customer addresses.
- Retrieving orders for a specific customer.
- Finding recent orders.
- Calculating highest, lowest, and average order amounts.
- Sorting products by price.
- Deleting products that are out of stock.
- Filtering products using BETWEEN.
- Calculating total revenue.
- Finding the top three most ordered products.
- Counting the sales occurrences of a specific product.

## 📚 Assumptions

- Sample records are used for demonstrating database operations.
- Each customer has a unique CustomerID.
- Each order has a unique OrderID.
- Each product has a unique ProductID.
- Foreign Keys connect related records across tables.
- Product prices are stored in decimal format.
- Revenue is calculated by multiplying product quantity by product price and summing the results.
- SQL_SAFE_UPDATES may be disabled when executing certain UPDATE or DELETE operations in MySQL Workbench.

## 🚀 How to Run the Project

Follow these steps to execute the project:

1. Install MySQL Server and MySQL Workbench.
2. Open MySQL Workbench.
3. Connect to your MySQL Server.
4. Open the provided `Data_Digger.sql` file.
5. Execute the database creation and table creation queries.
6. Insert the sample records into the tables.
7. Execute the remaining SQL queries.
8. View the results in the MySQL Workbench result grid.

## 📁 Project Structure

The repository is organized as follows:

```text
Data-Digger/
│
├── Data_Digger.sql
│
├── README.md
│
└── Screenshots
```

**Note:** The above structure is an example. Actual filenames may differ depending on the files uploaded to the repository.
## 🎓 Learning Outcomes

Through this project, I gained practical experience in:

- Creating and managing relational databases.
- Writing and executing SQL queries.
- Understanding Primary Keys and Foreign Keys.
- Performing CRUD operations.
- Using aggregate functions for data analysis.
- Applying JOIN operations to retrieve related information.
- Managing product and order records.
- Understanding data integrity and database relationships.

## 🏁 Conclusion

The **Data Digger** project successfully demonstrates the practical implementation of SQL concepts in an E-Commerce database environment.

By developing this project, I gained hands-on experience in database creation, table management, relational database concepts, data manipulation, and query-based analysis.

This project strengthened my understanding of MySQL and provided practical knowledge of how databases can be used to organize and manage real-world business information.

  <i>Learning SQL Through Practical Implementation</i>
</p>
