# Chapter-8-9-Data-Types-Functions

## Table of Contents

- [Tech Stack](#tech-stack)
- [Installation](#installation)
- [Data Types and Database Design](#data-types-and-database-design)
- [Query 1 - Customer User IDs and Emails](#query-1---customer-user-ids-and-emails)
- [Query 2 - Rental Date Functions](#query-2---rental-date-functions)
- [Query 3 - Weekend Due Dates](#query-3---weekend-due-dates)
- [Help](#help)
- [Author](#author)

## Tech Stack

![GitHub](https://img.shields.io/badge/GitHub-000000.svg?style=for-the-badge&logo=GitHub)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
**Sakila Database**

[Back to the top](#table-of-contents)

## Installation

1. Clone the repository to your local machine.
2. Install MySQL if it is not already installed.
3. Download and install the Sakila sample database.
4. Open the project in MySQL Workbench, VS Code, or your preferred SQL editor.
5. Select the Sakila database before running the Chapter 9 queries.
6. Run the SQL scripts individually and capture console output screenshots or a GIF in the `assets` folder.

[Back to the top](#table-of-contents)

## Data Types and Database Design

### What This Exercise Was About
This exercise designed a retail database for countries, stores, employees, categories, genders, colors, sizes, items, customers, transactions, and transaction items. The schema uses appropriate data types and relationships while avoiding values that can be calculated from other stored data.

### New Concepts
- Choosing data types such as `SMALLINT`, `INT`, `DECIMAL`, `VARCHAR`, `DATE`, `DATETIME`, and `TIMESTAMP`.
- Using auto-incrementing primary keys and foreign keys to relate tables.
- Applying `UNSIGNED`, `NOT NULL`, `UNIQUE`, and default constraints.
- Using lowercase, singular table and column names with underscores between words.
- Adding `update_userid` and `update_timestamp` audit columns to each table.
- Normalizing a schema by avoiding redundant or calculated data.

### Learning Outcomes
- Learned how to choose data types for different kinds of stored information.
- Practiced designing related tables with primary and foreign keys.
- Applied nullability, uniqueness, unsigned, and default-value requirements.
- Learned to avoid storing values that can be derived from other data.

**Screenshots of Tables:**

<img src="assets/country.png" alt="Country Table" width="500">

<img src="assets/store.png" alt="Store Table" width="500">

<img src="assets/employee.png" alt="Employee Table" width="500">

<img src="assets/category.png" alt="Category Table" width="500">

<img src="assets/gender.png" alt="Gender Table" width="500">

<img src="assets/color.png" alt="Color Table" width="500">

<img src="assets/size.png" alt="Size Table" width="500">

<img src="assets/item.png" alt="Item Table" width="500">

<img src="assets/customer.png" alt="Customer Table" width="500">

<img src="assets/transaction.png" alt="Transaction Table" width="500">

<img src="assets/transaction_item.png" alt="Transaction_Item Table" width="500">

[Back to the top](#table-of-contents)

---

## Query 1 - Customer User IDs and Emails

### What This Exercise Was About

This query generated a user ID for each Sakila customer by combining the first two letters of the first name, an underscore, the first five letters of the last name, and the customer ID, then converting the result to lowercase. The next step used that query as an inline view to return its columns and create an email address ending in `@sakila.org`.

### New Concepts

- Using `LEFT` to take a specified number of characters from a name.
- Using `CONCAT` to combine strings and the customer ID.
- Using `LOWER` to convert the generated user ID to lowercase.
- Using a subquery in the `FROM` clause as an inline view.
- Using `*` to return all columns from the subquery.

### Learning Outcomes

- Learned how to build derived text values from customer information.
- Practiced using multiple string functions in one expression.
- Learned how an inline view can provide derived values to an outer query.
- Practiced generating a company email from a calculated user ID.

**Screenshot of Output:**

<img src="assets/Query1.png" alt="Query 1" width="500">

<img src="assets/Query1a.png" alt="Query 1a" width="500">

<img src="assets/Query1b.png" alt="Query 1b" width="500">

[Back to the top](#table-of-contents)

---

## Query 2 - Rental Date Functions

### What This Exercise Was About

This query displayed the required rental information, sorted by rental date. It used date and time functions to show the quarter and week of the rental date and format its time.

### New Concepts

- Using `QUARTER` to return the quarter of a date.
- Using `WEEK` to return the week number of a date.
- Using `TIME_FORMAT` to format a time value.
- Sorting query results with `ORDER BY`.

### Learning Outcomes

- Learned how SQL date functions can derive calendar information.
- Practiced formatting time values for readable output.
- Learned how to sort results by a date column.

**Screenshot of Output:**

<img src="assets/Query2.png" alt="Query 2" width="500">

[Back to the top](#table-of-contents)

---

## Query 3 - Weekend Due Dates

### What This Exercise Was About

This query found due dates for rentals that had not been returned. It joined the `rental`, `inventory`, and `film` tables to get each film's rental duration, calculated the due date from the rental date, and identified the due date's day of the week. An outer query adjusted weekend due dates: Saturday due dates moved forward two days and Sunday due dates moved forward one day. Results were limited to weekend due dates and sorted by `rental_id`.

### New Concepts

- Joining `rental`, `inventory`, and `film` to access related rental information.
- Using `DATE_ADD` to calculate a due date and adjust it by an interval.
- Using `DAYOFWEEK` to identify Saturday (7) and Sunday (1).
- Using `CASE` to choose a revised due date based on the day of the week.
- Using a `FROM` subquery to calculate values before filtering in the outer query.
- Filtering rentals that have not been returned and sorting by `rental_id`.

### Learning Outcomes

- Learned how to derive due dates from rental dates and film rental durations.
- Practiced identifying weekend dates with a date function.
- Learned how conditional logic can create a revised date.
- Practiced using a subquery to filter on a calculated column.

**Screenshot of Output:**

<img src="assets/Query3.png" alt="Query 3" width="500">

<img src="assets/Query3a.png" alt="Query 3a" width="500">

<img src="assets/Query3b.png" alt="Query 3b" width="500">

[Back to the top](#table-of-contents)

## Help
___
If you encounter issues while completing the exercises, try the following troubleshooting steps:

- Make sure the MySQL server is running correctly.
- Confirm that the Sakila database is selected before running Chapter 9 queries.
- Check that each SQL statement follows the assignment requirements and uses readable indentation and capitalization.
- Execute statements individually to identify where an error occurs.
- Verify that the expected tables and columns are available in the selected database.
- Check joins and foreign-key relationships when query results are missing or duplicated.
- Confirm the Chapter 8 schema uses the required names, data types, constraints, and defaults.
- Refresh the schema window after creating or changing tables.
- Save console output screenshots or a GIF in the `assets` folder.

[Back to the top](#table-of-contents)

## Author
___
<img src="https://github.com/Clay-Rasmussen.png" alt="Profile Picture" width="100" />

**Clay Rasmussen**
* **Clay's GitHub Profile**: [Clay-Rasmussen](https://github.com/Clay-Rasmussen)
* **Clay's Email**: [clrasm02@wsc.edu](mailto:clrasm02@wsc.edu)
