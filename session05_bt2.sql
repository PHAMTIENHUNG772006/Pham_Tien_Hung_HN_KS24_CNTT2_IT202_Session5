drop database session05_bt2;
create database session05_bt2;
use session05_bt2;

create table customers (
	customer_id int primary key,
    full_name varchar(255) not null,
    emai varchar(255) unique not null,
    city varchar(255),
    status enum('active','inactive')
);


INSERT INTO customers (customer_id, full_name, emai, city, status) VALUES
(1, 'Nguyen Van An', 'an.nguyen@gmail.com', 'Ha Noi', 'active'),
(2, 'Tran Thi Binh', 'binh.tran@yahoo.com', 'Ho Chi Minh', 'active'),
(3, 'Le Minh Chau', 'chau.le@gmail.com', 'Da Nang', 'inactive'),
(4, 'Pham Quoc Dung', 'dung.pham@gmail.com', 'Can Tho', 'active'),
(5, 'Hoang Thi Lan', 'lan.hoang@yahoo.com', 'Hai Phong', 'inactive');

select * from customers;

select * from customers where city = 'Ho chi minh';

select * from customers where city = 'Ha noi' and status = 'active';

select * from customers order by full_name ;


