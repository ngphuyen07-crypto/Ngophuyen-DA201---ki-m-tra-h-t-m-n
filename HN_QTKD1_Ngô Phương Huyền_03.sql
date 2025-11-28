-- Phần I : THIẾT KẾ VÀ KHỞI TẠO CSDL (20 điểm)
-- Câu 1. Tạo CSDL và các bảng (10 điểm)
create database SalesDB;
use SalesDB;

create table customers(
	customer_id INT primary key auto_increment,
	customer_name VARCHAR(100) not null,
	email VARCHAR(100) not null unique,
	phone VARCHAR(15),
	address VARCHAR(255)
);

create table products(
	product_id INT primary key auto_increment,
	product_name VARCHAR(100) not null,
	price DECIMAL(10, 2) check(price > 0),
	category VARCHAR(50)
);

create table orders(
	order_id INT primary key auto_increment,
	customer_id INT,
    foreign key(customer_id) references customers(customer_id),
	product_id INT, 
    foreign key(product_id) references products(product_id),
	quantity INT check(quantity > 0),
	order_date DATE
);

-- Câu 2: Thêm dữ liệu (10 điểm)
-- Thêm dữ liệu vào bảng customers
insert into customers (customer_name, email, phone, address)
values ('Nguyen Van An', 'an.nguyen@email.com', '0901111111', 'Ha Noi'),
('Tran Thi Binh', 'binh.tran@email.com', '0902222222', 'TP HCM'),
('Le Van Cuong', 'cuong.le@email.com', '0903333333', 'Da Nang'),
('Pham Thi Dung', 'dung.pham@email.com', '0904444444', 'Ha Noi'),
('Hoang Van Em', 'em.hoang@email.com', '0905555555', 'Can Tho'),
('Do Thi Hoa', 'hoa.do@email.com', '0906666666', 'Hai Phong'),
('Vu Van Giang', 'giang.vu@email.com', '0907777777', 'TP HCM'),
('Bui Thi Hang', 'hang.bui@email.com', '0908888888', 'Ha Noi'),
('Ngo Van Hung', 'hung.ngo@email.com', '0909999999', 'Thanh Hoa'),
('Trinh Thi Khoi', 'khoi.trinh@email.com', '0910000000', 'Nghe An');

-- Thêm dữ liệu vào bảng products
insert into products (product_name, price, category)
values ('Laptop Dell XPS', 25000000, 'Dien Tu'),
('iPhone 15 Pro', 30000000, 'Dien Tu'),
('Ao Thun Nam', 200000, 'Thoi Trang'),
('Giay The Thao', 1500000, 'Thoi Trang'),
('Tu Lanh Samsung', 12000000, 'Dien Lanh'),
('May Giat LG', 9000000, 'Dien Lanh'),
('Ban Phim Co', 1500000, 'Phu Kien'),
('Chuot Khong Day', 500000, 'Phu Kien'),
('Noi Com Dien', 800000, 'Gia Dung'),
('Tai Nghe Bluetooth', 2500000, 'Phu Kien');

-- Thêm dữ liệu vào bảng orders
insert into orders (customer_id, product_id, quantity, order_date)
values (1, 1, 1, '2024-01-10'),
(2, 2, 1, '2024-01-11'),
(3, 3, 5, '2024-01-12'),
(4, 4, 2, '2024-01-13'),
(5, 5, 1, '2024-01-14'),
(6, 6, 1, '2024-01-15'),
(7, 7, 3, '2024-01-16'),
(8, 8, 10, '2024-01-17'),
(9, 9, 2, '2024-01-18'),
(10, 10, 4, '2024-01-19');

-- PHẦN 2: THAO TÁC DỮ LIỆU (DML) - (15 điểm)
-- Câu 3: Cập nhật dữ liệu (10 điểm)
-- Cập nhật giá (price) của sản phẩm "iPhone 15 Pro" thành 32000000.
set sql_safe_updates = 0;
update products
set price = 32000000
where product_name like 'iPhone 15 Pro';

-- Cập nhật số lượng (quantity) trong đơn hàng của khách hàng có customer_id = 1 thành 2.
update orders
set quantity = 2
where customer_id = 1;

-- Câu 4: Cập nhật dữ liệu (5 điểm)
-- Xóa các đơn hàng trong bảng Orders có số lượng (quantity) bằng 10.
delete from  Orders
where quantity = 10;

-- Xóa sản phẩm có tên "Chuot Khong Day" khỏi bảng Products
delete from products
where product_name like 'Chuot Khong Day';

-- PHẦN 3: TRUY VẤN DỮ LIỆU
-- Câu 5: Truy vấn cơ bản (20 điểm)
-- Lấy ra danh sách khách hàng sống tại địa chỉ (address) là "TP HCM".
select *
from customers
where address like 'TP HCM';

-- Lấy ra danh sách các sản phẩm thuộc danh mục (category) là "Dien Tu"
select *
from products
where category like 'Dien Tu"';

-- Lấy ra các sản phẩm có giá (price) lớn hơn 10,000,000.
select *
from products
where price > 10000000;

-- Tìm kiếm các khách hàng có tên chứa chữ "Dung".
select *
from customers
where customer_name like '%dung%';

-- Lấy ra 5 đơn hàng được đặt gần đây nhất
select *
from orders
order by order_date desc
limit 5;

-- Câu 6: Truy vấn nhiều bảng (20 điểm)
-- Lấy ra danh sách gồm: Tên khách hàng (customer_name), Tên sản phẩm (product_name), Số lượng (quantity) và Ngày đặt (order_date).
select customer_name, product_name, quantity, order_date
from customers c join orders o on c.customer_id = o.customer_id join products p on o.product_id = p.product_id;

-- Lấy ra tên sản phẩm và giá tiền của các đơn hàng mà khách hàng "Nguyen Van An" đã đặt.
select product_name, sum(price * quantity) as total_amount
from customers c join orders o on c.customer_id = o.customer_id join products p on o.product_id = p.product_id
where customer_name like 'Nguyen Van An'
group by product_name;

-- Hiển thị tên khách hàng và tổng tiền của đơn hàng (Gợi ý: quantity * price và đặt tên cột là TotalAmount).
select customer_name, sum(price * quantity) as total_amout
from customers c join orders o on c.customer_id = o.customer_id join products p on o.product_id = p.product_id
group by customer_name;

-- Hiển thị danh sách các sản phẩm chưa có ai đặt hàng
select *
from customers c right join orders o on c.customer_id = o.customer_id right join products p on o.product_id = p.product_id
where o.quantity = 0;

-- Câu 7: Truy vấn gom nhóm (15 điểm)
-- Thống kê số lượng khách hàng theo từng tỉnh/thành phố (address).
select address, count(customer_id) as count_customer
from customers
group by address;

-- Thống kê số lượng sản phẩm có trong mỗi danh mục (category).
select category, count(product_id) as count_product
from products
group by category;

-- Tìm những tỉnh/thành phố (address) có từ 2 khách hàng trở lên.
select address, count(customer_id)
from customers
group by address
having count(customer_id) >= 2;

-- Câu 8: Truy vấn lồng (10 điểm)
-- Tìm thông tin những sản phẩm (product_name, price) có giá bán cao nhất cửa hàng.
select product_name, price
from products
where price =
(select max(price)
from products);

-- Lấy ra danh sách những khách hàng không mua sản phẩm nào.
select c.customer_name 
from customers c
where c.customer_id not in (select customer_id from orders);



























