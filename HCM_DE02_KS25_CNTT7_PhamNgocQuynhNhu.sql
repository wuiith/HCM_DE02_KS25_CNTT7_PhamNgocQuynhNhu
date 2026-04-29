create database librarymanagement;
use librarymanagement;

create table book (
    book_id int auto_increment primary key,
    book_name varchar(100),
    author varchar(100),
    publish_year int,
    quantity int
);

create table reader (
    reader_id int auto_increment primary key,
    name_user varchar(100),
    email varchar(100),
    phone varchar(20),
    birthdate date
);

create table borrow_card (
    card_id int auto_increment primary key,
    reader_id int,
    borrow_date date,
    return_date date,
    foreign key (reader_id) references reader(reader_id)
);

create table borrow_detail (
    card_id int,
    book_id int,
    status_borrow varchar(20),
    fee decimal(10,2),
    primary key (card_id, book_id),
    foreign key (card_id) references borrow_card(card_id),
    foreign key (book_id) references book(book_id)
);

alter table reader
add address varchar(255);

alter table book
change publish_year NamPhatHanh int;

insert into book (book_name, author, NamPhatHanh, quantity) values
('Lập trình SQL căn bản', 'Nguyễn Văn A', 2020, 10),
('Dế mèn phiêu lưu ký', 'Tô Hoài', 2015, 5),
('Tôi thấy hoa vàng', 'Nguyễn Nhật Ánh', 2018, 7),
('Mắt biếc', 'Nguyễn Nhật Ánh', 2019, 6),
('Nhà giả kim', 'Paulo Coelho', 2016, 8);

insert into reader (name_user, email, phone, birthdate, address) values
('An', 'an@gmail.com', '0123', '2000-01-01', 'HCM'),
('Bình', null, '0456', '2001-02-02', 'HN'),
('Cường', 'cuong@gmail.com', '0789', '1999-03-03', 'DN'),
('Dung', 'dung@gmail.com', '0111', '2002-04-04', 'CT'),
('Em', null, '0222', '2003-05-05', 'HP');

insert into borrow_card (reader_id, borrow_date, return_date) values
(1, '2026-04-01', '2026-04-10'),
(2, '2026-04-05', '2026-04-12'),
(3, '2026-04-07', '2026-04-15'),
(1, '2026-03-01', '2026-03-10'),
(4, '2026-04-20', '2026-04-25');

insert into borrow_detail (card_id, book_id, status_borrow, fee) values
(1, 1, 'Mới', 5000),
(1, 2, 'Cũ', 3000),
(2, 3, 'Mới', 4000),
(3, 1, 'Cũ', 2000),
(5, 4, 'Mới', 6000);

set sql_safe_updates = 0;

update book
set quantity = quantity + 5
where author = 'Nguyễn Nhật Ánh';

delete from reader
where email is null;

select *
from book
where NamPhatHanh between 2015 and 2023;

select name_user, reader_id
from reader
where reader_id in (
    select reader_id
    from borrow_card
    where month(borrow_date) = 4
      and year(borrow_date) = 2026
);

select book_name
from book
where book_id in (
    select book_id
    from borrow_detail
    where card_id = 1
);

select name_user, phone
from reader
where reader_id in (
    select reader_id
    from borrow_card
    where card_id in (
        select card_id
        from borrow_detail
        where book_id = (
            select book_id
            from book
            where book_name = 'Lập trình SQL căn bản'
        )
    )
);