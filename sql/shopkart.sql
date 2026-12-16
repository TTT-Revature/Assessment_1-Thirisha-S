create database shopkart;
use shopkart;
create table customers (
    cus_id int primary key,
    name varchar(20) not null,
    city varchar(30),
    joined_on date
);
create table  products (
    p_id int primary key,
    name varchar(20) unique not null,
    category varchar(30),
    price decimal(10,2) check (price > 0)
);

create table orders (
    o_id int primary key,
    cus_id int,
    order_date date,
    status VARCHAR(20),

    foreign key (cus_id)
    references customers(cus_id),

    check (status in ('DELIVERED', 'SHIPPED', 'CANCELLED'))
);

CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    qty INT CHECK (qty > 0),

    PRIMARY KEY (order_id, product_id),

    FOREIGN KEY (order_id)
    REFERENCES orders(o_id),

    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);
show tables;
insert into customers values
(1, 'Anita', 'Chennai', '2025-01-10'),
(2, 'Ravi', 'Bengaluru', '2025-03-22'),
(3, 'Meena', 'Chennai', '2025-06-05'),
(4, 'Karthik', 'Hyderabad', '2025-08-18'),
(5, 'Divya', 'Pune', '2026-02-01');


insert into products values
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mouse', 'Electronics', 600),
(103, 'Desk Lamp', 'Home', 1200),
(104, 'Cookware', 'Home', 4200),
(105, 'Novel', 'Books', 350),
(106, 'Headphones', 'Electronics', 3500);

insert into orders values
(5001, 1, '2026-10-03', 'DELIVERED'),
(5002, 2, '2026-10-05', 'DELIVERED'),
(5003, 1, '2026-11-11', 'SHIPPED'),
(5004, 3, '2026-11-15', 'CANCELLED'),
(5005, 4, '2026-11-20', 'DELIVERED'),
(5006, 2, '2026-12-01', 'DELIVERED');

INSERT INTO order_items values
(5001, 101, 1),
(5001, 102, 1),
(5002, 102, 2),
(5002, 106, 1),
(5003, 103, 3),
(5004, 104, 1),
(5005, 105, 4),
(5005, 102, 1),
(5006, 101, 1);


insert into order_items
values (5001, 999, 1);

select c.cus_id, c.name, COALESCE(SUM(p.price * oi.qty), 0) AS total_revenue
from customers c
left join orders o
    on c.cus_id = o.cus_id
    and o.status != 'CANCELLED'

left join order_items oi
    ON o.o_id = oi.order_id

left join products p
    ON oi.product_id = p.product_id

group by c.cus_id, c.name

order by total_revenue DESC;

select
    p.category,
    p.name AS product_name,
    SUM(oi.qty) AS total_quantity

from products p

join order_items oi
    ON p.product_id = oi.product_id

join orders o
    ON oi.order_id = o.o_id

where o.status != 'CANCELLED'

group by p.category, p.product_id, p.name

order by p.category, total_quantity desc;


create view vw_mon_sales as
select
    date_format(o.order_date, '%y-%m') as sales_month,
    count(distinct o.o_id) as total_orders,
    sum(p.price * oi.qty) as total_revenue
from orders o
join order_items oi
    on o.o_id = oi.order_id
join products p
    on oi.product_id = p.product_id
where o.status != 'cancelled'
group by date_format(o.order_date, '%y-%m');

select * from vw_mon_sales;

select *
from vw_mon_sales
where total_revenue > 10000;