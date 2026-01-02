drop database session05_bt3;
create database session05_bt3;
use session05_bt3;
create table orders(
	order_id int primary key,
    customer_id int not null,
    total_amount decimal(10,2) not null,
    order_date date,
    status enum('pending','completed','cancelled')
);

insert into orders (order_id, customer_id, total_amount, order_date, status)
values
(1, 101, 15000000.00, '2024-12-01', 'pending'),
(2, 102, 27500000.50, '2024-12-02', 'completed'),
(3, 103, 9800000.00,  '2024-12-03', 'cancelled'),
(4, 101, 32000000.75, '2024-12-04', 'completed'),
(5, 104, 4500000.00,  '2025-12-06', 'pending'),
(6, 105, 4760000.00,  '2025-12-05', 'pending');

select * from orders;

select * from orders where total_amount > 5000000;

select * from orders order by order_date desc limit 5;

select * from orders where status = 'completed' order by total_amount desc ;


