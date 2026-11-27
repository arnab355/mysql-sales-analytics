# Advanced SQL Queries for Data Analysis and Dashboards (Module 9)

MySQL Workbench project covering relational joins, aggregate analysis, `HAVING` filtering, subqueries, and multi-dimensional sales reporting using `Customers` and `Orders` tables.

## Database Schema

Database: `module9_sql`

### `Customers`
| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `Customer_ID` | `INT` | `PRIMARY KEY` | Unique customer identifier |
| `Customer_Name` | `VARCHAR(100)` | `NOT NULL` | Full name of the customer |
| `City` | `VARCHAR(100)` | `NOT NULL` | Customer city |

### `Orders`
| Column | Type | Constraints | Description |
| :--- | :--- | :--- | :--- |
| `Order_ID` | `INT` | `PRIMARY KEY` | Unique order identifier |
| `Customer_ID` | `INT` | `NOT NULL`, `FOREIGN KEY` | References `Customers(Customer_ID)` |
| `Product` | `VARCHAR(100)` | `NOT NULL` | Ordered product name |
| `Quantity` | `INT` | `NOT NULL` | Units purchased |
| `Price` | `DECIMAL(10,2)` | `NOT NULL` | Unit price |

## Queries Included

1. **Setup (`module9_sql`)**: Creates the database, `Customers` and `Orders` tables, 10 customer rows, and 20 order rows.
2. **INNER JOIN**: Lists matching customer, city, and order line details (`Customer_Name`, `City`, `Product`, `Quantity`, `Price`).
3. **LEFT JOIN**: Lists all customers, including customers without orders (`NULL` order fields).
4. **Product-wise Sales Analysis**: Computes `SUM(Quantity * Price)` per product ordered from highest to lowest.
5. **Product-wise Quantity Analysis**: Computes `SUM(Quantity)` per product using `GROUP BY`.
6. **Filtered Grouped Results (`HAVING`)**: Returns products with total sales greater than 100,000.
7. **Customer-wise Sales Analysis**: Aggregates total sales per customer using a join and `GROUP BY`, sorted descending.
8. **Subquery Comparison**: Finds customers whose total sales exceed the average total sales across ordering customers.
9. **Combined Customer & Product Sales**: Joins `Customers` and `Orders`, aggregates `SUM(Quantity * Price)` by customer and product, and sorts from highest to lowest total sales.

## How to Run in MySQL Workbench

1. Open **MySQL Workbench** and connect to your MySQL server.
2. Open the SQL script file (`module9_queries.sql`).
3. Execute the setup statements first to create `module9_sql` and populate the tables.
4. Run each step query individually or execute the script to inspect the result grids.
