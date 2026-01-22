create table inventory (
	product_id serial primary key,
	product_name varchar(100),
	quantity int
);

insert into inventory (product_name, quantity) values
('Laptop Dell', 5),
('Laptop HP', 4),
('Laptop Lenovo', 7),
('Laptop Asus', 2),
('Laptop Xiaomi', 3);

-- Viết một Procedure có tên check_stock(p_id INT, p_qty INT) để:
-- Kiểm tra xem sản phẩm có đủ hàng không
-- Nếu quantity < p_qty, in ra thông báo lỗi bằng RAISE EXCEPTION ‘Không đủ hàng trong kho’
create or replace procedure check_stock (p_id int, p_qty int)
language plpgsql
as $$
declare current_quantity int;
begin
select quantity into current_quantity from inventory
where product_id = p_id;
if current_quantity is null then
raise exception 'Sản phẩm không tông tại trong kho';
end if;
if current_quantity < p_qty then 
raise exception 'Không đủ hàng trong kho';
end if;
end;
$$;

-- Gọi Procedure với các trường hợp
-- Một sản phẩm có đủ hàng
call check_stock(1, 4);
-- Một sản phẩm không đủ hàng
call check_stock(1, 7);