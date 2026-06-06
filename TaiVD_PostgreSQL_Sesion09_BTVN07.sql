create database session09;

create schema btvn07;

set search_path to btvn07;

create table customers
(
    customer_id serial primary key,
    name        varchar(100),
    email       varchar(150)
);

create table orders
(
    order_id    serial primary key,
    customer_id int,
    amount      numeric,
    order_date  timestamp default now()
);

insert into customers (name, email)
values ('nguyễn văn a', 'nva@example.com'),
       ('trần thị b', 'ttb@example.com');


--1. Tạo Procedure add_order(p_customer_id INT, p_amount NUMERIC) để thêm đơn hàng
--2. Kiểm tra nếu customer_id không tồn tại trong bảng Customers, sử dụng RAISE EXCEPTION để báo lỗi
--3. Nếu khách hàng tồn tại, thêm bản ghi mới vào bảng Orders
create or replace procedure add_order(p_customer_id int, p_amount numeric)
    language plpgsql
as
$$
declare
    v_check_id      int;
    v_customer_name varchar;
begin
    select customer_id, name
    into v_check_id, v_customer_name
    from customers
    where customer_id = p_customer_id;

    if not found then
        raise exception 'Không tìm thấy khách hàng có id: %', p_customer_id;
    end if;

    insert into orders (customer_id, amount)
    values (p_customer_id, p_amount);

    raise notice 'Đã tạo thành công đơn hàng %đ cho khách hàng: %', p_amount, v_customer_name;
end;
$$;

call add_order(2, 5000000);
call add_order(5, 2000000);

select *
from customers;
select *
from orders;