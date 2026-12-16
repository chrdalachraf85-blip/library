# Library database

A small MySQL project for a library lending system. It defines books, members, categories, and loans, includes sample records, and provides SQL examples for common reports and constraint checks.

## Requirements

- MySQL 8.0.16 or later (the schema uses `CHECK` constraints and a date expression as a default)
- A MySQL account allowed to create and drop databases

## Recreate the database

Run the scripts from the repository root, in this order:

1. Create the database and tables, and add the base categories:

   ```sh
   mysql -u root -p < sql/schema.sql
   ```

2. Load sample books, members, book-category links, and loans:

   ```sh
   mysql -u root -p library < sql/seed.sql
   ```

3. Connect to the database and run individual examples from `sql/queries.sql`:

   ```sh
   mysql -u root -p library
   ```

   Then paste a query at the MySQL prompt. The file includes examples expected to fail because they violate unique, check, or foreign-key constraints; these are demonstrations, not successful data changes.

> **Warning:** `sql/schema.sql` starts with `DROP DATABASE IF EXISTS library`. Running it deletes and recreates the existing `library` database. Back up any data you need first.

## Project files

```text
sql/
  schema.sql   Database and table definitions, plus base categories
  seed.sql     Sample books, members, classifications, and loans
  queries.sql  Select/report examples and intentional constraint failures
docs/
  diagram.png  Database relationship diagram
```

## Data model

![Library database relationship diagram](docs/diagram.png)

- `books` and `categories` have a many-to-many relationship through `book_categories`.
- `members` borrow books through `loans`; each loan records its loan date, due date, and optional return date.
- Foreign keys prevent deleting members or books referenced by loans. Book-category links are removed when their book or category is deleted.

The query examples cover active members, books with the most copies, loan history, members with multiple loans, and copy totals and averages by category.
