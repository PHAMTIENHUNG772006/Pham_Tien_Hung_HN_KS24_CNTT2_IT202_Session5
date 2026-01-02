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
(4, 104, 32000000.75, '2024-12-04', 'completed'),
(5, 105, 4500000.00,  '2024-12-05', 'pending'),

(6, 106, 7600000.00,  '2024-12-06', 'completed'),
(7, 107, 12500000.00, '2024-12-07', 'pending'),
(8, 108, 5400000.00,  '2024-12-08', 'cancelled'),
(9, 109, 19800000.00, '2024-12-09', 'completed'),
(10,110, 8700000.00,  '2024-12-10', 'pending'),

(11,111, 13400000.00, '2024-12-11', 'completed'),
(12,112, 6600000.00,  '2024-12-12', 'pending'),
(13,113, 22400000.00, '2024-12-13', 'completed'),
(14,114, 4300000.00,  '2024-12-14', 'cancelled'),
(15,115, 15900000.00, '2024-12-15', 'pending'),

(16,116, 28500000.00, '2024-12-16', 'completed'),
(17,117, 9100000.00,  '2024-12-17', 'pending'),
(18,118, 4800000.00,  '2024-12-18', 'completed'),
(19,119, 17200000.00, '2024-12-19', 'pending'),
(20,120, 3600000.00,  '2024-12-20', 'cancelled');


select * from orders where status = 'completed' order by total_amount desc ;

select * from orders where total_amount > 5000000;


select * from orders order by order_date desc limit 5;


select * from orders where status = 'completed' order by total_amount desc;