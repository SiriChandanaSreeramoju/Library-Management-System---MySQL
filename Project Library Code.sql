create database Library;
use Library;

-- Table Publisher
create table publisher(
publisher_name varchar(100) primary key,
address varchar(100),
phone varchar(20)
);

select * from publisher;

-- Table Books
create table books(
book_id int primary key,
title varchar(50),
publisher_name varchar(100),
foreign key (publisher_name) references publisher(publisher_name)
);

select * from books;

-- Table Authors
create table authors(
book_id int,
author_name varchar(100),
primary key(book_id, author_name),
foreign key (book_id) references books(book_id)
);

select * from authors;

-- Table Library
create table library_branch(
branch_id int primary key auto_increment,
branch_name varchar(100),
address varchar(200)
);

select * from library_branch;

-- Table Book Copies
create table book_copies(
book_id int,
branch_id int,
no_of_copies int,
primary key(book_id, branch_id),
foreign key(book_id) references books(book_id),
foreign key(branch_id) references library_branch(branch_id)
);

select * from book_copies;

-- Table Borrower
create table borrower(
card_no int primary key,
name varchar(200),
address varchar(200),
phone varchar(20)
);

select * from borrower;

-- Table Book_Loans
create table book_loans(
book_id int,
branch_id int,
card_no int,
date_out date,
due_date date,
primary key (book_id,branch_id,card_no),
foreign key (book_id) references books(book_id),
foreign key (branch_id) references library_branch(branch_id),
foreign key (card_no) references borrower(card_no)
);

select * from book_loans;

-- 1. How many copies of the book titled "The Lost Tribe" are owned by the library branch whose name is "Sharpstown"?
SELECT 
    bc.no_of_copies
FROM
    books b
        JOIN
    book_copies bc ON b.book_id = bc.book_id
        JOIN
    library_branch lb ON bc.branch_id = lb.branch_id
WHERE
    b.title = 'The Lost Tribe'
        AND lb.branch_name = 'Sharpstown';

-- 2. How many copies of the book titled "The Lost Tribe" are owned by each library branch?
SELECT 
    lb.branch_name, bc.no_of_copies
FROM
    books b
        JOIN
    book_copies bc ON b.book_id = bc.book_id
        JOIN
    library_branch lb ON bc.branch_id = lb.branch_id
WHERE
    b.title = 'The Lost Tribe';

-- 3. Retrieve the names of all borrowers who do not have any books checked out.
SELECT br.name
 FROM borrower br
 LEFT JOIN book_loans bl ON br.card_no = bl.card_no
 WHERE bl.card_no IS NULL;
 
 -- 4. For each book that is loaned out from the "Sharpstown" branch and whose DueDate is 2/3/18, retrieve the book title, the borrower's name, and the borrower's address.
 SELECT 
    b.title, br.name, br.address
FROM
    books b
        JOIN
    book_loans bl ON b.book_id = bl.book_id
        JOIN
    borrower br ON bl.card_no = br.card_no
        JOIN
    library_branch lb ON bl.branch_id = lb.branch_id
WHERE
    lb.branch_name = 'Sharpstown'
        AND bl.due_date = '0002-03-18';
        
-- 5. For each library branch, retrieve the branch name and the total number of books loaned out from that branch.
SELECT lb.branch_name, COUNT(bl.book_id) AS No_Of_Books_Loaned_Out
 FROM library_branch lb
 JOIN book_loans bl ON lb.branch_id = bl.branch_id
 GROUP BY lb.branch_id, lb.branch_name;

-- 6. Retrieve the names, addresses, and number of books checked out for all borrowers who have more than five books checked out.

SELECT 
    br.name,
    br.address,
    COUNT(b.book_id) AS No_Of_Books_Checked_Out
FROM
    books b
        JOIN
    borrower br
GROUP BY br.name , br.address
HAVING COUNT(b.book_id) > 5;

-- 7. For each book authored by "Stephen King", retrieve the title and the number of copies owned by the library branch whose name is "Central".

SELECT 
    b.title, bc.no_of_copies
FROM
    books b
        JOIN
    book_copies bc ON b.book_id = bc.book_id
        JOIN
    library_branch lb ON lb.branch_id = bc.branch_id
        JOIN
    authors a ON a.book_id = b.book_id
WHERE
    a.author_name = 'Stephen King'
        AND lb.branch_name = 'Central';






























