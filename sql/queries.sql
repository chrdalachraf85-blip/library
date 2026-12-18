




-- Show up to five members whose status is active.

select * from members
where status = "active"
limit 5;

-- Show the five books with the most total copies.

select * from books
order by total_copies desc
limit 5;

-- List every loan with the member's name and the loan dates.

SELECT l.id AS loan_id,m.first_name,m.last_name,l.loan_date,l.due_date,l.return_date FROM loans AS l
INNER JOIN members AS m ON l.member_id = m.id;

-- List returned loans with the member's name and the loan dates.

select l.id as loan_id,m.first_name,m.last_name,l.loan_date,l.due_date,l.return_date FROM loans AS l
left join members as m on m.id = l.member_id
where return_date is NOT NULL;

-- Show members who have at least two loans, along with their loan count.
select m.id,m.first_name,m.status,count(l.id) as "loans for member" from members as m
inner join loans as l on l.member_id = m.id
group by id
having count(l.id)>= 2;

-- Show the total number of copies across books in each category.
select c.id ,c.label, sum(b.total_copies) as "copies in category" from categories as c
inner join book_categories as bc on c.id = bc.category_id
inner join books as b on b.id = bc.book_id
group by c.id,c.label;

-- Show the rounded average number of copies per book in each category.
select c.id ,c.label, ROUND(avg(b.total_copies)) as "average in category" from categories as c
inner join book_categories as bc on c.id = bc.category_id
inner join books as b on b.id = bc.book_id
group by c.id,c.label;

-- this insert has 2 errors,a duplicated email wich need to be unique & invalid status wich need to be one of the two values 
INSERT INTO members (last_name, first_name, email, telephone, registration_date, status) 
VALUES("achraf","cherdal","achraf.cherdal@example.com",0773459970,"2020-01-01","deleted");
-- this is invalid because the isbn is  duplicated
INSERT INTO books (title, author, isbn)
VALUES ('Test Book', 'Test Author', '9781234567801');

-- it fail if member 5 has loans
DELETE FROM members
WHERE id = 5;





