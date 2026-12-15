DROP DATABASE IF EXISTS library;
CREATE DATABASE library CHARACTER SET utf8mb4;
USE library;

CREATE TABLE categories (
  id          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  label       VARCHAR(100) NOT NULL,
  description TEXT,
  PRIMARY KEY (id),
  UNIQUE (label)
);

CREATE TABLE books (
  id               INT UNSIGNED NOT NULL AUTO_INCREMENT,
  title            VARCHAR(255) NOT NULL,
  author           VARCHAR(150) NOT NULL,
  isbn             CHAR(13)     NOT NULL,
  publication_year SMALLINT,
  total_copies     INT UNSIGNED NOT NULL DEFAULT 1,
  PRIMARY KEY (id),
  UNIQUE (isbn),
  CONSTRAINT ck_books_year   CHECK (publication_year BETWEEN 1450 AND 2100),
  CONSTRAINT ck_books_copies CHECK (total_copies >= 0)
);

CREATE TABLE members (
  id                INT UNSIGNED NOT NULL AUTO_INCREMENT,
  last_name         VARCHAR(80)  NOT NULL,
  first_name        VARCHAR(80)  NOT NULL,
  email             VARCHAR(150) NOT NULL,
  telephone         VARCHAR(20),
  registration_date DATE         NOT NULL DEFAULT (CURRENT_DATE),
  status            VARCHAR(10)  NOT NULL DEFAULT 'active',
  PRIMARY KEY (id),
  UNIQUE (email),
  CONSTRAINT ck_members_status CHECK (status IN ('active', 'suspended'))
);

CREATE TABLE loans (
  id          INT UNSIGNED NOT NULL AUTO_INCREMENT,
  loan_date   DATE NOT NULL,
  due_date    DATE NOT NULL,
  return_date DATE NULL,
  member_id   INT UNSIGNED NOT NULL,
  book_id     INT UNSIGNED NOT NULL,
  PRIMARY KEY (id),
  FOREIGN KEY (member_id) REFERENCES members (id)
    ON DELETE RESTRICT,
  FOREIGN KEY (book_id) REFERENCES books (id)
    ON DELETE RESTRICT,
  CONSTRAINT ck_loans_due    CHECK (due_date >= loan_date),
  CONSTRAINT ck_loans_return CHECK (return_date IS NULL OR return_date >= loan_date)
);

CREATE TABLE book_categories (
  book_id     INT UNSIGNED NOT NULL,
  category_id INT UNSIGNED NOT NULL,
  PRIMARY KEY (book_id, category_id),
  FOREIGN KEY (book_id) REFERENCES books (id)
    ON DELETE CASCADE,
  FOREIGN KEY (category_id) REFERENCES categories (id)
    ON DELETE CASCADE
);
