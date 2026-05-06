create database ss11;
use ss11;

-- 1. Tạo bảng Danh mục
CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(50)
);

-- 2. Tạo bảng Sản phẩm
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    category_id INT,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

-- 3. Thêm dữ liệu mẫu
INSERT INTO categories (category_id, category_name) VALUES
(1, 'Điện thoại'),
(2, 'Laptop');

INSERT INTO products (product_id, category_id, product_name, price) VALUES
(1, 1, 'iPhone 15 Pro', 1000.00),
(2, 1, 'Samsung Galaxy S24', 900.00),
(3, 2, 'MacBook Pro M3', 2000.00);

-- các thao tác làm việc với store procedure
-- 1.đổi kí tự ngăn cách
delimiter $$

-- 2. khởi tạo thủ tục
create procedure get_all_product ()

-- 3. bắt đầu khối lệnh thực thi
begin
	-- phạm vi viết các câu lệnh sql
    select * from products;

-- 4. kết thúc khối lệnh
end $$
delimiter ;

-- thực thi
call get_all_product()

-- tìm kiếm sản phẩm theo danh mục
-- tham số in
delimiter $$
create procedure search_pro_by_cat (
	in cat_id int
)

begin
	select * from products
    where category_id = cat_id; -- tham số định nghĩa ko được giống với cột điều kiện
end $$
delimiter ;

-- truyền vào id của danh mục cần tìm kiếm
call search_pro_by_cat(2)

-- lấy thông tin sản phẩm theo id của nó 
delimiter $$
create procedure search_pro_by_pro (
	in pro_id int
)

begin
	select * from products
    where product_id = pro_id; 
end $$
delimiter ;

call search_pro_by_pro(3)

-- tham số out
-- lấy ra giá của danh mục lớn nhất 

delimiter $$

create procedure get_max_price_by_cat (
	in c_cat_id int,
    out p_max_price decimal (10, 2)
)
begin
	select max(price) into p_max_price 
    from products 
    where category_id = c_cat_id;
end $$
delimiter ;
call get_max_price_by_cat(1, @max_price);

select @max_price;


-- đếm số lượng sp đang có trong pro theo cat
delimiter $$

create procedure count_pro_by_cat (
	in cat_id int,
    out count_pro int
)

begin
	select count(product_id) into count_pro 
    from products 
    where category_id = cat_id;
end $$

call count_pro_by_cat (1, @count_pro);

select @count_pro;

-- viết procedure để thêm mới 1 sản phẩm
delimiter $$

create procedure create_pro (
	pro_id int,
    cat_id int,
    pro_name varchar (100),
    p_price decimal (10, 2)
)

begin 
	insert into products (product_id, category_id, product_name, price)
	values (pro_id, cat_id, pro_name, p_price);
end $$

call create_pro (5, 1, 'áo nhông nam', 20000);

-- if else 
-- thực hiện kiểm tra sản phẩm theo tiêu chí sau với sp có gái > 500 thì in giá cao ngược lại in giá thấp
-- tạo biến để lưu trữ kết quả

delimiter $$
create procedure check_pro_price ()

begin
	-- khai báo biến lưu trữ kết quả trả về
	declare result 
	select product_id, product_name, price
    from products;
end $$