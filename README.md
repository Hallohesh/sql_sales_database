# Sales Database (MySQL)

A practice database for an online skincare seller, built in MySQL. It stores customers, products, and orders, and answers common business questions with SQL queries.

## Tables

- **customers**: `customer_id` (primary key), `first_name`, `last_name`
- **products**: `product_id` (primary key), `name`, `price`
- **orders**: `order_id` (primary key), `customer_id` (foreign key), `product_id` (foreign key), `quantity`, `order_date`

`orders` connects the other two tables: each order row says which customer bought which product, how many, and when.

## Questions the queries answer

1. How many orders has each customer placed?
2. What are the total sales for each product?
3. Which products have never been ordered?
4. Who is the top customer by total spend?
5. A saved view (`sales_summary`) that shows total sales per product.

## How to run

1. Open `sales_database.sql` in MySQL Workbench (or any MySQL client).
2. Make sure a database named `projectsdb` exists, or change the `USE` line to your own database.
3. Run the whole file from top to bottom.

The script drops and recreates its tables each time, so only run it on a practice database.

## Skills practiced

Creating tables with primary and foreign keys, inserting data, `INNER JOIN` and `LEFT JOIN` (including joining three tables), `GROUP BY` with `COUNT` and `SUM`, `ORDER BY` with `LIMIT`, and creating views.

## Notes

All customer names and data are fictional.
