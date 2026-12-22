# ShopLens – Retail Database Management & Sales Analysis

## Project Overview

ShopLens is a PostgreSQL-based retail database project developed to demonstrate relational database design, SQL querying, data aggregation, and business-oriented data analysis.

The project models a retail business by managing customer information, product details, and customer orders. SQL queries are used to explore purchasing patterns, evaluate product performance, and generate insights that can support business decisions.

## Technologies Used

- **Database:** PostgreSQL
- **Database Management Tool:** pgAdmin 4
- **Code Editor:** Visual Studio Code
- **Version Control:** Git and GitHub
- **Query Language:** SQL

## Project Objectives

- Design a relational database for a retail business.
- Create tables with appropriate primary and foreign key constraints.
- Populate the database with realistic sample records.
- Perform data retrieval, filtering, sorting, and aggregation using SQL.
- Analyse customer purchasing behaviour and product sales performance.
- Generate meaningful business insights from retail transaction data.

## Database Structure

The database is named `shoplens` and consists of three main tables:

### 1. Customer

Stores customer information, including:

- Customer ID
- First name
- Last name
- Email
- City
- State
- Country
- Signup date
- Gender

### 2. Product

Stores information about products available for sale:

- Product ID
- Product name
- Price
- Category

### 3. Orders

Stores customer purchase transactions:

- Order ID
- Customer ID
- Product ID
- Quantity
- Order date

## Entity Relationship Diagram

The following diagram illustrates the relationships between the three database tables.

```mermaid
erDiagram
    CUSTOMER ||--o{ ORDERS : places
    PRODUCT ||--o{ ORDERS : appears in

    CUSTOMER {
        int customer_id PK
        varchar first_name
        varchar last_name
        varchar email
        varchar city
        varchar state
        varchar country
        date signup_date
        varchar gender
    }

    PRODUCT {
        int product_id PK
        varchar product_name
        numeric price
        varchar category
    }

    ORDERS {
        int order_id PK
        int customer_id FK
        int product_id FK
        int quantity
        date order_date
    }
```

## Dataset Overview

The project contains the following sample records:

| Table | Number of Records |
|---|---:|
| Customers | 15 |
| Products | 25 |
| Orders | 40 |


The products are distributed across four categories:

- Electronics
- Home Appliance
- Fashion
- Accessories

## SQL Analysis and Business Questions

The project uses SQL queries to answer the following business questions:

1. Who are the customers registered in the database?
2. Which customers are located in Ibadan?
3. What are the five most expensive products?
4. Which products belong to the Fashion category?
5. What customer information is associated with each order?
6. What is the calculated revenue for each order line?
7. How many orders has each customer placed?
8. Which products generate the highest sales revenue?
9. Which product categories have the highest sales volume?

### SQL Concepts Demonstrated

- SELECT
- WHERE and ORDER BY
- LIMIT
- INNER JOIN
- GROUP BY
- Aggregate functions such as COUNT() and SUM()
- Calculated columns and aliases
- Primary and foreign key relationships

## Key Findings

Analysis of the sample retail dataset produced the following findings:

- **Top product by revenue:** MacBook Pro M6 generated ₦5,000,000 from 2 units sold.
- **Customer activity:** 10 of 15 customers placed 3 orders each, the highest count for any customer.
- **Best-selling category:** Electronics, with 17 units sold.
- **Total orders:** 40 orders were recorded.
- **Total units sold:** 53 units were recorded across the 40 orders.

These findings demonstrate how SQL can be used to analyse product performance, customer activity, and sales volume.

## Project Structure

```text
ShopLens/
│
├── schema.sql
├── seed.sql
├── queries.sql
└── README.md
```

- **schema.sql:** Creates the database tables and defines their relationships.
- **seed.sql:** Inserts sample customer, product, and order records.
- **queries.sql:** Contains SQL queries used for data analysis.
- **README.md:** Provides project documentation and instructions.

## How to Run the Project

### Prerequisites

- PostgreSQL installed on your computer.
- Git installed (for cloning the repository).

### Option 1: Using Git and PostgreSQL

Clone the repository:

```bash
git clone <your-repository-url>
cd shoplens-retail-database
```

Create the database:

```bash
createdb shoplens
```

Execute the SQL files in the following order:

```bash
psql -d shoplens -f schema.sql
psql -d shoplens -f seed.sql
psql -d shoplens -f queries.sql
```

### Option 2: Using pgAdmin 4

1. Open pgAdmin 4 and connect to your PostgreSQL server.
2. Create a database named `shoplens`.
3. Open the Query Tool for the new database.
4. Open and execute `schema.sql`.
5. Open and execute `seed.sql`.
6. Open and execute `queries.sql` to perform the analysis.

**Important:** Run the scripts in the specified order to ensure that tables and relationships are created before inserting records and executing queries.

## Limitations and Future Improvements

Although the project demonstrates fundamental relational database concepts, some limitations provide opportunities for future development.

### Current Limitations

1. **Single-product orders:** Each order record is associated with one product. A more advanced retail database could introduce a separate `order_items` table to allow multiple products within a single order.

2. **Historical product pricing:** Revenue calculations use the current product price. If a product's price changes, calculations for previous transactions may no longer reflect the original selling price. A future improvement would store the unit price at the time of purchase in an order item record.

### Future Improvements

- Introduce an `order_items` table for more flexible order management.
- Add historical transaction pricing.
- Expand the dataset to support more detailed analysis.
- Develop interactive dashboards using Power BI.
- Perform more advanced customer and sales analysis.

## Internship

This project was built during the remote [SQL internship](https://www.skill-me-intern.in/internships/sql-databases?utm_source=github&utm_medium=readme&utm_campaign=project_readme) at [SkillMe](https://www.skill-me-intern.in/?utm_source=github&utm_medium=readme). Each weekly milestone was reviewed and approved by the SkillMe team.

[![SkillMe SQL internship](https://img.shields.io/static/v1?label=SkillMe&message=SQL%20internship&color=4f46e5)](https://www.skill-me-intern.in/portfolio.html?student_id=2461)

Verified Proof of Work: https://www.skill-me-intern.in/portfolio.html?student_id=2461
