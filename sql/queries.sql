
INSERT INTO categories (label, description) VALUES
('Programming',          'Programming languages and coding'),
('Database',             'Database design, SQL and database systems'),
('Web Development',      'HTML, CSS, JavaScript and web technologies'),
('Networking',           'Computer networks and protocols'),
('Cybersecurity',        'Information security and cryptography'),
('Software Engineering', 'Good practices, design and project methods');


INSERT INTO books (title, author, isbn, publication_year, total_copies) VALUES
('JavaScript Basics',                      'John Smith',          '9781234567801', 2022, 5),
('Learning SQL',                           'Alan Beaulieu',       '9781234567802', 2020, 3),
('HTML and CSS',                           'Jon Duckett',         '9781234567803', 2011, 4),
('Python Programming',                     'Mark Lutz',           '9781234567804', 2013, 6),
('Computer Networks',                      'Andrew Tanenbaum',    '9781234567805', 2010, 2),
('Clean Code',                             'Robert C. Martin',    '9781234567806', 2008, 4),
('The Pragmatic Programmer',               'Andrew Hunt',         '9781234567807', 2019, 3),
('Designing Data-Intensive Applications',  'Martin Kleppmann',    '9781234567808', 2017, 2),
('MySQL Cookbook',                         'Paul DuBois',         '9781234567809', 2014, 3),
('Eloquent JavaScript',                    'Marijn Haverbeke',    '9781234567810', 2018, 4),
('CSS in Depth',                           'Keith J. Grant',      '9781234567811', 2018, 2),
('Computer Networking: Top-Down Approach', 'James Kurose',        '9781234567812', 2021, 3),
('Web Application Hackers Handbook',       'Dafydd Stuttard',     '9781234567813', 2011, 2),
('Applied Cryptography',                   'Bruce Schneier',      '9781234567814', 2015, 1),
('Learning PHP, MySQL and JavaScript',     'Robin Nixon',         '9781234567815', 2021, 3),
('Refactoring',                            'Martin Fowler',       '9781234567816', 2018, 2),
('Database System Concepts',               'Abraham Silberschatz','9781234567817', 2019, 3),
('You Dont Know JS',                       'Kyle Simpson',        '9781234567818', 2015, 2),
('Network Security Essentials',            'William Stallings',   '9781234567819', 2017, 2),
('Head First HTML5',                       'Eric Freeman',        '9781234567820', 2011, 2),
('Python Crash Course',                    'Eric Matthes',        '9781234567821', 2019, 5),
('Code Complete',                          'Steve McConnell',     '9781234567822', 2004, 2);


INSERT INTO members (last_name, first_name, email, telephone, registration_date, status) VALUES
('Cherdal',  'Achraf',  'achraf.cherdal@example.com',  '+212612345678', '2026-09-01', 'active'),
('Amrani',   'Youssef', 'youssef.amrani@example.com',  '+212623456789', '2026-09-03', 'active'),
('Alaoui',   'Sara',    'sara.alaoui@example.com',     '+212634567890', '2026-09-10', 'suspended'),
('Bennani',  'Omar',    'omar.bennani@example.com',    '+212645678901', '2026-09-15', 'active'),
('Idrissi',  'Salma',   'salma.idrissi@example.com',   '+212656789012', '2026-09-20', 'active'),
('Tazi',     'Karim',   'karim.tazi@example.com',      '+212667890123', '2026-10-01', 'active'),
('El Fassi', 'Lina',    'lina.elfassi@example.com',    '+212678901234', '2026-10-05', 'active'),
('Berrada',  'Hamza',   'hamza.berrada@example.com',   '+212689012345', '2026-10-10', 'suspended'),
('Chraibi',  'Nadia',   'nadia.chraibi@example.com',   '+212690123456', '2026-10-15', 'active'),
('Mansouri', 'Yassine', 'yassine.mansouri@example.com','+212601234567', '2026-11-01', 'active'),
('Lahlou',   'Imane',   'imane.lahlou@example.com',    '+212611223344', '2026-11-05', 'suspended'),
('Kettani',  'Reda',    'reda.kettani@example.com',    NULL,            '2026-12-01', 'active');


INSERT INTO book_categories (book_id, category_id) VALUES
(1,1),(1,3),
(2,2),
(3,3),
(4,1),
(5,4),
(6,1),(6,6),
(7,1),(7,6),
(8,2),(8,6),
(9,2),
(10,1),(10,3),
(11,3),
(12,4),
(13,5),(13,3),
(14,5),
(15,2),(15,3),(15,1),
(16,6),(16,1),
(17,2),
(18,1),(18,3),
(19,5),(19,4),
(20,3),
(21,1),
(22,6),(22,1);


INSERT INTO loans (loan_date, due_date, return_date, member_id, book_id) VALUES
-- 
('2026-10-05', '2026-10-19', '2026-10-18', 1, 1),
('2026-11-10', '2026-11-24', '2026-11-23', 1, 6),
('2026-10-12', '2026-10-26', '2026-10-25', 2, 1),
('2026-11-02', '2026-11-16', '2026-11-12', 2, 4),
('2026-10-30', '2026-11-13', '2026-11-13', 6, 8),
-- 
('2026-10-20', '2026-11-03', '2026-11-10', 1, 2),
('2026-09-15', '2026-09-29', '2026-10-06', 3, 5),
('2026-11-18', '2026-12-02', '2026-12-09', 4, 1),
('2026-11-05', '2026-11-19', '2026-11-30', 7, 9),
('2026-11-28', '2026-12-12', '2026-12-14', 9, 6),
-- 
('2026-11-20', '2026-12-04', NULL, 2, 3),
('2026-11-25', '2026-12-09', NULL, 5, 2),
('2026-10-01', '2026-10-15', NULL, 8, 10),
-- 
('2026-12-01', '2026-12-15', NULL, 1, 4),
('2026-12-08', '2026-12-22', NULL, 4, 6),
('2026-12-10', '2026-12-24', NULL, 5, 7),
('2026-12-03', '2026-12-17', NULL, 6, 1),
('2026-12-11', '2026-12-25', NULL, 10, 12);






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





