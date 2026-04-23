create database HN_KS25_CNTT1_NguyenHaiDuong;
use HN_KS25_CNTT1_NguyenHaiDuong;

-- Cau 1
create table category (
	category_id int primary key auto_increment,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

create table book (
	book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    status INT DEFAULT 1,
    publish_date DATE,
    price DECIMAL(10, 2),
    category_id INT,
	FOREIGN KEY (category_id) references category (category_id)
);

create table bookOrder (
	order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    book_id INT,
    FOREIGN KEY (book_id) references book (book_id),
    order_date DATE DEFAULT (CURRENT_DATE),
    delivery_date DATE
);

-- Cau 2
alter table book
add author_name VARCHAR(100) NOT NULL;

alter table bookOrder
modify customer_name VARCHAR(200) NOT NULL,
add constraint check(delivery_date >= order_date);

-- Cau 3.1
insert category(category_name, description)
values ('IT & Tech', 'Sách lập trình'),
('Business', 'Sách kinh doanh'),
('Novel', 'Tiểu thuyết');

insert book(title, status, publish_date, price, category_id, author_name)
values ('Clean Code', 1, '2020-05-10', 500000, 1, 'Robert C.Martin'),
('Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
('JavaScript Nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
('Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');

insert bookOrder(order_id, customer_name, book_id, order_date, delivery_date)
value (101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
(102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
(103, 'Le Hoang Yen', 4, '2025-03-12', NULL);

-- Cau 3.2
update book
set price = price + 50000
where category_id = 1;

update bookOrder
set delivery_date = '2025-12-31'
where delivery_date is NULL;

-- Cau 3.3
delete from bookOrder
where order_date < '2025-02-01';

-- Cau 4
select
	title,
    author_name,
    case
		when status = 1 then 'Còn hàng'
        when status = 0 then 'Hết hàng'
	end as status_name
from book;

select
	upper(title) as upper_title,
    year(now()) - year(publish_date) as lifespan
from book;

select b.title, b.price, c.category_name
from book b
inner join category c
on c.category_id = b.category_id;

select title, price
from book
order by price desc
limit 2;