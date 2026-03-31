# Quick Start MySQL with Docker

## 🎯 Objectives

-   Set up MySQL database in Docker environment
-   Import mydb_03 sample database from CSV files
-   Practice database management and data manipulation
-   Work with relational data including foreign key relationships

## 🚀 Quick Start with Docker

To get the complete database up and running quickly:

```bash
# 1. Create and Start MySQL container
docker run --name mysql-container \
  -e MYSQL_ROOT_PASSWORD=<MYSQL_PASSWORD> \
  -v mysql-data:/var/lib/mysql \
  -p 3306:3306 \
  -d mysql:8

# 2. Copy data and scripts to container
docker cp ./csv_dataset mysql-container:/tmp/
docker cp ./sql mysql-container:/tmp/
```

---

_Note: Replace `<MYSQL_PASSWORD>` with your actual password and adjust file paths according to your setup._

## 📋 Database and Data Setup

### Connect to container shell

```sh
docker exec -it mysql-container sh
```

### Create Database and Tables

```sh
mysql --local-infile=1 -u root -p  < /tmp/sql/schema.sql
```

### Import All CSV Data

```sh
mysql --local-infile=1 -u root -p  < /tmp/sql/import_data.sql
```

## 🐳 Container Management

Commands for managing your MySQL Docker container:

### Start Container

```sh
docker start mysql-container
```

### Stop Container

```sh
docker stop mysql-container
```

### Remove Container

```sh
docker rm mysql-container
```

### Remove Volume (⚠️ This will delete all data)

```sh
docker volume rm mysql-data
```

## 📊 CSV Dataset Information

This project includes a database with the following CSV files in the `csv_dataset/` directory:

| File                | Description          | Key Fields                                      |
| ------------------- | -------------------- | ----------------------------------------------- |
| `categories.csv`    | Product categories   | id, name, description                           |
| `customers.csv`     | Customer information | id, name, contact, address, city, country       |
| `employees.csv`     | Employee records     | employee_id, first_name, last_name, birthdate   |
| `order_details.csv` | Order line items     | id, order_id, product_id, quantity              |
| `orders.csv`        | Order headers        | id, customer_id, employee_id, date, shipper_id  |
| `products.csv`      | Product catalog      | id, name, supplier_id, category_id, unit, price |
| `shippers.csv`      | Shipping companies   | id, name, phone                                 |
| `suppliers.csv`     | Supplier information | id, name, contact, address, city, country       |

## �️ Tools for Schema-less CSV Import

When working with CSV files that only contain column names and data (no predefined schema), you have several options:

### 1. **MySQL Workbench** (Recommended for Beginners)

-   GUI-based Table Data Import Wizard
-   Automatically detects column types
-   Preview data before import
-   Easy to use with visual interface

### 2. **Command Line Tools**

-   `mysqlimport` - Built-in MySQL utility
-   `mysql` with LOAD DATA statements
-   Fast and efficient for large datasets
-   Scriptable and automatable

### 3. **MySQL Shell**

-   Modern MySQL command-line interface
-   Advanced import utilities
-   JSON and CSV import capabilities
-   Built-in data validation features

## 📚 Additional Resources

-   [MySQL Documentation](https://dev.mysql.com/doc/)
-   [Docker MySQL Image](https://hub.docker.com/_/mysql)
-   [MySQL LOAD DATA Statement](https://dev.mysql.com/doc/refman/8.0/en/load-data.html)
