CREATE DATABASE flipkart_;
use flipkart_;
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL,
    phone BIGINT UNIQUE,
    gender VARCHAR(10),
    registration_date DATE
);
CREATE TABLE categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);
CREATE TABLE brands (
    brand_id INT PRIMARY KEY AUTO_INCREMENT,
    brand_name VARCHAR(100) NOT NULL
);

CREATE TABLE sellers (
    seller_id INT PRIMARY KEY AUTO_INCREMENT,
    seller_name VARCHAR(100),
    email VARCHAR(100),
    phone BIGINT,
    city VARCHAR(50),
    seller_rating DECIMAL(2,1)
);

CREATE TABLE addresses (
    address_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    address_type VARCHAR(20),
    door_no VARCHAR(20),
    street_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    pincode BIGINT,
    
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(200),
    category_id INT,
    brand_id INT,
    seller_id INT,
    actual_price DECIMAL(10,2),
    selling_price DECIMAL(10,2),
    discount_percent INT,
    product_rating DECIMAL(2,1),
    stock_status VARCHAR(50),

    FOREIGN KEY(category_id)
    REFERENCES categories(category_id),

    FOREIGN KEY(brand_id)
    REFERENCES brands(brand_id),

    FOREIGN KEY(seller_id)
    REFERENCES sellers(seller_id)
);

CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT,
    stock_quantity INT,
    warehouse_city VARCHAR(50),
    updated_date DATE,

    FOREIGN KEY(product_id)
    REFERENCES products(product_id)
);

CREATE TABLE cart (
    cart_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    created_date DATE,

    FOREIGN KEY(customer_id)
    REFERENCES customers(customer_id)
);


CREATE TABLE cart_items (
    cart_item_id INT PRIMARY KEY AUTO_INCREMENT,
    cart_id INT,
    product_id INT,
    quantity INT,
    total_price DECIMAL(10,2),

    FOREIGN KEY(cart_id)
    REFERENCES cart(cart_id),

    FOREIGN KEY(product_id)
    REFERENCES products(product_id)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    order_status VARCHAR(50),

    FOREIGN KEY(customer_id)
    REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    product_id INT,
    quantity INT,
    subtotal DECIMAL(10,2),

    FOREIGN KEY(order_id)
    REFERENCES orders(order_id),

    FOREIGN KEY(product_id)
    REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_method VARCHAR(50),
    amount DECIMAL(10,2),
    payment_status VARCHAR(50),
    transaction_id VARCHAR(100),
    payment_date DATE,

    FOREIGN KEY(order_id)
    REFERENCES orders(order_id)
);

CREATE TABLE shipping (
    shipping_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    courier_partner VARCHAR(100),
    tracking_id VARCHAR(100),
    shipped_date DATE,
    expected_delivery DATE,
    delivery_status VARCHAR(50),

    FOREIGN KEY(order_id)
    REFERENCES orders(order_id)
);

CREATE TABLE reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    rating INT CHECK(rating BETWEEN 1 AND 5),
    review_text VARCHAR(255),
    review_date DATE,

    FOREIGN KEY(customer_id)
    REFERENCES customers(customer_id),

    FOREIGN KEY(product_id)
    REFERENCES products(product_id)
);

CREATE TABLE wishlist (
    wishlist_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    added_date DATE,

    FOREIGN KEY(customer_id)
    REFERENCES customers(customer_id),

    FOREIGN KEY(product_id)
    REFERENCES products(product_id)
);

INSERT INTO customers
(customer_name,email,password,phone,gender,registration_date)
VALUES
('Arun Kumar','arun1@gmail.com','Arun@123',9876543201,'Male','2025-01-01'),
('Priya Sharma','priya2@gmail.com','Priya@123',9876543202,'Female','2025-01-02'),
('Rahul Verma','rahul3@gmail.com','Rahul@123',9876543203,'Male','2025-01-03'),
('Sneha Reddy','sneha4@gmail.com','Sneha@123',9876543204,'Female','2025-01-04'),
('Karthik Raj','karthik5@gmail.com','Karthik@123',9876543205,'Male','2025-01-05'),
('Divya Nair','divya6@gmail.com','Divya@123',9876543206,'Female','2025-01-06'),
('Vikram Singh','vikram7@gmail.com','Vikram@123',9876543207,'Male','2025-01-07'),
('Anjali Gupta','anjali8@gmail.com','Anjali@123',9876543208,'Female','2025-01-08'),
('Rohit Kumar','rohit9@gmail.com','Rohit@123',9876543209,'Male','2025-01-09'),
('Meera Iyer','meera10@gmail.com','Meera@123',9876543210,'Female','2025-01-10'),

('Ajay Patel','ajay11@gmail.com','Ajay@123',9876543211,'Male','2025-01-11'),
('Pooja Das','pooja12@gmail.com','Pooja@123',9876543212,'Female','2025-01-12'),
('Suresh Babu','suresh13@gmail.com','Suresh@123',9876543213,'Male','2025-01-13'),
('Lavanya M','lavanya14@gmail.com','Lavanya@123',9876543214,'Female','2025-01-14'),
('Manoj Kumar','manoj15@gmail.com','Manoj@123',9876543215,'Male','2025-01-15'),
('Keerthana S','keerthana16@gmail.com','Keerthana@123',9876543216,'Female','2025-01-16'),
('Naveen Raj','naveen17@gmail.com','Naveen@123',9876543217,'Male','2025-01-17'),
('Bhavya R','bhavya18@gmail.com','Bhavya@123',9876543218,'Female','2025-01-18'),
('Harish Kumar','harish19@gmail.com','Harish@123',9876543219,'Male','2025-01-19'),
('Deepika S','deepika20@gmail.com','Deepika@123',9876543220,'Female','2025-01-20'),

('Prakash N','prakash21@gmail.com','Prakash@123',9876543221,'Male','2025-01-21'),
('Aishwarya K','aish22@gmail.com','Aish@123',9876543222,'Female','2025-01-22'),
('Dinesh Kumar','dinesh23@gmail.com','Dinesh@123',9876543223,'Male','2025-01-23'),
('Swathi R','swathi24@gmail.com','Swathi@123',9876543224,'Female','2025-01-24'),
('Gokul S','gokul25@gmail.com','Gokul@123',9876543225,'Male','2025-01-25'),
('Nithya P','nithya26@gmail.com','Nithya@123',9876543226,'Female','2025-01-26'),
('Arvind Kumar','arvind27@gmail.com','Arvind@123',9876543227,'Male','2025-01-27'),
('Ramya K','ramya28@gmail.com','Ramya@123',9876543228,'Female','2025-01-28'),
('Vignesh R','vignesh29@gmail.com','Vignesh@123',9876543229,'Male','2025-01-29'),
('Sowmya S','sowmya30@gmail.com','Sowmya@123',9876543230,'Female','2025-01-30'),

('Bharath Kumar','bharath31@gmail.com','Bharath@123',9876543231,'Male','2025-02-01'),
('Ritika Sharma','ritika32@gmail.com','Ritika@123',9876543232,'Female','2025-02-02'),
('Kiran Raj','kiran33@gmail.com','Kiran@123',9876543233,'Male','2025-02-03'),
('Shalini R','shalini34@gmail.com','Shalini@123',9876543234,'Female','2025-02-04'),
('Mohan Kumar','mohan35@gmail.com','Mohan@123',9876543235,'Male','2025-02-05'),
('Preethi S','preethi36@gmail.com','Preethi@123',9876543236,'Female','2025-02-06'),
('Ramesh K','ramesh37@gmail.com','Ramesh@123',9876543237,'Male','2025-02-07'),
('Janani P','janani38@gmail.com','Janani@123',9876543238,'Female','2025-02-08'),
('Ashok Kumar','ashok39@gmail.com','Ashok@123',9876543239,'Male','2025-02-09'),
('Monika R','monika40@gmail.com','Monika@123',9876543240,'Female','2025-02-10'),

('Saravanan M','saravanan41@gmail.com','Saravanan@123',9876543241,'Male','2025-02-11'),
('Reshma K','reshma42@gmail.com','Reshma@123',9876543242,'Female','2025-02-12'),
('Nitin Kumar','nitin43@gmail.com','Nitin@123',9876543243,'Male','2025-02-13'),
('Kavya S','kavya44@gmail.com','Kavya@123',9876543244,'Female','2025-02-14'),
('Senthil Raj','senthil45@gmail.com','Senthil@123',9876543245,'Male','2025-02-15'),
('Varsha P','varsha46@gmail.com','Varsha@123',9876543246,'Female','2025-02-16'),
('Yogesh Kumar','yogesh47@gmail.com','Yogesh@123',9876543247,'Male','2025-02-17'),
('Harini S','harini48@gmail.com','Harini@123',9876543248,'Female','2025-02-18'),
('Ranjith K','ranjith49@gmail.com','Ranjith@123',9876543249,'Male','2025-02-19'),
('Nandhini R','nandhini50@gmail.com','Nandhini@123',9876543250,'Female','2025-02-20');
SELECT * FROM customers;
INSERT INTO categories (category_name)
VALUES
('Mobiles'),('Laptops'),('Tablets'),('Smart Watches'),('Headphones'),('Bluetooth Speakers'),
('Televisions'),('Refrigerators'),('Washing Machines'),('Air Conditioners'),('Men Clothing'),
('Women Clothing'),('Kids Clothing'),('Footwear'),('Bags'),('Watches'),('Jewellery'),('Beauty Products'),
('Skin Care'),('Hair Care'),('Books'),('Stationery'),('Toys'),('Gaming Consoles'),('Video Games'),('Sports Equipment'),
('Fitness Accessories'),('Gym Equipment'),('Musical Instruments'),('Cameras'),('Camera Accessories'),('Computer Accessories'),
('Printers'),('Monitors'),('Storage Devices'),('Networking Devices'),('Home Decor'),('Furniture'),('Kitchen Appliances'),
('Cookware'),('Grocery'),('Pet Supplies'),('Baby Care'),('Health Care'),('Medical Equipment'),('Automotive Accessories'),
('Bike Accessories'),('Car Accessories'),('Garden Tools'),('Smart Home Devices');

select count(*)from categories;

INSERT INTO brands (brand_name)
VALUES
('Samsung'),('Apple'),('Xiaomi'),('Realme'),('OnePlus'),('Vivo'),('Oppo'),('Motorola'),('Lenovo'),('HP'),('Dell'),
('Asus'),('Acer'),('LG'),('Sony'),('Boat'),('JBL'),('Noise'),('Fastrack'),('Titan'),('Nike'),('Adidas'),('Puma'),('Reebok'),('Woodland'),
('Levis'),('Allen Solly'),('Peter England'),('H&M'),('Zara'),('Philips'),('Prestige'),('Butterfly'),('Bajaj'),('Havells'),('Crompton'),
('Godrej'),('Whirlpool'),('IFB'),('Bosch'),('Canon'),('Nikon'),('Logitech'),('Sandisk'),('TP-Link'),('D-Link'),('Mamaearth'),('Lakme'),
('Nivea'),('Himalaya');
select count(*) from brands;

INSERT INTO sellers
(seller_name,email,phone,city,seller_rating)
VALUES
('Tech World','techworld@gmail.com',9876500001,'Chennai',4.8),
('Mobile Hub','mobilehub@gmail.com',9876500002,'Bangalore',4.7),
('Digital Store','digitalstore@gmail.com',9876500003,'Hyderabad',4.6),
('Smart Electronics','smartelectronics@gmail.com',9876500004,'Mumbai',4.5),
('Gadget Zone','gadgetzone@gmail.com',9876500005,'Delhi',4.4),
('Laptop Planet','laptopplanet@gmail.com',9876500006,'Pune',4.7),
('Fashion Point','fashionpoint@gmail.com',9876500007,'Chennai',4.3),
('Style Hub','stylehub@gmail.com',9876500008,'Coimbatore',4.4),
('Trendy Wear','trendywear@gmail.com',9876500009,'Madurai',4.5),
('Clothing Corner','clothingcorner@gmail.com',9876500010,'Salem',4.2),
('Book Palace','bookpalace@gmail.com',9876500011,'Chennai',4.6),
('Toy Kingdom','toykingdom@gmail.com',9876500012,'Bangalore',4.5),
('Sports Arena','sportsarena@gmail.com',9876500013,'Hyderabad',4.4),
('Fitness Store','fitnessstore@gmail.com',9876500014,'Mumbai',4.7),
('Camera World','cameraworld@gmail.com',9876500015,'Delhi',4.8),
('Home Decor Hub','homedecor@gmail.com',9876500016,'Pune',4.3),
('Furniture Mart','furnituremart@gmail.com',9876500017,'Chennai',4.4),
('Kitchen Needs','kitchenneeds@gmail.com',9876500018,'Coimbatore',4.5),
('Grocery Basket','grocerybasket@gmail.com',9876500019,'Madurai',4.2),
('Pet Care Store','petcare@gmail.com',9876500020,'Salem',4.6),
('Baby World','babyworld@gmail.com',9876500021,'Chennai',4.7),
('Health Plus','healthplus@gmail.com',9876500022,'Bangalore',4.5),
('Auto Accessories','autoaccess@gmail.com',9876500023,'Hyderabad',4.4),
('Bike Zone','bikezone@gmail.com',9876500024,'Mumbai',4.3),
('Car Care','carcare@gmail.com',9876500025,'Delhi',4.6),
('Garden Store','gardenstore@gmail.com',9876500026,'Pune',4.2),
('Smart Home','smarthome@gmail.com',9876500027,'Chennai',4.8),
('Tech Bazaar','techbazaar@gmail.com',9876500028,'Coimbatore',4.5),
('Mega Electronics','megaelectronics@gmail.com',9876500029,'Madurai',4.7),
('Prime Mobiles','primemobiles@gmail.com',9876500030,'Salem',4.6),
('Elite Fashion','elitefashion@gmail.com',9876500031,'Chennai',4.4),
('Modern Styles','modernstyles@gmail.com',9876500032,'Bangalore',4.3),
('Footwear Hub','footwearhub@gmail.com',9876500033,'Hyderabad',4.5),
('Bag Store','bagstore@gmail.com',9876500034,'Mumbai',4.2),
('Watch Center','watchcenter@gmail.com',9876500035,'Delhi',4.7),
('Beauty Shop','beautyshop@gmail.com',9876500036,'Pune',4.6),
('Skin Care Mart','skincaremart@gmail.com',9876500037,'Chennai',4.5),
('Hair Care Store','haircarestore@gmail.com',9876500038,'Coimbatore',4.4),
('Gaming Hub','gaminghub@gmail.com',9876500039,'Madurai',4.8),
('Console World','consoleworld@gmail.com',9876500040,'Salem',4.7),
('Printer Solutions','printersolutions@gmail.com',9876500041,'Chennai',4.3),
('Monitor House','monitorhouse@gmail.com',9876500042,'Bangalore',4.5),
('Storage World','storageworld@gmail.com',9876500043,'Hyderabad',4.4),
('Network Store','networkstore@gmail.com',9876500044,'Mumbai',4.6),
('Appliance Hub','appliancehub@gmail.com',9876500045,'Delhi',4.5),
('Cool Electronics','coolelectronics@gmail.com',9876500046,'Pune',4.7),
('Digital Planet','digitalplanet@gmail.com',9876500047,'Chennai',4.8),
('Super Store','superstore@gmail.com',9876500048,'Coimbatore',4.3),
('Retail Mart','retailmart@gmail.com',9876500049,'Madurai',4.4),
('Online Bazaar','onlinebazaar@gmail.com',9876500050,'Salem',4.6);

select *from sellers;

INSERT INTO addresses
(customer_id,address_type,door_no,street_name,city,state,pincode)
VALUES
(1,'Home','12A','Anna Nagar Main Road','Chennai','Tamil Nadu',600040),
(2,'Home','45B','MG Road','Bangalore','Karnataka',560001),
(3,'Office','78C','Banjara Hills','Hyderabad','Telangana',500034),
(4,'Home','23D','Andheri East','Mumbai','Maharashtra',400069),
(5,'Office','11A','Connaught Place','Delhi','Delhi',110001),
(6,'Home','67B','FC Road','Pune','Maharashtra',411004),
(7,'Home','90C','RS Puram','Coimbatore','Tamil Nadu',641002),
(8,'Office','34D','KK Nagar','Madurai','Tamil Nadu',625020),
(9,'Home','56A','Hasthampatti','Salem','Tamil Nadu',636007),
(10,'Office','89B','T Nagar','Chennai','Tamil Nadu',600017),

(11,'Home','101A','Velachery Main Road','Chennai','Tamil Nadu',600042),
(12,'Home','102B','Indiranagar','Bangalore','Karnataka',560038),
(13,'Office','103C','Madhapur','Hyderabad','Telangana',500081),
(14,'Home','104D','Powai','Mumbai','Maharashtra',400076),
(15,'Office','105A','Karol Bagh','Delhi','Delhi',110005),
(16,'Home','106B','Kothrud','Pune','Maharashtra',411038),
(17,'Home','107C','Gandhipuram','Coimbatore','Tamil Nadu',641012),
(18,'Office','108D','Anna Nagar','Madurai','Tamil Nadu',625020),
(19,'Home','109A','Fairlands','Salem','Tamil Nadu',636016),
(20,'Office','110B','Adyar','Chennai','Tamil Nadu',600020),
(21,'Home','111C','Porur','Chennai','Tamil Nadu',600116),
(22,'Home','112D','Whitefield','Bangalore','Karnataka',560066),
(23,'Office','113A','Gachibowli','Hyderabad','Telangana',500032),
(24,'Home','114B','Borivali','Mumbai','Maharashtra',400092),
(25,'Office','115C','Dwarka','Delhi','Delhi',110075),
(26,'Home','116D','Viman Nagar','Pune','Maharashtra',411014),
(27,'Home','117A','Peelamedu','Coimbatore','Tamil Nadu',641004),
(28,'Office','118B','Simmakkal','Madurai','Tamil Nadu',625001),
(29,'Home','119C','Ammapet','Salem','Tamil Nadu',636003),
(30,'Office','120D','Nungambakkam','Chennai','Tamil Nadu',600034),
(31,'Home','121A','Tambaram','Chennai','Tamil Nadu',600045),
(32,'Home','122B','Jayanagar','Bangalore','Karnataka',560041),
(33,'Office','123C','Kukatpally','Hyderabad','Telangana',500072),
(34,'Home','124D','Thane West','Mumbai','Maharashtra',400601),
(35,'Office','125A','Rohini','Delhi','Delhi',110085),
(36,'Home','126B','Hinjewadi','Pune','Maharashtra',411057),
(37,'Home','127C','Saibaba Colony','Coimbatore','Tamil Nadu',641011),
(38,'Office','128D','Thirunagar','Madurai','Tamil Nadu',625006),
(39,'Home','129A','Suramangalam','Salem','Tamil Nadu',636005),
(40,'Office','130B','Mylapore','Chennai','Tamil Nadu',600004),
(41,'Home','131C','Perungudi','Chennai','Tamil Nadu',600096),
(42,'Home','132D','BTM Layout','Bangalore','Karnataka',560076),
(43,'Office','133A','Begumpet','Hyderabad','Telangana',500016),
(44,'Home','134B','Navi Mumbai','Mumbai','Maharashtra',400705),
(45,'Office','135C','Saket','Delhi','Delhi',110017),
(46,'Home','136D','Baner','Pune','Maharashtra',411045),
(47,'Home','137A','Singanallur','Coimbatore','Tamil Nadu',641005),
(48,'Office','138B','Bibikulam','Madurai','Tamil Nadu',625002),
(49,'Home','139C','Yercaud Main Road','Salem','Tamil Nadu',636008),
(50,'Office','140D','Chromepet','Chennai','Tamil Nadu',600044);

select * from addresses;
INSERT INTO products
(product_name,category_id,brand_id,seller_id,actual_price,selling_price,discount_percent,product_rating,stock_status)
VALUES
('Samsung Galaxy S24',1,1,1,79999,74999,6,4.8,'In Stock'),
('iPhone 15',1,2,2,79900,76900,4,4.9,'In Stock'),
('Redmi Note 13 Pro',1,3,3,29999,26999,10,4.5,'In Stock'),
('Realme GT 6',1,4,4,34999,31999,9,4.4,'In Stock'),
('OnePlus 12R',1,5,5,42999,39999,7,4.7,'In Stock'),
('Vivo V40',1,6,6,32999,29999,9,4.3,'In Stock'),
('Oppo Reno 12',1,7,7,35999,32999,8,4.4,'In Stock'),
('Motorola Edge 50',1,8,8,31999,28999,9,4.5,'In Stock'),
('Lenovo IdeaPad Slim 5',2,9,9,69999,64999,7,4.6,'In Stock'),
('HP Pavilion 15',2,10,10,74999,69999,6,4.5,'In Stock'),
('Dell Inspiron 15',2,11,11,72999,68999,5,4.6,'In Stock'),
('Asus Vivobook 15',2,12,12,65999,61999,6,4.4,'In Stock'),
('Acer Aspire 7',2,13,13,62999,58999,6,4.5,'In Stock'),
('LG Smart TV 43"',7,14,14,42999,38999,9,4.5,'In Stock'),
('Sony Bravia 55"',7,15,15,79999,73999,8,4.8,'In Stock'),
('Boat Rockerz 550',5,16,16,2999,2199,27,4.3,'In Stock'),
('JBL Flip 6',6,17,17,11999,9999,17,4.7,'In Stock'),
('Noise ColorFit Pro',4,18,18,4999,3999,20,4.2,'In Stock'),
('Fastrack Smartwatch',4,19,19,3999,3199,20,4.1,'In Stock'),
('Titan Neo Watch',16,20,20,5999,5199,13,4.5,'In Stock'),
('Nike Running Shoes',14,21,21,4999,3999,20,4.6,'In Stock'),
('Adidas Sneakers',14,22,22,5999,4699,22,4.5,'In Stock'),
('Puma Sports Shoes',14,23,23,4499,3499,22,4.4,'In Stock'),
('Reebok Training Shoes',14,24,24,4299,3399,21,4.3,'In Stock'),
('Woodland Boots',14,25,25,6999,5999,14,4.6,'In Stock'),
('Levis Men Jeans',11,26,26,2999,2499,17,4.4,'In Stock'),
('Allen Solly Shirt',11,27,27,1999,1599,20,4.3,'In Stock'),
('Peter England Shirt',11,28,28,1799,1399,22,4.2,'In Stock'),
('H&M Women Top',12,29,29,1499,1199,20,4.4,'In Stock'),
('Zara Women Dress',12,30,30,3999,3299,18,4.5,'In Stock'),
('Philips Trimmer',18,31,31,2499,1899,24,4.5,'In Stock'),
('Prestige Pressure Cooker',40,32,32,2999,2399,20,4.6,'In Stock'),
('Butterfly Mixer Grinder',39,33,33,4999,4199,16,4.4,'In Stock'),
('Bajaj Electric Kettle',39,34,34,1999,1499,25,4.3,'In Stock'),
('Havells Iron Box',39,35,35,1499,1199,20,4.2,'In Stock'),
('Crompton Fan',39,36,36,3499,2999,14,4.4,'In Stock'),
('Godrej Refrigerator',8,37,37,25999,22999,12,4.5,'In Stock'),
('Whirlpool Refrigerator',8,38,38,28999,25999,10,4.6,'In Stock'),
('IFB Washing Machine',9,39,39,34999,31999,9,4.5,'In Stock'),
('Bosch Washing Machine',9,40,40,39999,36999,8,4.7,'In Stock'),
('Canon EOS 1500D',30,41,41,45999,41999,9,4.6,'In Stock'),
('Nikon D5600',30,42,42,58999,54999,7,4.7,'In Stock'),
('Logitech Wireless Mouse',32,43,43,1299,999,23,4.5,'In Stock'),
('SanDisk 1TB SSD',35,44,44,8999,7499,17,4.7,'In Stock'),
('TP-Link Router',36,45,45,2499,1999,20,4.4,'In Stock'),
('D-Link Router',36,46,46,2299,1899,17,4.3,'In Stock'),
('Mamaearth Face Wash',19,47,47,399,299,25,4.2,'In Stock'),
('Lakme Lipstick',18,48,48,599,449,25,4.3,'In Stock'),
('Nivea Body Lotion',19,49,49,499,379,24,4.4,'In Stock'),
('Himalaya Face Pack',19,50,50,299,229,23,4.2,'In Stock');

select * from products;

INSERT INTO inventory
(product_id,stock_quantity,warehouse_city,updated_date)
VALUES
(1,120,'Chennai','2025-05-01'),
(2,95,'Bangalore','2025-05-01'),
(3,150,'Hyderabad','2025-05-01'),
(4,110,'Mumbai','2025-05-01'),
(5,130,'Delhi','2025-05-01'),
(6,140,'Pune','2025-05-01'),
(7,125,'Chennai','2025-05-02'),
(8,100,'Coimbatore','2025-05-02'),
(9,75,'Bangalore','2025-05-02'),
(10,80,'Hyderabad','2025-05-02'),

(11,85,'Mumbai','2025-05-03'),
(12,90,'Delhi','2025-05-03'),
(13,70,'Pune','2025-05-03'),
(14,65,'Chennai','2025-05-03'),
(15,60,'Coimbatore','2025-05-03'),
(16,250,'Bangalore','2025-05-04'),
(17,180,'Hyderabad','2025-05-04'),
(18,200,'Mumbai','2025-05-04'),
(19,220,'Delhi','2025-05-04'),
(20,170,'Pune','2025-05-04'),

(21,160,'Chennai','2025-05-05'),
(22,150,'Coimbatore','2025-05-05'),
(23,145,'Bangalore','2025-05-05'),
(24,135,'Hyderabad','2025-05-05'),
(25,120,'Mumbai','2025-05-05'),
(26,140,'Delhi','2025-05-06'),
(27,130,'Pune','2025-05-06'),
(28,125,'Chennai','2025-05-06'),
(29,115,'Coimbatore','2025-05-06'),
(30,105,'Bangalore','2025-05-06'),
(31,300,'Hyderabad','2025-05-07'),
(32,180,'Mumbai','2025-05-07'),
(33,160,'Delhi','2025-05-07'),
(34,210,'Pune','2025-05-07'),
(35,190,'Chennai','2025-05-07'),
(36,175,'Coimbatore','2025-05-08'),
(37,80,'Bangalore','2025-05-08'),
(38,75,'Hyderabad','2025-05-08'),
(39,65,'Mumbai','2025-05-08'),
(40,60,'Delhi','2025-05-08'),
(41,55,'Pune','2025-05-09'),
(42,50,'Chennai','2025-05-09'),
(43,280,'Coimbatore','2025-05-09'),
(44,240,'Bangalore','2025-05-09'),
(45,220,'Hyderabad','2025-05-09'),
(46,200,'Mumbai','2025-05-10'),
(47,500,'Delhi','2025-05-10'),
(48,450,'Pune','2025-05-10'),
(49,400,'Chennai','2025-05-10'),
(50,350,'Coimbatore','2025-05-10');
select*from inventory;

INSERT INTO cart
(customer_id,created_date)
VALUES
(1,'2025-05-01'),
(2,'2025-05-01'),
(3,'2025-05-02'),
(4,'2025-05-02'),
(5,'2025-05-03'),
(6,'2025-05-03'),
(7,'2025-05-04'),
(8,'2025-05-04'),
(9,'2025-05-05'),
(10,'2025-05-05'),

(11,'2025-05-06'),
(12,'2025-05-06'),
(13,'2025-05-07'),
(14,'2025-05-07'),
(15,'2025-05-08'),
(16,'2025-05-08'),
(17,'2025-05-09'),
(18,'2025-05-09'),
(19,'2025-05-10'),
(20,'2025-05-10'),

(21,'2025-05-11'),
(22,'2025-05-11'),
(23,'2025-05-12'),
(24,'2025-05-12'),
(25,'2025-05-13'),
(26,'2025-05-13'),
(27,'2025-05-14'),
(28,'2025-05-14'),
(29,'2025-05-15'),
(30,'2025-05-15'),

(31,'2025-05-16'),
(32,'2025-05-16'),
(33,'2025-05-17'),
(34,'2025-05-17'),
(35,'2025-05-18'),
(36,'2025-05-18'),
(37,'2025-05-19'),
(38,'2025-05-19'),
(39,'2025-05-20'),
(40,'2025-05-20'),

(41,'2025-05-21'),
(42,'2025-05-21'),
(43,'2025-05-22'),
(44,'2025-05-22'),
(45,'2025-05-23'),
(46,'2025-05-23'),
(47,'2025-05-24'),
(48,'2025-05-24'),
(49,'2025-05-25'),
(50,'2025-05-25');
select*from cart;

INSERT INTO cart_items
(cart_id, product_id, quantity, total_price)
VALUES
(1,1,1,74999.00),
(2,2,1,76900.00),
(3,3,2,53998.00),
(4,4,1,31999.00),
(5,5,1,39999.00),
(6,6,2,59998.00),
(7,7,1,32999.00),
(8,8,1,28999.00),
(9,9,1,64999.00),
(10,10,1,69999.00),

(11,11,1,68999.00),
(12,12,1,61999.00),
(13,13,1,58999.00),
(14,14,1,38999.00),
(15,15,1,73999.00),
(16,16,2,4398.00),
(17,17,1,9999.00),
(18,18,1,3999.00),
(19,19,2,6398.00),
(20,20,1,5199.00),

(21,21,1,3999.00),
(22,22,2,9398.00),
(23,23,1,3499.00),
(24,24,1,3399.00),
(25,25,1,5999.00),
(26,26,2,4998.00),
(27,27,1,1599.00),
(28,28,2,2798.00),
(29,29,1,1199.00),
(30,30,1,3299.00),

(31,31,2,3798.00),
(32,32,1,2399.00),
(33,33,1,4199.00),
(34,34,2,2998.00),
(35,35,1,1199.00),
(36,36,1,2999.00),
(37,37,1,22999.00),
(38,38,1,25999.00),
(39,39,1,31999.00),
(40,40,1,36999.00),

(41,41,1,41999.00),
(42,42,1,54999.00),
(43,43,2,1998.00),
(44,44,1,7499.00),
(45,45,1,1999.00),
(46,46,2,3798.00),
(47,47,3,897.00),
(48,48,2,898.00),
(49,49,2,758.00),
(50,50,3,687.00);

select*from cart_items;
INSERT INTO orders
(customer_id, order_date, total_amount, order_status)
VALUES
(1,'2025-05-02',74999.00,'Delivered'),
(2,'2025-05-02',76900.00,'Delivered'),
(3,'2025-05-03',53998.00,'Delivered'),
(4,'2025-05-03',31999.00,'Delivered'),
(5,'2025-05-04',39999.00,'Delivered'),
(6,'2025-05-04',59998.00,'Shipped'),
(7,'2025-05-05',32999.00,'Delivered'),
(8,'2025-05-05',28999.00,'Delivered'),
(9,'2025-05-06',64999.00,'Processing'),
(10,'2025-05-06',69999.00,'Delivered'),

(11,'2025-05-07',68999.00,'Delivered'),
(12,'2025-05-07',61999.00,'Delivered'),
(13,'2025-05-08',58999.00,'Shipped'),
(14,'2025-05-08',38999.00,'Delivered'),
(15,'2025-05-09',73999.00,'Delivered'),
(16,'2025-05-09',4398.00,'Delivered'),
(17,'2025-05-10',9999.00,'Delivered'),
(18,'2025-05-10',3999.00,'Processing'),
(19,'2025-05-11',6398.00,'Delivered'),
(20,'2025-05-11',5199.00,'Delivered'),

(21,'2025-05-12',3999.00,'Delivered'),
(22,'2025-05-12',9398.00,'Delivered'),
(23,'2025-05-13',3499.00,'Delivered'),
(24,'2025-05-13',3399.00,'Cancelled'),
(25,'2025-05-14',5999.00,'Delivered'),
(26,'2025-05-14',4998.00,'Delivered'),
(27,'2025-05-15',1599.00,'Delivered'),
(28,'2025-05-15',2798.00,'Shipped'),
(29,'2025-05-16',1199.00,'Delivered'),
(30,'2025-05-16',3299.00,'Delivered'),

(31,'2025-05-17',3798.00,'Delivered'),
(32,'2025-05-17',2399.00,'Delivered'),
(33,'2025-05-18',4199.00,'Processing'),
(34,'2025-05-18',2998.00,'Delivered'),
(35,'2025-05-19',1199.00,'Delivered'),
(36,'2025-05-19',2999.00,'Delivered'),
(37,'2025-05-20',22999.00,'Delivered'),
(38,'2025-05-20',25999.00,'Shipped'),
(39,'2025-05-21',31999.00,'Delivered'),
(40,'2025-05-21',36999.00,'Delivered'),

(41,'2025-05-22',41999.00,'Delivered'),
(42,'2025-05-22',54999.00,'Processing'),
(43,'2025-05-23',1998.00,'Delivered'),
(44,'2025-05-23',7499.00,'Delivered'),
(45,'2025-05-24',1999.00,'Delivered'),
(46,'2025-05-24',3798.00,'Delivered'),
(47,'2025-05-25',897.00,'Delivered'),
(48,'2025-05-25',898.00,'Delivered'),
(49,'2025-05-26',758.00,'Delivered'),
(50,'2025-05-26',687.00,'Processing');
select*from orders;

INSERT INTO order_items
(order_id, product_id, quantity, subtotal)
VALUES
(1,1,1,74999.00),
(2,2,1,76900.00),
(3,3,2,53998.00),
(4,4,1,31999.00),
(5,5,1,39999.00),
(6,6,2,59998.00),
(7,7,1,32999.00),
(8,8,1,28999.00),
(9,9,1,64999.00),
(10,10,1,69999.00),

(11,11,1,68999.00),
(12,12,1,61999.00),
(13,13,1,58999.00),
(14,14,1,38999.00),
(15,15,1,73999.00),
(16,16,2,4398.00),
(17,17,1,9999.00),
(18,18,1,3999.00),
(19,19,2,6398.00),
(20,20,1,5199.00),

(21,21,1,3999.00),
(22,22,2,9398.00),
(23,23,1,3499.00),
(24,24,1,3399.00),
(25,25,1,5999.00),
(26,26,2,4998.00),
(27,27,1,1599.00),
(28,28,2,2798.00),
(29,29,1,1199.00),
(30,30,1,3299.00),

(31,31,2,3798.00),
(32,32,1,2399.00),
(33,33,1,4199.00),
(34,34,2,2998.00),
(35,35,1,1199.00),
(36,36,1,2999.00),
(37,37,1,22999.00),
(38,38,1,25999.00),
(39,39,1,31999.00),
(40,40,1,36999.00),

(41,41,1,41999.00),
(42,42,1,54999.00),
(43,43,2,1998.00),
(44,44,1,7499.00),
(45,45,1,1999.00),
(46,46,2,3798.00),
(47,47,3,897.00),
(48,48,2,898.00),
(49,49,2,758.00),
(50,50,3,687.00);
select*from order_items;

INSERT INTO payments
(order_id, payment_method, amount, payment_status, transaction_id, payment_date)
VALUES
(1,'UPI',74999.00,'Success','TXN10001','2025-05-02'),
(2,'Credit Card',76900.00,'Success','TXN10002','2025-05-02'),
(3,'Debit Card',53998.00,'Success','TXN10003','2025-05-03'),
(4,'UPI',31999.00,'Success','TXN10004','2025-05-03'),
(5,'Net Banking',39999.00,'Success','TXN10005','2025-05-04'),
(6,'UPI',59998.00,'Success','TXN10006','2025-05-04'),
(7,'Credit Card',32999.00,'Success','TXN10007','2025-05-05'),
(8,'Debit Card',28999.00,'Success','TXN10008','2025-05-05'),
(9,'UPI',64999.00,'Success','TXN10009','2025-05-06'),
(10,'Net Banking',69999.00,'Success','TXN10010','2025-05-06'),

(11,'UPI',68999.00,'Success','TXN10011','2025-05-07'),
(12,'Credit Card',61999.00,'Success','TXN10012','2025-05-07'),
(13,'Debit Card',58999.00,'Success','TXN10013','2025-05-08'),
(14,'UPI',38999.00,'Success','TXN10014','2025-05-08'),
(15,'Net Banking',73999.00,'Success','TXN10015','2025-05-09'),
(16,'UPI',4398.00,'Success','TXN10016','2025-05-09'),
(17,'Credit Card',9999.00,'Success','TXN10017','2025-05-10'),
(18,'Debit Card',3999.00,'Success','TXN10018','2025-05-10'),
(19,'UPI',6398.00,'Success','TXN10019','2025-05-11'),
(20,'Net Banking',5199.00,'Success','TXN10020','2025-05-11'),

(21,'UPI',3999.00,'Success','TXN10021','2025-05-12'),
(22,'Credit Card',9398.00,'Success','TXN10022','2025-05-12'),
(23,'Debit Card',3499.00,'Success','TXN10023','2025-05-13'),
(24,'UPI',3399.00,'Refunded','TXN10024','2025-05-13'),
(25,'Net Banking',5999.00,'Success','TXN10025','2025-05-14'),
(26,'UPI',4998.00,'Success','TXN10026','2025-05-14'),
(27,'Credit Card',1599.00,'Success','TXN10027','2025-05-15'),
(28,'Debit Card',2798.00,'Success','TXN10028','2025-05-15'),
(29,'UPI',1199.00,'Success','TXN10029','2025-05-16'),
(30,'Net Banking',3299.00,'Success','TXN10030','2025-05-16'),

(31,'UPI',3798.00,'Success','TXN10031','2025-05-17'),
(32,'Credit Card',2399.00,'Success','TXN10032','2025-05-17'),
(33,'Debit Card',4199.00,'Success','TXN10033','2025-05-18'),
(34,'UPI',2998.00,'Success','TXN10034','2025-05-18'),
(35,'Net Banking',1199.00,'Success','TXN10035','2025-05-19'),
(36,'UPI',2999.00,'Success','TXN10036','2025-05-19'),
(37,'Credit Card',22999.00,'Success','TXN10037','2025-05-20'),
(38,'Debit Card',25999.00,'Success','TXN10038','2025-05-20'),
(39,'UPI',31999.00,'Success','TXN10039','2025-05-21'),
(40,'Net Banking',36999.00,'Success','TXN10040','2025-05-21'),

(41,'UPI',41999.00,'Success','TXN10041','2025-05-22'),
(42,'Credit Card',54999.00,'Success','TXN10042','2025-05-22'),
(43,'Debit Card',1998.00,'Success','TXN10043','2025-05-23'),
(44,'UPI',7499.00,'Success','TXN10044','2025-05-23'),
(45,'Net Banking',1999.00,'Success','TXN10045','2025-05-24'),
(46,'UPI',3798.00,'Success','TXN10046','2025-05-24'),
(47,'Credit Card',897.00,'Success','TXN10047','2025-05-25'),
(48,'Debit Card',898.00,'Success','TXN10048','2025-05-25'),
(49,'UPI',758.00,'Success','TXN10049','2025-05-26'),
(50,'Cash on Delivery',687.00,'Pending','TXN10050','2025-05-26');
select*from payments;

INSERT INTO shipping
(order_id, courier_partner, tracking_id, shipped_date, expected_delivery, delivery_status)
VALUES
(1,'Delhivery','TRK10001','2025-05-02','2025-05-05','Delivered'),
(2,'Blue Dart','TRK10002','2025-05-02','2025-05-05','Delivered'),
(3,'Ekart','TRK10003','2025-05-03','2025-05-06','Delivered'),
(4,'DTDC','TRK10004','2025-05-03','2025-05-06','Delivered'),
(5,'Delhivery','TRK10005','2025-05-04','2025-05-07','Delivered'),
(6,'Blue Dart','TRK10006','2025-05-04','2025-05-07','In Transit'),
(7,'Ekart','TRK10007','2025-05-05','2025-05-08','Delivered'),
(8,'DTDC','TRK10008','2025-05-05','2025-05-08','Delivered'),
(9,'Delhivery','TRK10009','2025-05-06','2025-05-09','Processing'),
(10,'Blue Dart','TRK10010','2025-05-06','2025-05-09','Delivered'),

(11,'Ekart','TRK10011','2025-05-07','2025-05-10','Delivered'),
(12,'DTDC','TRK10012','2025-05-07','2025-05-10','Delivered'),
(13,'Delhivery','TRK10013','2025-05-08','2025-05-11','In Transit'),
(14,'Blue Dart','TRK10014','2025-05-08','2025-05-11','Delivered'),
(15,'Ekart','TRK10015','2025-05-09','2025-05-12','Delivered'),
(16,'DTDC','TRK10016','2025-05-09','2025-05-12','Delivered'),
(17,'Delhivery','TRK10017','2025-05-10','2025-05-13','Delivered'),
(18,'Blue Dart','TRK10018','2025-05-10','2025-05-13','Processing'),
(19,'Ekart','TRK10019','2025-05-11','2025-05-14','Delivered'),
(20,'DTDC','TRK10020','2025-05-11','2025-05-14','Delivered'),

(21,'Delhivery','TRK10021','2025-05-12','2025-05-15','Delivered'),
(22,'Blue Dart','TRK10022','2025-05-12','2025-05-15','Delivered'),
(23,'Ekart','TRK10023','2025-05-13','2025-05-16','Delivered'),
(24,'DTDC','TRK10024','2025-05-13','2025-05-16','Cancelled'),
(25,'Delhivery','TRK10025','2025-05-14','2025-05-17','Delivered'),
(26,'Blue Dart','TRK10026','2025-05-14','2025-05-17','Delivered'),
(27,'Ekart','TRK10027','2025-05-15','2025-05-18','Delivered'),
(28,'DTDC','TRK10028','2025-05-15','2025-05-18','In Transit'),
(29,'Delhivery','TRK10029','2025-05-16','2025-05-19','Delivered'),
(30,'Blue Dart','TRK10030','2025-05-16','2025-05-19','Delivered'),

(31,'Ekart','TRK10031','2025-05-17','2025-05-20','Delivered'),
(32,'DTDC','TRK10032','2025-05-17','2025-05-20','Delivered'),
(33,'Delhivery','TRK10033','2025-05-18','2025-05-21','Processing'),
(34,'Blue Dart','TRK10034','2025-05-18','2025-05-21','Delivered'),
(35,'Ekart','TRK10035','2025-05-19','2025-05-22','Delivered'),
(36,'DTDC','TRK10036','2025-05-19','2025-05-22','Delivered'),
(37,'Delhivery','TRK10037','2025-05-20','2025-05-23','Delivered'),
(38,'Blue Dart','TRK10038','2025-05-20','2025-05-23','In Transit'),
(39,'Ekart','TRK10039','2025-05-21','2025-05-24','Delivered'),
(40,'DTDC','TRK10040','2025-05-21','2025-05-24','Delivered'),

(41,'Delhivery','TRK10041','2025-05-22','2025-05-25','Delivered'),
(42,'Blue Dart','TRK10042','2025-05-22','2025-05-25','Processing'),
(43,'Ekart','TRK10043','2025-05-23','2025-05-26','Delivered'),
(44,'DTDC','TRK10044','2025-05-23','2025-05-26','Delivered'),
(45,'Delhivery','TRK10045','2025-05-24','2025-05-27','Delivered'),
(46,'Blue Dart','TRK10046','2025-05-24','2025-05-27','Delivered'),
(47,'Ekart','TRK10047','2025-05-25','2025-05-28','Delivered'),
(48,'DTDC','TRK10048','2025-05-25','2025-05-28','Delivered'),
(49,'Delhivery','TRK10049','2025-05-26','2025-05-29','Delivered'),
(50,'Blue Dart','TRK10050','2025-05-26','2025-05-29','Pending');
select*from shipping;

INSERT INTO reviews
(customer_id, product_id, rating, review_text, review_date)
VALUES
(1,1,5,'Excellent mobile with great camera quality','2025-05-06'),
(2,2,5,'Amazing performance and battery life','2025-05-06'),
(3,3,4,'Good value for money','2025-05-07'),
(4,4,4,'Smooth performance and display','2025-05-07'),
(5,5,5,'Premium experience overall','2025-05-08'),
(6,6,4,'Nice design and decent battery','2025-05-08'),
(7,7,4,'Good camera and fast charging','2025-05-09'),
(8,8,5,'Excellent phone in this budget','2025-05-09'),
(9,9,5,'Laptop performance is outstanding','2025-05-10'),
(10,10,4,'Good build quality and display','2025-05-10'),

(11,11,5,'Perfect for office work','2025-05-11'),
(12,12,4,'Lightweight and fast laptop','2025-05-11'),
(13,13,4,'Gaming performance is good','2025-05-12'),
(14,14,5,'Picture quality is excellent','2025-05-12'),
(15,15,5,'Best TV I have purchased','2025-05-13'),
(16,16,4,'Sound quality is impressive','2025-05-13'),
(17,17,5,'Powerful speaker with deep bass','2025-05-14'),
(18,18,4,'Good smartwatch for fitness','2025-05-14'),
(19,19,4,'Worth buying at this price','2025-05-15'),
(20,20,5,'Elegant watch design','2025-05-15'),

(21,21,5,'Very comfortable shoes','2025-05-16'),
(22,22,4,'Stylish and durable','2025-05-16'),
(23,23,4,'Perfect for daily running','2025-05-17'),
(24,24,3,'Quality is average','2025-05-17'),
(25,25,5,'Strong and comfortable boots','2025-05-18'),
(26,26,4,'Good fitting jeans','2025-05-18'),
(27,27,4,'Fabric quality is good','2025-05-19'),
(28,28,4,'Nice shirt for formal wear','2025-05-19'),
(29,29,5,'Trendy top and comfortable','2025-05-20'),
(30,30,5,'Beautiful dress and perfect fit','2025-05-20'),

(31,31,5,'Excellent trimmer performance','2025-05-21'),
(32,32,5,'Very useful kitchen product','2025-05-21'),
(33,33,4,'Mixer works efficiently','2025-05-22'),
(34,34,4,'Fast heating kettle','2025-05-22'),
(35,35,4,'Easy to use iron box','2025-05-23'),
(36,36,5,'Fan works silently','2025-05-23'),
(37,37,5,'Cooling performance is great','2025-05-24'),
(38,38,4,'Spacious refrigerator','2025-05-24'),
(39,39,5,'Excellent washing machine','2025-05-25'),
(40,40,5,'Very efficient appliance','2025-05-25'),

(41,41,5,'Best DSLR for beginners','2025-05-26'),
(42,42,5,'Professional camera quality','2025-05-26'),
(43,43,4,'Mouse is smooth and responsive','2025-05-27'),
(44,44,5,'Fast SSD with high storage','2025-05-27'),
(45,45,4,'Router signal strength is good','2025-05-28'),
(46,46,4,'Easy setup and stable connection','2025-05-28'),
(47,47,5,'Gentle and effective face wash','2025-05-29'),
(48,48,4,'Long-lasting lipstick shade','2025-05-29'),
(49,49,5,'Keeps skin moisturized','2025-05-30'),
(50,50,4,'Good skincare product','2025-05-30');
select*from reviews;

INSERT INTO wishlist
(customer_id, product_id, added_date)
VALUES
(1,5,'2025-04-01'),
(2,8,'2025-04-01'),
(3,10,'2025-04-02'),
(4,15,'2025-04-02'),
(5,20,'2025-04-03'),
(6,25,'2025-04-03'),
(7,30,'2025-04-04'),
(8,35,'2025-04-04'),
(9,40,'2025-04-05'),
(10,45,'2025-04-05'),

(11,50,'2025-04-06'),
(12,1,'2025-04-06'),
(13,2,'2025-04-07'),
(14,3,'2025-04-07'),
(15,4,'2025-04-08'),
(16,6,'2025-04-08'),
(17,7,'2025-04-09'),
(18,9,'2025-04-09'),
(19,11,'2025-04-10'),
(20,12,'2025-04-10'),

(21,13,'2025-04-11'),
(22,14,'2025-04-11'),
(23,16,'2025-04-12'),
(24,17,'2025-04-12'),
(25,18,'2025-04-13'),
(26,19,'2025-04-13'),
(27,21,'2025-04-14'),
(28,22,'2025-04-14'),
(29,23,'2025-04-15'),
(30,24,'2025-04-15'),

(31,26,'2025-04-16'),
(32,27,'2025-04-16'),
(33,28,'2025-04-17'),
(34,29,'2025-04-17'),
(35,31,'2025-04-18'),
(36,32,'2025-04-18'),
(37,33,'2025-04-19'),
(38,34,'2025-04-19'),
(39,36,'2025-04-20'),
(40,37,'2025-04-20'),

(41,38,'2025-04-21'),
(42,39,'2025-04-21'),
(43,41,'2025-04-22'),
(44,42,'2025-04-22'),
(45,43,'2025-04-23'),
(46,44,'2025-04-23'),
(47,46,'2025-04-24'),
(48,47,'2025-04-24'),
(49,48,'2025-04-25'),
(50,49,'2025-04-25');

-- Display all records from the customers table.
SELECT * FROM customers;
-- Display the names and email addresses of all customers.
SELECT customer_name,email FROM customers;
-- Display all female customers.
SELECT *
FROM customers
WHERE gender='Female';
-- Display all products whose selling price is greater than ₹10,000. 
SELECT *
FROM products
WHERE selling_price > 10000;
-- Display all products whose selling price is between ₹5,000 and ₹20,000.
SELECT *
FROM products
WHERE selling_price BETWEEN 5000 AND 20000;
-- Retrieve all customer addresses located in Chennai.
SELECT *
FROM addresses
WHERE city='Chennai';
-- List all products in descending order of selling price.
SELECT *
FROM products
ORDER BY selling_price DESC;
-- Display all customers sorted alphabetically by customer name.
SELECT *
FROM customers
ORDER BY customer_name;
-- Show the first 5 products from the products table.
SELECT *
FROM products
LIMIT 5;
-- Display 5 products starting from the 11th record.
SELECT *
FROM products
LIMIT 5 offset 10;
-- Find the total number of customers registered on the platform.
SELECT COUNT(*) AS total_customers
FROM customers;
-- Find the most expensive product available.
SELECT MAX(selling_price)
FROM products;
-- Find the least expensive product available.
SELECT MIN(selling_price)
FROM products;
-- Calculate the average selling price of all products.
SELECT AVG(selling_price)
FROM products;
-- Calculate the total stock available across all products.
SELECT SUM(stock_quantity)
FROM inventory;
-- Calculate the total revenue generated from all orders.
SELECT SUM(total_amount)
FROM orders;
-- Find the number of customers in each gender category.
SELECT gender,COUNT(*)
FROM customers
GROUP BY gender;
-- Count the number of products in each category.
SELECT category_id,COUNT(*)
FROM products
GROUP BY category_id;
-- Calculate the total amount spent by each customer.
SELECT customer_id,SUM(total_amount)
FROM orders
GROUP BY customer_id;
-- Display categories that contain more than one product. 
SELECT category_id,COUNT(*)
FROM products
GROUP BY category_id
HAVING COUNT(*) > 1;
-- Find customers whose total purchases exceed ₹50,000.
SELECT customer_id,SUM(total_amount)
FROM orders
GROUP BY customer_id
HAVING SUM(total_amount) > 50000;
-- Display customer names along with their city.
SELECT c.customer_name,a.city
FROM customers c
JOIN addresses a
ON c.customer_id=a.customer_id;
-- Display each product along with its category name.
SELECT p.product_name,c.category_name
FROM products p
JOIN categories c
ON p.category_id=c.category_id;
-- Display product names and their corresponding seller names.
SELECT p.product_name,s.seller_name
FROM products p
JOIN sellers s
ON p.seller_id=s.seller_id;
-- Display order IDs along with customer names.
SELECT o.order_id,c.customer_name
FROM orders o
JOIN customers c
ON o.customer_id=c.customer_id;
-- Display all customers and their orders, including customers without orders.
SELECT c.customer_name,o.order_id
FROM customers c
LEFT JOIN orders o
ON c.customer_id=o.customer_id;
-- Display all orders and their corresponding customer names.
SELECT c.customer_name,o.order_id
FROM customers c
RIGHT JOIN orders o
ON c.customer_id=o.customer_id;
-- Display customer name, order ID, and payment amount for each order.
SELECT c.customer_name,
       o.order_id,
       p.amount
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
JOIN payments p
ON o.order_id=p.order_id;
-- Find the product with the highest selling price using a subquery.
SELECT *
FROM products
WHERE selling_price=
(
SELECT MAX(selling_price)
FROM products
);
-- Display customers who have placed at least one order.
SELECT *
FROM customers
WHERE customer_id IN
(
SELECT customer_id
FROM orders
);
-- Convert all customer names to uppercase.
SELECT UPPER(customer_name)
FROM customers;
-- Convert all customer names to lowercase.
SELECT LOWER(customer_name)
FROM customers;
-- Find the length of each customer name.
SELECT customer_name,
LENGTH(customer_name)
FROM customers;
-- Display the current system date.
SELECT CURDATE();
-- Extract the month from each order date.
SELECT MONTH(order_date)
FROM orders;
SELECT product_name,
CASE
WHEN selling_price > 50000 THEN 'Premium'
WHEN selling_price > 10000 THEN 'Mid Range'
ELSE 'Budget'
END AS category
FROM products;

-- Categorize products as Premium, Mid Range, or Budget based on their selling price.
SELECT product_name,
selling_price,
RANK() OVER
(
ORDER BY selling_price DESC
) AS price_rank
FROM products;
-- Find the top 5 customers based on total purchase amount.
SELECT c.customer_name,
SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o
ON c.customer_id=o.customer_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 5;
-- Create a view to display customer information along with their order details.
CREATE VIEW customer_order_view AS
SELECT
c.customer_id,
c.customer_name,
o.order_id,
o.order_date,
o.total_amount,
o.order_status
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id;
-- Display all records from the customer_order_view.
SELECT * FROM customer_order_view;
-- Create a view to display product name, category, brand, and selling price.
CREATE VIEW product_details_view AS
SELECT
p.product_id,
p.product_name,
c.category_name,
b.brand_name,
p.selling_price
FROM products p
JOIN categories c
ON p.category_id = c.category_id
JOIN brands b
ON p.brand_id = b.brand_id;
-- Retrieve all records from the product_details_view.
SELECT * FROM product_details_view;
DELIMITER //
-- Create a stored procedure to retrieve all product details.
CREATE PROCEDURE get_products()
BEGIN
    SELECT * FROM products;
END //

DELIMITER ;
-- Execute the stored procedure to display all products.
CALL get_products();
-- Create a stored procedure that accepts a customer ID and displays the customer's details.
DELIMITER //

CREATE PROCEDURE get_customer(
IN cust_id INT
)
BEGIN
    SELECT *
    FROM customers
    WHERE customer_id = cust_id;
END //

DELIMITER ;
-- Display the details of customer ID 5 using a stored procedure.
CALL get_customer(5);
-- Create a stored procedure to calculate the total revenue generated from orders.
DELIMITER //

CREATE PROCEDURE total_revenue()
BEGIN
    SELECT SUM(total_amount) AS revenue
    FROM orders;
END //

DELIMITER ;
-- Execute the procedure to display total revenue.
CALL total_revenue();
-- Create a trigger that automatically reduces product stock in the inventory whenever a new order item is inserted.
DELIMITER //

CREATE TRIGGER reduce_stock
AFTER INSERT ON order_items
FOR EACH ROW
BEGIN
    UPDATE inventory
    SET stock_quantity =
    stock_quantity - NEW.quantity
    WHERE product_id = NEW.product_id;
END //

DELIMITER ;
-- Display all triggers available in the database.
SHOW TRIGGERS;

