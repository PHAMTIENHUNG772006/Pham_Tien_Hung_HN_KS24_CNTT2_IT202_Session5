drop database session05_bt1;
create database session05_bt1;
use session05_bt1;

create table products (
	product_id int primary key,
    product_name varchar(255) not null,
    price decimal(10,2) ,
    stock int,
    status enum('active', 'inactive') 
);


insert into products

values (1,'laptop',30355000.00,3,'active') ,
(2,'ti vi',43554000.00,3,'active') ,
(3,'red bull',35330000.00,13,'inactive') ,
(4,'coca cola',100000.00,45,'active') ,
(5,'HDPE',30000.00,123,'active') 
;

select * from products;

select * from products  where status = 'active';


select * from products where price > 100000.00 ;


select * from products order by price asc;








