drop database session05_bt6;
create database session05_bt6;
use session05_bt6;


create table products (
	product_id int primary key,
    product_name varchar(255) not null,
    price decimal(10,2) ,
    stock int,
    status enum('active', 'inactive') ,
    sold_quantity int 
);


insert into products
values
(6, 'smartphone', 18500000.00, 5, 'active', 15),
(7, 'tablet', 12500000.00, 5, 'active', 8),
(8, 'tai nghe bluetooth', 2500000.00, 7, 'active', 30),
(9, 'chuot khong day', 850000.00, 7, 'active', 25),
(10, 'ban phim co', 2200000.00, 7, 'active', 12),
(11, 'tu lanh', 28900000.00, 3, 'active', 4),
(12, 'may giat', 21500000.00, 3, 'active', 6),
(13, 'lo vi song', 4500000.00, 3, 'inactive', 7),
(14, 'nuoc suoi', 8000.00, 45, 'active', 200),
(15, 'mi goi', 3500.00, 45, 'active', 500),
(16, 'nuoc ngot', 10000.00, 45, 'active', 150),
(17, 'binh nuoc', 120000.00, 45, 'active', 40),
(18, 'the nho', 450000.00, 7, 'active', 60),
(19, 'usb 64gb', 350000.00, 7, 'inactive', 35),
(20, 'o cung di dong', 1950000.00, 7, 'active', 18);


select * from products order by sold_quantity desc limit 10;

select * from products order by price limit 5 offset 10 ;


select * from products where price < 2000000 order by sold_quantity desc;


