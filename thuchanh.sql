
create database thuchanh;
use thuchanh;

-- tạo bảng
create table Categories (
    category_id int primary key auto_increment,
    category_name varchar(100) not null unique
);

create table Products (
    product_id int primary key auto_increment,
    product_name varchar(100),
    price decimal(10,2) not null ,
    stock int check( stock >= 0) default 0,
    category_id int,
    foreign key (category_id) references Categories(category_id)
);

 -- thêm dữ liệu 2 bảng
insert into Categories (category_name) values
('điện tử'),
('thời trang');

insert into Products (product_name, price, stock, category_id) values
('iphone 15', 25000000, 10, 1),
('samsung s23', 20000000, 5, 1),
('áo sơ mi nam', 500000, 50, 2),
('giày thể thao', 1200000, 20, 2);

-- sửa giá sản phẩm ip15
update Products 
set price = 26000000
where product_name = 'iphone 15';

 -- tăng số lượng stock sản phẩm của danh mục điện tử kho lên 10
update Products
set stock = stock + 10
where category_id = 1;

-- xóa sản phẩm có product_id = 4
delete from Products
where product_id = 4;

-- xóa tất cả các sản phẩm có giá nhỏ hơn 1,000,000
delete from Products
where price < 1000000 ;

-- lấy ra tất cả sản phẩm của Products
select * from Products;

-- lấy ra các sản phẩm có số lượng lớn hơn 15
select * from Products
where stock > 15;

-- lấy ra danh sách các sản phẩm có giá nằm trong khoảng từ 1,000,000 đến 25,000,000
select * from Products
where price between 1000000 and 25000000 ;

-- lấy ra những sản phẩm mà tên không phải là "iPhone 15" và vẫn còn hàng trong kho (stock > 0)
select * from Products
where product_name != 'iphone 15' and stock > 0;

-- lấy ra các sản phẩm không thuộc danh mục 1 và có giá lớn hơn 500,000
select * from Products 
where category_id != 1 and price > 500000;

drop database thuchanh;
