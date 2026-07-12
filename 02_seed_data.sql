-- ============================================================
--  RETAIL SALES ANALYSIS
--  File       : 02_seed_data.sql
--  Description: Inserts all seed data — 100 customers, 50
--               products, 500 orders, and ~1000 order_items.
--  Dialect    : MySQL 8.0+
--  Author     : Tushar
--  Date       : Jun 2026
-- ============================================================

USE retail_sales;

-- ============================================================
--  CUSTOMERS  (100 rows)
-- ============================================================
INSERT INTO customers (first_name, last_name, email, phone, city, state, join_date, age, gender) VALUES
-- Mumbai, Maharashtra (15)
('Rahul',      'Sharma',      'rahul.sharma@gmail.com',      '9876501001', 'Mumbai',      'Maharashtra',    '2021-03-15', 28, 'M'),
('Priya',      'Verma',       'priya.verma@gmail.com',       '9876501002', 'Mumbai',      'Maharashtra',    '2021-06-20', 25, 'F'),
('Arjun',      'Singh',       'arjun.singh@gmail.com',       '9876501003', 'Mumbai',      'Maharashtra',    '2020-11-10', 32, 'M'),
('Sneha',      'Patel',       'sneha.patel@gmail.com',       '9876501004', 'Mumbai',      'Maharashtra',    '2022-08-05', 27, 'F'),
('Vikram',     'Kumar',       'vikram.kumar@gmail.com',      '9876501005', 'Mumbai',      'Maharashtra',    '2021-01-12', 35, 'M'),
('Pooja',      'Gupta',       'pooja.gupta@gmail.com',       '9876501006', 'Mumbai',      'Maharashtra',    '2022-06-18', 29, 'F'),
('Aditya',     'Shah',        'aditya.shah@gmail.com',       '9876501007', 'Mumbai',      'Maharashtra',    '2020-09-25', 31, 'M'),
('Anjali',     'Mehta',       'anjali.mehta@gmail.com',      '9876501008', 'Mumbai',      'Maharashtra',    '2023-02-14', 26, 'F'),
('Rohan',      'Joshi',       'rohan.joshi@gmail.com',       '9876501009', 'Mumbai',      'Maharashtra',    '2022-04-30', 30, 'M'),
('Divya',      'Agarwal',     'divya.agarwal@gmail.com',     '9876501010', 'Mumbai',      'Maharashtra',    '2021-12-08', 23, 'F'),
('Karan',      'Nair',        'karan.nair@gmail.com',        '9876501011', 'Mumbai',      'Maharashtra',    '2020-07-22', 33, 'M'),
('Riya',       'Iyer',        'riya.iyer@gmail.com',         '9876501012', 'Mumbai',      'Maharashtra',    '2023-04-11', 22, 'F'),
('Siddharth',  'Reddy',       'siddharth.reddy@gmail.com',   '9876501013', 'Mumbai',      'Maharashtra',    '2021-08-17', 38, 'M'),
('Meera',      'Rao',         'meera.rao@gmail.com',         '9876501014', 'Mumbai',      'Maharashtra',    '2022-10-03', 28, 'F'),
('Nikhil',     'Pillai',      'nikhil.pillai@gmail.com',     '9876501015', 'Mumbai',      'Maharashtra',    '2021-05-29', 27, 'M'),
-- Delhi, Delhi (10)
('Abhishek',   'Bose',        'abhishek.bose@gmail.com',     '9876501016', 'Delhi',       'Delhi',          '2020-03-10', 29, 'M'),
('Sonal',      'Das',         'sonal.das@gmail.com',         '9876501017', 'Delhi',       'Delhi',          '2022-07-14', 26, 'F'),
('Deepak',     'Roy',         'deepak.roy@gmail.com',        '9876501018', 'Delhi',       'Delhi',          '2021-11-20', 34, 'M'),
('Ananya',     'Chatterjee',  'ananya.chatterjee@gmail.com', '9876501019', 'Delhi',       'Delhi',          '2023-01-05', 23, 'F'),
('Manish',     'Mukherjee',   'manish.mukherjee@gmail.com',  '9876501020', 'Delhi',       'Delhi',          '2021-04-15', 31, 'M'),
('Shruti',     'Kapoor',      'shruti.kapoor@gmail.com',     '9876501021', 'Delhi',       'Delhi',          '2022-09-28', 27, 'F'),
('Ravi',       'Malhotra',    'ravi.malhotra@gmail.com',     '9876501022', 'Delhi',       'Delhi',          '2020-06-18', 36, 'M'),
('Nisha',      'Chopra',      'nisha.chopra@gmail.com',      '9876501023', 'Delhi',       'Delhi',          '2021-02-25', 25, 'F'),
('Suresh',     'Sehgal',      'suresh.sehgal@gmail.com',     '9876501024', 'Delhi',       'Delhi',          '2020-10-12', 40, 'M'),
('Preeti',     'Saxena',      'preeti.saxena@gmail.com',     '9876501025', 'Delhi',       'Delhi',          '2022-03-07', 28, 'F'),
-- Bangalore, Karnataka (10)
('Amit',       'Pandey',      'amit.pandey@gmail.com',       '9876501026', 'Bangalore',   'Karnataka',      '2021-07-19', 29, 'M'),
('Swati',      'Mishra',      'swati.mishra@gmail.com',      '9876501027', 'Bangalore',   'Karnataka',      '2022-11-30', 24, 'F'),
('Rajesh',     'Tiwari',      'rajesh.tiwari@gmail.com',     '9876501028', 'Bangalore',   'Karnataka',      '2020-05-14', 37, 'M'),
('Kritika',    'Dubey',       'kritika.dubey@gmail.com',     '9876501029', 'Bangalore',   'Karnataka',      '2023-03-21', 22, 'F'),
('Pradeep',    'Srivastava',  'pradeep.srivastava@gmail.com','9876501030', 'Bangalore',   'Karnataka',      '2021-01-08', 33, 'M'),
('Pallavi',    'Sharma',      'pallavi.sharma@gmail.com',    '9876501031', 'Bangalore',   'Karnataka',      '2022-05-17', 30, 'F'),
('Akash',      'Verma',       'akash.verma@gmail.com',       '9876501032', 'Bangalore',   'Karnataka',      '2021-09-04', 26, 'M'),
('Aarti',      'Singh',       'aarti.singh@gmail.com',       '9876501033', 'Bangalore',   'Karnataka',      '2020-12-29', 28, 'F'),
('Vishal',     'Kumar',       'vishal.kumar@gmail.com',      '9876501034', 'Bangalore',   'Karnataka',      '2022-02-11', 32, 'M'),
('Sunita',     'Gupta',       'sunita.gupta@gmail.com',      '9876501035', 'Bangalore',   'Karnataka',      '2021-06-26', 27, 'F'),
-- Chennai, Tamil Nadu (7)
('Gaurav',     'Patel',       'gaurav.patel@gmail.com',      '9876501036', 'Chennai',     'Tamil Nadu',     '2020-08-08', 29, 'M'),
('Rekha',      'Shah',        'rekha.shah@gmail.com',        '9876501037', 'Chennai',     'Tamil Nadu',     '2022-01-22', 35, 'F'),
('Ankit',      'Mehta',       'ankit.mehta@gmail.com',       '9876501038', 'Chennai',     'Tamil Nadu',     '2021-10-16', 27, 'M'),
('Geeta',      'Joshi',       'geeta.joshi@gmail.com',       '9876501039', 'Chennai',     'Tamil Nadu',     '2020-04-03', 31, 'F'),
('Sumit',      'Agarwal',     'sumit.agarwal@gmail.com',     '9876501040', 'Chennai',     'Tamil Nadu',     '2023-05-09', 24, 'M'),
('Usha',       'Nair',        'usha.nair@gmail.com',         '9876501041', 'Chennai',     'Tamil Nadu',     '2022-08-25', 26, 'F'),
('Tushar',     'Iyer',        'tushar.iyer@gmail.com',       '9876501042', 'Chennai',     'Tamil Nadu',     '2021-03-14', 30, 'M'),
-- Hyderabad, Telangana (8)
('Harsh',      'Reddy',       'harsh.reddy@gmail.com',       '9876501043', 'Hyderabad',   'Telangana',      '2022-07-31', 28, 'M'),
('Sushma',     'Rao',         'sushma.rao@gmail.com',        '9876501044', 'Hyderabad',   'Telangana',      '2020-11-15', 32, 'F'),
('Rohit',      'Pillai',      'rohit.pillai@gmail.com',      '9876501045', 'Hyderabad',   'Telangana',      '2021-06-07', 25, 'M'),
('Mamta',      'Bose',        'mamta.bose@gmail.com',        '9876501046', 'Hyderabad',   'Telangana',      '2023-02-18', 29, 'F'),
('Vivek',      'Das',         'vivek.das@gmail.com',         '9876501047', 'Hyderabad',   'Telangana',      '2020-09-30', 35, 'M'),
('Kavita',     'Roy',         'kavita.roy@gmail.com',        '9876501048', 'Hyderabad',   'Telangana',      '2022-04-12', 23, 'F'),
('Ajay',       'Chatterjee',  'ajay.chatterjee@gmail.com',   '9876501049', 'Hyderabad',   'Telangana',      '2021-12-25', 31, 'M'),
('Sakshi',     'Mukherjee',   'sakshi.mukherjee@gmail.com',  '9876501050', 'Hyderabad',   'Telangana',      '2022-10-06', 27, 'F'),
-- Pune, Maharashtra (7)
('Vijay',      'Kapoor',      'vijay.kapoor@gmail.com',      '9876501051', 'Pune',        'Maharashtra',    '2021-08-14', 33, 'M'),
('Tanvi',      'Malhotra',    'tanvi.malhotra@gmail.com',    '9876501052', 'Pune',        'Maharashtra',    '2020-05-28', 26, 'F'),
('Sandeep',    'Chopra',      'sandeep.chopra@gmail.com',    '9876501053', 'Pune',        'Maharashtra',    '2022-12-01', 29, 'M'),
('Ishita',     'Sehgal',      'ishita.sehgal@gmail.com',     '9876501054', 'Pune',        'Maharashtra',    '2021-04-19', 24, 'F'),
('Mohit',      'Saxena',      'mohit.saxena@gmail.com',      '9876501055', 'Pune',        'Maharashtra',    '2020-10-23', 36, 'M'),
('Aditi',      'Pandey',      'aditi.pandey@gmail.com',      '9876501056', 'Pune',        'Maharashtra',    '2023-01-30', 28, 'F'),
('Sachin',     'Mishra',      'sachin.mishra@gmail.com',     '9876501057', 'Pune',        'Maharashtra',    '2021-07-11', 31, 'M'),
-- Kolkata, West Bengal (6)
('Yash',       'Tiwari',      'yash.tiwari@gmail.com',       '9876501058', 'Kolkata',     'West Bengal',    '2022-03-24', 27, 'M'),
('Simran',     'Dubey',       'simran.dubey@gmail.com',      '9876501059', 'Kolkata',     'West Bengal',    '2021-09-06', 25, 'F'),
('Shubham',    'Srivastava',  'shubham.srivastava@gmail.com','9876501060', 'Kolkata',     'West Bengal',    '2020-06-17', 29, 'M'),
('Kavya',      'Sharma',      'kavya.sharma@gmail.com',      '9876501061', 'Kolkata',     'West Bengal',    '2022-11-09', 23, 'F'),
('Aman',       'Verma',       'aman.verma@gmail.com',        '9876501062', 'Kolkata',     'West Bengal',    '2021-02-14', 34, 'M'),
('Pallavi',    'Singh',       'pallavi.singh@gmail.com',     '9876501063', 'Kolkata',     'West Bengal',    '2023-04-27', 30, 'F'),
-- Jaipur, Rajasthan (6)
('Pankaj',     'Kumar',       'pankaj.kumar@gmail.com',      '9876501064', 'Jaipur',      'Rajasthan',      '2020-08-01', 32, 'M'),
('Neha',       'Gupta',       'neha.gupta@gmail.com',        '9876501065', 'Jaipur',      'Rajasthan',      '2022-06-15', 27, 'F'),
('Sanjay',     'Patel',       'sanjay.patel@gmail.com',      '9876501066', 'Jaipur',      'Rajasthan',      '2021-01-28', 38, 'M'),
('Riya',       'Shah',        'riya.shah@gmail.com',         '9876501067', 'Jaipur',      'Rajasthan',      '2023-03-12', 22, 'F'),
('Ramesh',     'Mehta',       'ramesh.mehta@gmail.com',      '9876501068', 'Jaipur',      'Rajasthan',      '2020-11-05', 41, 'M'),
('Priya',      'Joshi',       'priya.joshi@gmail.com',       '9876501069', 'Jaipur',      'Rajasthan',      '2022-09-18', 29, 'F'),
-- Ahmedabad, Gujarat (6)
('Dev',        'Agarwal',     'dev.agarwal@gmail.com',       '9876501070', 'Ahmedabad',   'Gujarat',        '2021-05-22', 26, 'M'),
('Anjali',     'Nair',        'anjali.nair@gmail.com',       '9876501071', 'Ahmedabad',   'Gujarat',        '2020-12-14', 31, 'F'),
('Naveen',     'Iyer',        'naveen.iyer@gmail.com',       '9876501072', 'Ahmedabad',   'Gujarat',        '2022-08-07', 28, 'M'),
('Sneha',      'Reddy',       'sneha.reddy@gmail.com',       '9876501073', 'Ahmedabad',   'Gujarat',        '2021-04-30', 24, 'F'),
('Kunal',      'Rao',         'kunal.rao@gmail.com',         '9876501074', 'Ahmedabad',   'Gujarat',        '2023-01-16', 33, 'M'),
('Divya',      'Pillai',      'divya.pillai@gmail.com',      '9876501075', 'Ahmedabad',   'Gujarat',        '2022-05-01', 27, 'F'),
-- Surat, Gujarat (5)
('Varun',      'Bose',        'varun.bose@gmail.com',        '9876501076', 'Surat',       'Gujarat',        '2020-07-19', 30, 'M'),
('Meera',      'Roy',         'meera.roy@gmail.com',         '9876501077', 'Surat',       'Gujarat',        '2022-02-08', 26, 'F'),
('Lalit',      'Chatterjee',  'lalit.chatterjee@gmail.com',  '9876501078', 'Surat',       'Gujarat',        '2021-10-23', 35, 'M'),
('Ananya',     'Mukherjee',   'ananya.mukherjee@gmail.com',  '9876501079', 'Surat',       'Gujarat',        '2023-06-04', 23, 'F'),
('Arun',       'Kapoor',      'arun.kapoor@gmail.com',       '9876501080', 'Surat',       'Gujarat',        '2021-08-31', 29, 'M'),
-- Lucknow, Uttar Pradesh (5)
('Dhruv',      'Malhotra',    'dhruv.malhotra@gmail.com',    '9876501081', 'Lucknow',     'Uttar Pradesh',  '2022-04-16', 27, 'M'),
('Nikita',     'Chopra',      'nikita.chopra@gmail.com',     '9876501082', 'Lucknow',     'Uttar Pradesh',  '2020-09-11', 25, 'F'),
('Priyesh',    'Sehgal',      'priyesh.sehgal@gmail.com',    '9876501083', 'Lucknow',     'Uttar Pradesh',  '2021-11-27', 32, 'M'),
('Kratika',    'Saxena',      'kratika.saxena@gmail.com',    '9876501084', 'Lucknow',     'Uttar Pradesh',  '2022-07-20', 28, 'F'),
('Chirag',     'Pandey',      'chirag.pandey@gmail.com',     '9876501085', 'Lucknow',     'Uttar Pradesh',  '2020-03-05', 34, 'M'),
-- Chandigarh, Punjab (4)
('Gurpreet',   'Singh',       'gurpreet.singh@gmail.com',    '9876501086', 'Chandigarh',  'Punjab',         '2021-06-14', 29, 'M'),
('Harpreet',   'Kaur',        'harpreet.kaur@gmail.com',     '9876501087', 'Chandigarh',  'Punjab',         '2022-12-28', 24, 'F'),
('Jaspreet',   'Bhatia',      'jaspreet.bhatia@gmail.com',   '9876501088', 'Chandigarh',  'Punjab',         '2020-10-07', 36, 'M'),
('Manpreet',   'Kaur',        'manpreet.kaur@gmail.com',     '9876501089', 'Chandigarh',  'Punjab',         '2023-02-19', 27, 'F'),
-- Indore, Madhya Pradesh (4)
('Atul',       'Mishra',      'atul.mishra@gmail.com',       '9876501090', 'Indore',      'Madhya Pradesh', '2021-09-22', 31, 'M'),
('Pratibha',   'Tiwari',      'pratibha.tiwari@gmail.com',   '9876501091', 'Indore',      'Madhya Pradesh', '2022-06-05', 26, 'F'),
('Vaibhav',    'Dubey',       'vaibhav.dubey@gmail.com',     '9876501092', 'Indore',      'Madhya Pradesh', '2020-04-18', 38, 'M'),
('Rashmi',     'Srivastava',  'rashmi.srivastava@gmail.com', '9876501093', 'Indore',      'Madhya Pradesh', '2021-12-10', 30, 'F'),
-- Kochi, Kerala (4)
('Arun',       'Nair',        'arun.nair@gmail.com',         '9876501094', 'Kochi',       'Kerala',         '2022-03-29', 28, 'M'),
('Lekha',      'Pillai',      'lekha.pillai@gmail.com',      '9876501095', 'Kochi',       'Kerala',         '2020-11-16', 33, 'F'),
('Vineeth',    'Menon',       'vineeth.menon@gmail.com',     '9876501096', 'Kochi',       'Kerala',         '2021-07-03', 25, 'M'),
('Sreeja',     'Iyer',        'sreeja.iyer@gmail.com',       '9876501097', 'Kochi',       'Kerala',         '2023-05-21', 22, 'F'),
-- Coimbatore, Tamil Nadu (3)
('Manoj',      'Krishnan',    'manoj.krishnan@gmail.com',    '9876501098', 'Coimbatore',  'Tamil Nadu',     '2021-02-08', 35, 'M'),
('Pavithra',   'Suresh',      'pavithra.suresh@gmail.com',   '9876501099', 'Coimbatore',  'Tamil Nadu',     '2022-09-14', 27, 'F'),
('Karthik',    'Rajendran',   'karthik.rajendran@gmail.com', '9876501100', 'Coimbatore',  'Tamil Nadu',     '2020-07-26', 30, 'M');

-- ============================================================
--  PRODUCTS  (50 rows)
-- ============================================================
INSERT INTO products (product_name, category, price, stock_quantity, supplier) VALUES
-- Electronics (10)
('Samsung Galaxy M54 5G',                  'Electronics',    24999.00,  85,  'Samsung India'),
('Apple AirPods Pro 2nd Gen',              'Electronics',    22900.00,  45,  'Apple India'),
('Sony WH-1000XM5 Headphones',             'Electronics',    29990.00,  30,  'Sony India'),
('Lenovo IdeaPad Slim 3 Laptop',           'Electronics',    42999.00,  25,  'Lenovo India'),
('HP DeskJet 2331 Printer',                'Electronics',     8499.00,  50,  'HP India'),
('Redmi Smart TV 43 Inch',                 'Electronics',    23999.00,  40,  'Xiaomi India'),
('boAt Rockerz 450 Headphones',            'Electronics',     1499.00, 200,  'boAt Lifestyle'),
('Canon EOS 1500D DSLR Camera',            'Electronics',    32999.00,  20,  'Canon India'),
('JBL Flip 6 Portable Speaker',            'Electronics',     9999.00,  75,  'JBL India'),
('Mi Power Bank 20000mAh',                 'Electronics',     1299.00, 150,  'Xiaomi India'),
-- Clothing (10)
('Men Cotton Polo T-Shirt',                'Clothing',          599.00, 300,  'Fabindia'),
('Women Anarkali Kurti Set',               'Clothing',          899.00, 250,  'Biba'),
('Levis 511 Slim Fit Jeans',               'Clothing',         2999.00, 120,  'Levis India'),
('Men Formal Full Sleeve Shirt',           'Clothing',          799.00, 200,  'Peter England'),
('Women Salwar Suit Material',             'Clothing',         1299.00, 180,  'Biba'),
('Kids Printed T-Shirt Pack of 3',         'Clothing',          499.00, 350,  'Hopscotch'),
('Men Ethnic Straight Kurta',              'Clothing',         1099.00, 160,  'Fabindia'),
('Unisex Sports Track Pants',              'Clothing',          699.00, 220,  'Wildcraft'),
('Women Denim Jacket',                     'Clothing',         1799.00,  90,  'Roadster'),
('Men Woolen Round Neck Sweater',          'Clothing',         1499.00, 100,  'Monte Carlo'),
-- Groceries (8)
('India Gate Basmati Rice 5kg',            'Groceries',         449.00, 500,  'KRBL Ltd'),
('Tata Toor Dal 2kg',                      'Groceries',         249.00, 400,  'Tata Consumer'),
('Fortune Sunflower Oil 5L',               'Groceries',         699.00, 300,  'Adani Wilmar'),
('Aashirvaad Whole Wheat Atta 10kg',       'Groceries',         399.00, 600,  'ITC Ltd'),
('Amul Butter 500g',                       'Groceries',         280.00, 450,  'Amul'),
('Nestle MILO Drink Mix 400g',             'Groceries',         249.00, 350,  'Nestle India'),
('Dabur Honey 500g',                       'Groceries',         399.00, 280,  'Dabur India'),
('Tata Salt Vacuum Iodized 2kg',           'Groceries',          55.00, 800,  'Tata Consumer'),
-- Home & Kitchen (8)
('Prestige Pressure Cooker 5L',            'Home & Kitchen',   2199.00, 150,  'TTK Prestige'),
('Preethi Eco Plus Mixer Grinder',         'Home & Kitchen',   3299.00, 100,  'Preethi'),
('Milton Thermosteel Flask 1L',            'Home & Kitchen',    899.00, 200,  'Milton'),
('Borosil Vision Glass Set of 6',          'Home & Kitchen',    699.00, 180,  'Borosil'),
('Philips HD9252 Air Fryer',               'Home & Kitchen',   6999.00,  60,  'Philips India'),
('Bajaj Majesty ICX7 Induction Cooktop',   'Home & Kitchen',   1799.00, 120,  'Bajaj Electricals'),
('Cello Checkers Plastic Storage Set',     'Home & Kitchen',    599.00, 250,  'Cello'),
('Pigeon Taper Non-Stick Frying Pan',      'Home & Kitchen',    799.00, 170,  'Pigeon'),
-- Books (7)
('Wings of Fire by APJ Abdul Kalam',       'Books',             199.00, 400,  'Universities Press'),
('The Alchemist by Paulo Coelho',          'Books',             299.00, 350,  'HarperCollins India'),
('Atomic Habits by James Clear',           'Books',             349.00, 300,  'Penguin Random House'),
('Rich Dad Poor Dad by Kiyosaki',          'Books',             249.00, 320,  'Manjul Publishing'),
('Ikigai by Francesc Miralles',            'Books',             249.00, 280,  'Penguin Random House'),
('Deep Work by Cal Newport',               'Books',             329.00, 250,  'Hachette India'),
('The Psychology of Money by Housel',      'Books',             299.00, 310,  'Jaico Publishing'),
-- Sports (7)
('SG Cobra Xtreme Cricket Bat',            'Sports',           2499.00,  80,  'SG Sports'),
('Nivia Storm Football Size 5',            'Sports',            799.00, 130,  'Nivia Sports'),
('Cosco CBX 450 Badminton Set',            'Sports',            999.00, 110,  'Cosco India'),
('Strauss Anti-Skid Yoga Mat 6mm',         'Sports',            599.00, 200,  'Strauss'),
('Aurion Adjustable Skipping Rope',        'Sports',            199.00, 300,  'Aurion'),
('Kore PVC Dumbbell Set 5kg Pair',         'Sports',           1299.00, 120,  'Kore'),
('Adidas Runfalcon 3.0 Running Shoes',     'Sports',           3999.00,  70,  'Adidas India');

-- ============================================================
--  ORDERS  (500 rows)
-- ============================================================
INSERT INTO orders (customer_id, order_date, status, payment_method) VALUES
-- Batch 1: Jan–Feb 2023
(1,  '2023-01-05', 'Delivered', 'UPI'),          -- 1
(23, '2023-01-07', 'Delivered', 'Credit Card'),  -- 2
(45, '2023-01-10', 'Delivered', 'Debit Card'),   -- 3
(67, '2023-01-12', 'Delivered', 'UPI'),          -- 4
(89, '2023-01-15', 'Cancelled', 'Credit Card'),  -- 5
(12, '2023-01-18', 'Delivered', 'UPI'),          -- 6
(34, '2023-01-20', 'Delivered', 'Cash'),         -- 7
(56, '2023-01-22', 'Delivered', 'Debit Card'),   -- 8
(78, '2023-01-25', 'Delivered', 'UPI'),          -- 9
(100,'2023-01-28', 'Cancelled', 'Credit Card'),  -- 10
(5,  '2023-02-01', 'Delivered', 'UPI'),          -- 11
(28, '2023-02-03', 'Delivered', 'Debit Card'),   -- 12
(50, '2023-02-05', 'Delivered', 'UPI'),          -- 13
(72, '2023-02-08', 'Delivered', 'Cash'),         -- 14
(14, '2023-02-10', 'Cancelled', 'Credit Card'),  -- 15
(36, '2023-02-12', 'Delivered', 'UPI'),          -- 16
(58, '2023-02-15', 'Delivered', 'Debit Card'),   -- 17
(80, '2023-02-18', 'Delivered', 'UPI'),          -- 18
(22, '2023-02-20', 'Delivered', 'Credit Card'),  -- 19
(44, '2023-02-22', 'Delivered', 'UPI'),          -- 20
(66, '2023-02-25', 'Cancelled', 'Debit Card'),   -- 21
(88, '2023-02-27', 'Delivered', 'UPI'),          -- 22
(10, '2023-02-28', 'Delivered', 'Cash'),         -- 23
(32, '2023-03-01', 'Delivered', 'UPI'),          -- 24
(54, '2023-03-03', 'Delivered', 'Credit Card'),  -- 25
-- Batch 2: Mar–Apr 2023
(76, '2023-03-05', 'Delivered', 'UPI'),          -- 26
(98, '2023-03-07', 'Delivered', 'Debit Card'),   -- 27
(19, '2023-03-10', 'Delivered', 'UPI'),          -- 28
(41, '2023-03-12', 'Cancelled', 'Credit Card'),  -- 29
(63, '2023-03-15', 'Delivered', 'Cash'),         -- 30
(85, '2023-03-18', 'Delivered', 'UPI'),          -- 31
(7,  '2023-03-20', 'Delivered', 'Debit Card'),   -- 32
(29, '2023-03-22', 'Delivered', 'UPI'),          -- 33
(51, '2023-03-25', 'Delivered', 'Credit Card'),  -- 34
(73, '2023-03-28', 'Delivered', 'UPI'),          -- 35
(95, '2023-03-30', 'Cancelled', 'Cash'),         -- 36
(16, '2023-04-02', 'Delivered', 'UPI'),          -- 37
(38, '2023-04-04', 'Delivered', 'Debit Card'),   -- 38
(60, '2023-04-07', 'Delivered', 'UPI'),          -- 39
(82, '2023-04-09', 'Delivered', 'Credit Card'),  -- 40
(4,  '2023-04-12', 'Delivered', 'UPI'),          -- 41
(26, '2023-04-14', 'Delivered', 'Cash'),         -- 42
(48, '2023-04-17', 'Cancelled', 'Debit Card'),   -- 43
(70, '2023-04-20', 'Delivered', 'UPI'),          -- 44
(92, '2023-04-22', 'Delivered', 'Credit Card'),  -- 45
(13, '2023-04-25', 'Delivered', 'UPI'),          -- 46
(35, '2023-04-27', 'Delivered', 'Debit Card'),   -- 47
(57, '2023-04-30', 'Delivered', 'UPI'),          -- 48
(79, '2023-05-02', 'Delivered', 'Cash'),         -- 49
(1,  '2023-05-05', 'Delivered', 'UPI'),          -- 50
-- Batch 3: May–Jun 2023
(21, '2023-05-07', 'Delivered', 'Credit Card'),  -- 51
(43, '2023-05-10', 'Delivered', 'UPI'),          -- 52
(65, '2023-05-12', 'Delivered', 'Debit Card'),   -- 53
(87, '2023-05-15', 'Cancelled', 'UPI'),          -- 54
(9,  '2023-05-18', 'Delivered', 'Cash'),         -- 55
(31, '2023-05-20', 'Delivered', 'UPI'),          -- 56
(53, '2023-05-23', 'Delivered', 'Credit Card'),  -- 57
(75, '2023-05-25', 'Delivered', 'UPI'),          -- 58
(97, '2023-05-28', 'Delivered', 'Debit Card'),   -- 59
(18, '2023-05-30', 'Cancelled', 'UPI'),          -- 60
(40, '2023-06-02', 'Delivered', 'Cash'),         -- 61
(62, '2023-06-05', 'Delivered', 'UPI'),          -- 62
(84, '2023-06-07', 'Delivered', 'Credit Card'),  -- 63
(6,  '2023-06-10', 'Delivered', 'UPI'),          -- 64
(27, '2023-06-12', 'Delivered', 'Debit Card'),   -- 65
(49, '2023-06-15', 'Delivered', 'UPI'),          -- 66
(71, '2023-06-18', 'Cancelled', 'Credit Card'),  -- 67
(93, '2023-06-20', 'Delivered', 'UPI'),          -- 68
(15, '2023-06-22', 'Delivered', 'Cash'),         -- 69
(37, '2023-06-25', 'Delivered', 'UPI'),          -- 70
(59, '2023-06-27', 'Delivered', 'Debit Card'),   -- 71
(81, '2023-06-30', 'Delivered', 'UPI'),          -- 72
(3,  '2023-07-02', 'Delivered', 'Credit Card'),  -- 73
(24, '2023-07-04', 'Delivered', 'UPI'),          -- 74
(46, '2023-07-07', 'Cancelled', 'Cash'),         -- 75
-- Batch 4: Jul–Aug 2023
(68, '2023-07-09', 'Delivered', 'UPI'),          -- 76
(90, '2023-07-12', 'Delivered', 'Credit Card'),  -- 77
(11, '2023-07-14', 'Delivered', 'UPI'),          -- 78
(33, '2023-07-17', 'Delivered', 'Debit Card'),   -- 79
(55, '2023-07-19', 'Delivered', 'UPI'),          -- 80
(77, '2023-07-22', 'Cancelled', 'Credit Card'),  -- 81
(99, '2023-07-25', 'Delivered', 'UPI'),          -- 82
(20, '2023-07-27', 'Delivered', 'Cash'),         -- 83
(42, '2023-07-30', 'Delivered', 'UPI'),          -- 84
(64, '2023-08-01', 'Delivered', 'Credit Card'),  -- 85
(86, '2023-08-04', 'Delivered', 'UPI'),          -- 86
(8,  '2023-08-06', 'Cancelled', 'Debit Card'),   -- 87
(30, '2023-08-09', 'Delivered', 'UPI'),          -- 88
(52, '2023-08-11', 'Delivered', 'Cash'),         -- 89
(74, '2023-08-14', 'Delivered', 'UPI'),          -- 90
(96, '2023-08-16', 'Delivered', 'Credit Card'),  -- 91
(17, '2023-08-19', 'Delivered', 'UPI'),          -- 92
(39, '2023-08-21', 'Cancelled', 'Debit Card'),   -- 93
(61, '2023-08-24', 'Delivered', 'UPI'),          -- 94
(83, '2023-08-26', 'Delivered', 'Credit Card'),  -- 95
(2,  '2023-08-29', 'Delivered', 'UPI'),          -- 96
(25, '2023-08-31', 'Delivered', 'Cash'),         -- 97
(47, '2023-09-03', 'Delivered', 'UPI'),          -- 98
(69, '2023-09-05', 'Cancelled', 'Credit Card'),  -- 99
(91, '2023-09-08', 'Delivered', 'UPI'),         -- 100
-- Batch 5: Sep–Oct 2023
(13, '2023-09-10', 'Delivered', 'Debit Card'),  -- 101
(35, '2023-09-13', 'Delivered', 'UPI'),         -- 102
(57, '2023-09-15', 'Delivered', 'Credit Card'), -- 103
(79, '2023-09-18', 'Cancelled', 'UPI'),         -- 104
(1,  '2023-09-20', 'Delivered', 'Cash'),        -- 105
(22, '2023-09-23', 'Delivered', 'UPI'),         -- 106
(44, '2023-09-25', 'Delivered', 'Debit Card'),  -- 107
(66, '2023-09-28', 'Delivered', 'UPI'),         -- 108
(88, '2023-09-30', 'Delivered', 'Credit Card'), -- 109
(10, '2023-10-03', 'Cancelled', 'UPI'),         -- 110
(32, '2023-10-05', 'Delivered', 'Cash'),        -- 111
(54, '2023-10-08', 'Delivered', 'UPI'),         -- 112
(76, '2023-10-10', 'Delivered', 'Credit Card'), -- 113
(98, '2023-10-13', 'Delivered', 'UPI'),         -- 114
(19, '2023-10-15', 'Cancelled', 'Debit Card'),  -- 115
(41, '2023-10-18', 'Delivered', 'UPI'),         -- 116
(63, '2023-10-20', 'Delivered', 'Cash'),        -- 117
(85, '2023-10-23', 'Delivered', 'UPI'),         -- 118
(7,  '2023-10-25', 'Delivered', 'Credit Card'), -- 119
(29, '2023-10-28', 'Cancelled', 'UPI'),         -- 120
(51, '2023-10-31', 'Delivered', 'Debit Card'),  -- 121
(73, '2023-11-02', 'Delivered', 'UPI'),         -- 122
(95, '2023-11-05', 'Delivered', 'Cash'),        -- 123
(16, '2023-11-07', 'Delivered', 'UPI'),         -- 124
(38, '2023-11-10', 'Cancelled', 'Credit Card'), -- 125
-- Batch 6: Nov–Dec 2023
(60, '2023-11-12', 'Delivered', 'UPI'),         -- 126
(82, '2023-11-15', 'Delivered', 'Debit Card'),  -- 127
(4,  '2023-11-17', 'Delivered', 'UPI'),         -- 128
(26, '2023-11-20', 'Delivered', 'Credit Card'), -- 129
(48, '2023-11-22', 'Cancelled', 'UPI'),         -- 130
(70, '2023-11-25', 'Delivered', 'Cash'),        -- 131
(92, '2023-11-27', 'Delivered', 'UPI'),         -- 132
(14, '2023-11-30', 'Delivered', 'Debit Card'),  -- 133
(36, '2023-12-02', 'Delivered', 'UPI'),         -- 134
(58, '2023-12-05', 'Delivered', 'Credit Card'), -- 135
(80, '2023-12-07', 'Delivered', 'UPI'),         -- 136
(2,  '2023-12-10', 'Cancelled', 'Cash'),        -- 137
(24, '2023-12-12', 'Delivered', 'UPI'),         -- 138
(46, '2023-12-15', 'Delivered', 'Credit Card'), -- 139
(68, '2023-12-17', 'Delivered', 'UPI'),         -- 140
(90, '2023-12-20', 'Delivered', 'Debit Card'),  -- 141
(11, '2023-12-22', 'Delivered', 'UPI'),         -- 142
(33, '2023-12-24', 'Delivered', 'Cash'),        -- 143
(55, '2023-12-26', 'Cancelled', 'Credit Card'), -- 144
(77, '2023-12-28', 'Delivered', 'UPI'),         -- 145
(99, '2023-12-30', 'Delivered', 'Debit Card'),  -- 146
(20, '2024-01-02', 'Delivered', 'UPI'),         -- 147
(42, '2024-01-04', 'Delivered', 'Credit Card'), -- 148
(64, '2024-01-07', 'Cancelled', 'UPI'),         -- 149
(86, '2024-01-09', 'Delivered', 'Cash'),        -- 150
-- Batch 7: Jan–Feb 2024
(8,  '2024-01-12', 'Delivered', 'UPI'),         -- 151
(30, '2024-01-14', 'Delivered', 'Credit Card'), -- 152
(52, '2024-01-17', 'Delivered', 'UPI'),         -- 153
(74, '2024-01-19', 'Cancelled', 'Debit Card'),  -- 154
(96, '2024-01-22', 'Delivered', 'UPI'),         -- 155
(17, '2024-01-24', 'Delivered', 'Cash'),        -- 156
(39, '2024-01-27', 'Delivered', 'UPI'),         -- 157
(61, '2024-01-29', 'Delivered', 'Credit Card'), -- 158
(83, '2024-02-01', 'Cancelled', 'UPI'),         -- 159
(5,  '2024-02-03', 'Delivered', 'Debit Card'),  -- 160
(27, '2024-02-06', 'Delivered', 'UPI'),         -- 161
(49, '2024-02-08', 'Delivered', 'Credit Card'), -- 162
(71, '2024-02-11', 'Delivered', 'UPI'),         -- 163
(93, '2024-02-13', 'Cancelled', 'Cash'),        -- 164
(15, '2024-02-16', 'Delivered', 'UPI'),         -- 165
(37, '2024-02-18', 'Delivered', 'Debit Card'),  -- 166
(59, '2024-02-21', 'Delivered', 'UPI'),         -- 167
(81, '2024-02-23', 'Delivered', 'Credit Card'), -- 168
(3,  '2024-02-26', 'Cancelled', 'UPI'),         -- 169
(25, '2024-02-28', 'Delivered', 'Cash'),        -- 170
(47, '2024-03-02', 'Delivered', 'UPI'),         -- 171
(69, '2024-03-04', 'Delivered', 'Credit Card'), -- 172
(91, '2024-03-07', 'Delivered', 'UPI'),         -- 173
(13, '2024-03-09', 'Cancelled', 'Debit Card'),  -- 174
(35, '2024-03-12', 'Delivered', 'UPI'),         -- 175
-- Batch 8: Mar–Apr 2024
(57, '2024-03-14', 'Delivered', 'Cash'),        -- 176
(79, '2024-03-17', 'Delivered', 'UPI'),         -- 177
(1,  '2024-03-19', 'Delivered', 'Credit Card'), -- 178
(22, '2024-03-22', 'Cancelled', 'UPI'),         -- 179
(44, '2024-03-24', 'Delivered', 'Debit Card'),  -- 180
(66, '2024-03-27', 'Delivered', 'UPI'),         -- 181
(88, '2024-03-29', 'Delivered', 'Cash'),        -- 182
(10, '2024-04-01', 'Delivered', 'UPI'),         -- 183
(32, '2024-04-03', 'Cancelled', 'Credit Card'), -- 184
(54, '2024-04-06', 'Delivered', 'UPI'),         -- 185
(76, '2024-04-08', 'Delivered', 'Debit Card'),  -- 186
(98, '2024-04-11', 'Delivered', 'UPI'),         -- 187
(19, '2024-04-13', 'Delivered', 'Cash'),        -- 188
(41, '2024-04-16', 'Cancelled', 'UPI'),         -- 189
(63, '2024-04-18', 'Delivered', 'Credit Card'), -- 190
(85, '2024-04-21', 'Delivered', 'UPI'),         -- 191
(7,  '2024-04-23', 'Delivered', 'Debit Card'),  -- 192
(29, '2024-04-26', 'Delivered', 'UPI'),         -- 193
(51, '2024-04-28', 'Cancelled', 'Cash'),        -- 194
(73, '2024-05-01', 'Delivered', 'UPI'),         -- 195
(95, '2024-05-03', 'Delivered', 'Credit Card'), -- 196
(16, '2024-05-06', 'Delivered', 'UPI'),         -- 197
(38, '2024-05-08', 'Delivered', 'Debit Card'),  -- 198
(60, '2024-05-11', 'Cancelled', 'UPI'),         -- 199
(82, '2024-05-13', 'Delivered', 'Cash'),        -- 200
-- Batch 9: May–Jun 2024
(4,  '2024-05-16', 'Delivered', 'UPI'),         -- 201
(26, '2024-05-18', 'Delivered', 'Credit Card'), -- 202
(48, '2024-05-21', 'Delivered', 'UPI'),         -- 203
(70, '2024-05-23', 'Cancelled', 'Debit Card'),  -- 204
(92, '2024-05-26', 'Delivered', 'UPI'),         -- 205
(14, '2024-05-28', 'Delivered', 'Cash'),        -- 206
(36, '2024-05-31', 'Delivered', 'UPI'),         -- 207
(58, '2024-06-02', 'Delivered', 'Credit Card'), -- 208
(80, '2024-06-05', 'Cancelled', 'UPI'),         -- 209
(2,  '2024-06-07', 'Delivered', 'Debit Card'),  -- 210
(24, '2024-06-10', 'Delivered', 'UPI'),         -- 211
(46, '2024-06-12', 'Delivered', 'Cash'),        -- 212
(68, '2024-06-15', 'Delivered', 'UPI'),         -- 213
(90, '2024-06-17', 'Cancelled', 'Credit Card'), -- 214
(11, '2024-06-20', 'Delivered', 'UPI'),         -- 215
(33, '2024-06-22', 'Delivered', 'Debit Card'),  -- 216
(55, '2024-06-25', 'Delivered', 'UPI'),         -- 217
(77, '2024-06-27', 'Delivered', 'Cash'),        -- 218
(99, '2024-06-30', 'Cancelled', 'UPI'),         -- 219
(20, '2024-07-02', 'Delivered', 'Credit Card'), -- 220
(42, '2024-07-05', 'Delivered', 'UPI'),         -- 221
(64, '2024-07-07', 'Delivered', 'Debit Card'),  -- 222
(86, '2024-07-10', 'Delivered', 'UPI'),         -- 223
(8,  '2024-07-12', 'Cancelled', 'Cash'),        -- 224
(30, '2024-07-15', 'Delivered', 'UPI'),         -- 225
-- Batch 10: Jul–Aug 2024
(52, '2024-07-17', 'Delivered', 'Credit Card'), -- 226
(74, '2024-07-20', 'Delivered', 'UPI'),         -- 227
(96, '2024-07-22', 'Delivered', 'Debit Card'),  -- 228
(17, '2024-07-25', 'Cancelled', 'UPI'),         -- 229
(39, '2024-07-27', 'Delivered', 'Cash'),        -- 230
(61, '2024-07-30', 'Delivered', 'UPI'),         -- 231
(83, '2024-08-01', 'Delivered', 'Credit Card'), -- 232
(5,  '2024-08-04', 'Delivered', 'UPI'),         -- 233
(27, '2024-08-06', 'Cancelled', 'Debit Card'),  -- 234
(49, '2024-08-09', 'Delivered', 'UPI'),         -- 235
(71, '2024-08-11', 'Delivered', 'Cash'),        -- 236
(93, '2024-08-14', 'Delivered', 'UPI'),         -- 237
(15, '2024-08-16', 'Delivered', 'Credit Card'), -- 238
(37, '2024-08-19', 'Cancelled', 'UPI'),         -- 239
(59, '2024-08-21', 'Delivered', 'Debit Card'),  -- 240
(81, '2024-08-24', 'Delivered', 'UPI'),         -- 241
(3,  '2024-08-26', 'Delivered', 'Cash'),        -- 242
(25, '2024-08-29', 'Delivered', 'UPI'),         -- 243
(47, '2024-08-31', 'Cancelled', 'Credit Card'), -- 244
(69, '2024-09-03', 'Delivered', 'UPI'),         -- 245
(91, '2024-09-05', 'Delivered', 'Debit Card'),  -- 246
(13, '2024-09-08', 'Delivered', 'UPI'),         -- 247
(35, '2024-09-10', 'Delivered', 'Cash'),        -- 248
(57, '2024-09-13', 'Cancelled', 'UPI'),         -- 249
(79, '2024-09-15', 'Delivered', 'Credit Card'), -- 250
-- Batch 11: Sep–Oct 2024
(1,  '2024-09-18', 'Delivered', 'UPI'),         -- 251
(22, '2024-09-20', 'Delivered', 'Debit Card'),  -- 252
(44, '2024-09-23', 'Delivered', 'UPI'),         -- 253
(66, '2024-09-25', 'Cancelled', 'Cash'),        -- 254
(88, '2024-09-28', 'Delivered', 'UPI'),         -- 255
(10, '2024-09-30', 'Delivered', 'Credit Card'), -- 256
(32, '2024-10-03', 'Delivered', 'UPI'),         -- 257
(54, '2024-10-05', 'Delivered', 'Debit Card'),  -- 258
(76, '2024-10-08', 'Cancelled', 'UPI'),         -- 259
(98, '2024-10-10', 'Delivered', 'Cash'),        -- 260
(19, '2024-10-13', 'Delivered', 'UPI'),         -- 261
(41, '2024-10-15', 'Delivered', 'Credit Card'), -- 262
(63, '2024-10-18', 'Delivered', 'UPI'),         -- 263
(85, '2024-10-20', 'Cancelled', 'Debit Card'),  -- 264
(7,  '2024-10-23', 'Delivered', 'UPI'),         -- 265
(29, '2024-10-25', 'Delivered', 'Cash'),        -- 266
(51, '2024-10-28', 'Delivered', 'UPI'),         -- 267
(73, '2024-10-30', 'Delivered', 'Credit Card'), -- 268
(95, '2024-11-02', 'Cancelled', 'UPI'),         -- 269
(16, '2024-11-04', 'Delivered', 'Debit Card'),  -- 270
(38, '2024-11-07', 'Delivered', 'UPI'),         -- 271
(60, '2024-11-09', 'Delivered', 'Cash'),        -- 272
(82, '2024-11-12', 'Delivered', 'UPI'),         -- 273
(4,  '2024-11-14', 'Cancelled', 'Credit Card'), -- 274
(26, '2024-11-17', 'Delivered', 'UPI'),         -- 275
-- Batch 12: Nov–Dec 2024
(48, '2024-11-19', 'Delivered', 'Debit Card'),  -- 276
(70, '2024-11-22', 'Delivered', 'UPI'),         -- 277
(92, '2024-11-24', 'Delivered', 'Cash'),        -- 278
(14, '2024-11-27', 'Cancelled', 'UPI'),         -- 279
(36, '2024-11-29', 'Delivered', 'Credit Card'), -- 280
(58, '2024-12-02', 'Delivered', 'UPI'),         -- 281
(80, '2024-12-04', 'Delivered', 'Debit Card'),  -- 282
(2,  '2024-12-07', 'Delivered', 'UPI'),         -- 283
(24, '2024-12-09', 'Cancelled', 'Cash'),        -- 284
(46, '2024-12-12', 'Delivered', 'UPI'),         -- 285
(68, '2024-12-14', 'Delivered', 'Credit Card'), -- 286
(90, '2024-12-17', 'Delivered', 'UPI'),         -- 287
(11, '2024-12-19', 'Delivered', 'Debit Card'),  -- 288
(33, '2024-12-21', 'Cancelled', 'UPI'),         -- 289
(55, '2024-12-23', 'Delivered', 'Cash'),        -- 290
(77, '2024-12-26', 'Delivered', 'UPI'),         -- 291
(99, '2024-12-28', 'Delivered', 'Credit Card'), -- 292
(20, '2024-12-30', 'Delivered', 'UPI'),         -- 293
(42, '2025-01-02', 'Delivered', 'Debit Card'),  -- 294
(64, '2025-01-04', 'Cancelled', 'UPI'),         -- 295
(86, '2025-01-07', 'Delivered', 'Cash'),        -- 296
(8,  '2025-01-09', 'Delivered', 'UPI'),         -- 297
(30, '2025-01-12', 'Delivered', 'Credit Card'), -- 298
(52, '2025-01-14', 'Shipped',   'UPI'),         -- 299
(74, '2025-01-17', 'Delivered', 'Debit Card'),  -- 300
-- Batch 13: Jan–Feb 2025
(96, '2025-01-19', 'Delivered', 'UPI'),         -- 301
(17, '2025-01-22', 'Shipped',   'Cash'),        -- 302
(39, '2025-01-24', 'Delivered', 'UPI'),         -- 303
(61, '2025-01-27', 'Cancelled', 'Credit Card'), -- 304
(83, '2025-01-29', 'Delivered', 'UPI'),         -- 305
(5,  '2025-02-01', 'Delivered', 'Debit Card'),  -- 306
(27, '2025-02-03', 'Shipped',   'UPI'),         -- 307
(49, '2025-02-06', 'Delivered', 'Cash'),        -- 308
(71, '2025-02-08', 'Delivered', 'UPI'),         -- 309
(93, '2025-02-11', 'Cancelled', 'Credit Card'), -- 310
(15, '2025-02-13', 'Delivered', 'UPI'),         -- 311
(37, '2025-02-16', 'Delivered', 'Debit Card'),  -- 312
(59, '2025-02-18', 'Shipped',   'UPI'),         -- 313
(81, '2025-02-21', 'Delivered', 'Cash'),        -- 314
(3,  '2025-02-23', 'Delivered', 'UPI'),         -- 315
(25, '2025-02-26', 'Cancelled', 'Credit Card'), -- 316
(47, '2025-02-28', 'Delivered', 'UPI'),         -- 317
(69, '2025-03-03', 'Delivered', 'Debit Card'),  -- 318
(91, '2025-03-05', 'Shipped',   'UPI'),         -- 319
(13, '2025-03-08', 'Delivered', 'Cash'),        -- 320
(35, '2025-03-10', 'Delivered', 'UPI'),         -- 321
(57, '2025-03-13', 'Cancelled', 'Credit Card'), -- 322
(79, '2025-03-15', 'Delivered', 'UPI'),         -- 323
(1,  '2025-03-18', 'Delivered', 'Debit Card'),  -- 324
(22, '2025-03-20', 'Shipped',   'UPI'),         -- 325
-- Batch 14: Mar–Apr 2025
(44, '2025-03-23', 'Delivered', 'Cash'),        -- 326
(66, '2025-03-25', 'Delivered', 'UPI'),         -- 327
(88, '2025-03-28', 'Cancelled', 'Credit Card'), -- 328
(10, '2025-03-30', 'Delivered', 'UPI'),         -- 329
(32, '2025-04-02', 'Delivered', 'Debit Card'),  -- 330
(54, '2025-04-04', 'Shipped',   'UPI'),         -- 331
(76, '2025-04-07', 'Delivered', 'Cash'),        -- 332
(98, '2025-04-09', 'Delivered', 'UPI'),         -- 333
(19, '2025-04-12', 'Cancelled', 'Credit Card'), -- 334
(41, '2025-04-14', 'Delivered', 'UPI'),         -- 335
(63, '2025-04-17', 'Delivered', 'Debit Card'),  -- 336
(85, '2025-04-19', 'Shipped',   'UPI'),         -- 337
(7,  '2025-04-22', 'Delivered', 'Cash'),        -- 338
(29, '2025-04-24', 'Delivered', 'UPI'),         -- 339
(51, '2025-04-27', 'Cancelled', 'Credit Card'), -- 340
(73, '2025-04-29', 'Delivered', 'UPI'),         -- 341
(95, '2025-05-02', 'Delivered', 'Debit Card'),  -- 342
(16, '2025-05-04', 'Shipped',   'UPI'),         -- 343
(38, '2025-05-07', 'Delivered', 'Cash'),        -- 344
(60, '2025-05-09', 'Delivered', 'UPI'),         -- 345
(82, '2025-05-12', 'Cancelled', 'Credit Card'), -- 346
(4,  '2025-05-14', 'Delivered', 'UPI'),         -- 347
(26, '2025-05-17', 'Delivered', 'Debit Card'),  -- 348
(48, '2025-05-19', 'Shipped',   'UPI'),         -- 349
(70, '2025-05-22', 'Delivered', 'Cash'),        -- 350
-- Batch 15: May–Jun 2025
(92, '2025-05-24', 'Delivered', 'UPI'),         -- 351
(14, '2025-05-27', 'Cancelled', 'Credit Card'), -- 352
(36, '2025-05-29', 'Delivered', 'UPI'),         -- 353
(58, '2025-06-01', 'Delivered', 'Debit Card'),  -- 354
(80, '2025-06-03', 'Shipped',   'UPI'),         -- 355
(2,  '2025-06-06', 'Delivered', 'Cash'),        -- 356
(24, '2025-06-08', 'Delivered', 'UPI'),         -- 357
(46, '2025-06-11', 'Cancelled', 'Credit Card'), -- 358
(68, '2025-06-13', 'Delivered', 'UPI'),         -- 359
(90, '2025-06-16', 'Delivered', 'Debit Card'),  -- 360
(11, '2025-06-18', 'Shipped',   'UPI'),         -- 361
(33, '2025-06-21', 'Delivered', 'Cash'),        -- 362
(55, '2025-06-23', 'Delivered', 'UPI'),         -- 363
(77, '2025-06-26', 'Cancelled', 'Credit Card'), -- 364
(99, '2025-06-28', 'Delivered', 'UPI'),         -- 365
(20, '2025-07-01', 'Delivered', 'Debit Card'),  -- 366
(42, '2025-07-03', 'Shipped',   'UPI'),         -- 367
(64, '2025-07-06', 'Delivered', 'Cash'),        -- 368
(86, '2025-07-08', 'Delivered', 'UPI'),         -- 369
(8,  '2025-07-11', 'Cancelled', 'Credit Card'), -- 370
(30, '2025-07-13', 'Delivered', 'UPI'),         -- 371
(52, '2025-07-14', 'Delivered', 'Debit Card'),  -- 372
(74, '2025-07-17', 'Shipped',   'UPI'),         -- 373
(96, '2025-07-19', 'Delivered', 'Cash'),        -- 374
(17, '2025-07-22', 'Delivered', 'UPI'),         -- 375
-- Batch 16: Jul–Aug 2025
(39, '2025-07-24', 'Cancelled', 'Credit Card'), -- 376
(61, '2025-07-27', 'Delivered', 'UPI'),         -- 377
(83, '2025-07-29', 'Delivered', 'Debit Card'),  -- 378
(5,  '2025-08-01', 'Shipped',   'UPI'),         -- 379
(27, '2025-08-03', 'Delivered', 'Cash'),        -- 380
(49, '2025-08-06', 'Delivered', 'UPI'),         -- 381
(71, '2025-08-08', 'Cancelled', 'Credit Card'), -- 382
(93, '2025-08-11', 'Delivered', 'UPI'),         -- 383
(15, '2025-08-13', 'Delivered', 'Debit Card'),  -- 384
(37, '2025-08-16', 'Shipped',   'UPI'),         -- 385
(59, '2025-08-18', 'Delivered', 'Cash'),        -- 386
(81, '2025-08-21', 'Delivered', 'UPI'),         -- 387
(3,  '2025-08-23', 'Cancelled', 'Credit Card'), -- 388
(25, '2025-08-26', 'Delivered', 'UPI'),         -- 389
(47, '2025-08-28', 'Delivered', 'Debit Card'),  -- 390
(69, '2025-08-31', 'Shipped',   'UPI'),         -- 391
(91, '2025-09-02', 'Delivered', 'Cash'),        -- 392
(13, '2025-09-04', 'Delivered', 'UPI'),         -- 393
(35, '2025-09-07', 'Cancelled', 'Credit Card'), -- 394
(57, '2025-09-09', 'Delivered', 'UPI'),         -- 395
(79, '2025-09-12', 'Delivered', 'Debit Card'),  -- 396
(1,  '2025-09-14', 'Shipped',   'UPI'),         -- 397
(22, '2025-09-17', 'Delivered', 'Cash'),        -- 398
(44, '2025-09-19', 'Delivered', 'UPI'),         -- 399
(66, '2025-09-22', 'Cancelled', 'Credit Card'), -- 400
-- Batch 17: Sep–Oct 2025
(88, '2025-09-24', 'Delivered', 'UPI'),         -- 401
(10, '2025-09-27', 'Delivered', 'Debit Card'),  -- 402
(32, '2025-09-29', 'Shipped',   'UPI'),         -- 403
(54, '2025-10-02', 'Delivered', 'Cash'),        -- 404
(76, '2025-10-04', 'Delivered', 'UPI'),         -- 405
(98, '2025-10-07', 'Cancelled', 'Credit Card'), -- 406
(19, '2025-10-09', 'Delivered', 'UPI'),         -- 407
(41, '2025-10-12', 'Delivered', 'Debit Card'),  -- 408
(63, '2025-10-14', 'Shipped',   'UPI'),         -- 409
(85, '2025-10-17', 'Delivered', 'Cash'),        -- 410
(7,  '2025-10-19', 'Delivered', 'UPI'),         -- 411
(29, '2025-10-22', 'Cancelled', 'Credit Card'), -- 412
(51, '2025-10-24', 'Delivered', 'UPI'),         -- 413
(73, '2025-10-27', 'Delivered', 'Debit Card'),  -- 414
(95, '2025-10-29', 'Shipped',   'UPI'),         -- 415
(16, '2025-11-01', 'Delivered', 'Cash'),        -- 416
(38, '2025-11-03', 'Delivered', 'UPI'),         -- 417
(60, '2025-11-06', 'Cancelled', 'Credit Card'), -- 418
(82, '2025-11-08', 'Delivered', 'UPI'),         -- 419
(4,  '2025-11-11', 'Delivered', 'Debit Card'),  -- 420
(26, '2025-11-13', 'Shipped',   'UPI'),         -- 421
(48, '2025-11-16', 'Delivered', 'Cash'),        -- 422
(70, '2025-11-18', 'Delivered', 'UPI'),         -- 423
(92, '2025-11-21', 'Cancelled', 'Credit Card'), -- 424
(14, '2025-11-23', 'Delivered', 'UPI'),         -- 425
-- Batch 18: Nov–Dec 2025
(36, '2025-11-26', 'Delivered', 'Debit Card'),  -- 426
(58, '2025-11-28', 'Shipped',   'UPI'),         -- 427
(80, '2025-12-01', 'Delivered', 'Cash'),        -- 428
(2,  '2025-12-03', 'Delivered', 'UPI'),         -- 429
(24, '2025-12-06', 'Cancelled', 'Credit Card'), -- 430
(46, '2025-12-08', 'Delivered', 'UPI'),         -- 431
(68, '2025-12-11', 'Delivered', 'Debit Card'),  -- 432
(90, '2025-12-13', 'Shipped',   'UPI'),         -- 433
(11, '2025-12-16', 'Delivered', 'Cash'),        -- 434
(33, '2025-12-18', 'Delivered', 'UPI'),         -- 435
(55, '2025-12-20', 'Pending',   'Credit Card'), -- 436
(77, '2025-12-21', 'Pending',   'UPI'),         -- 437
(99, '2025-12-22', 'Pending',   'Debit Card'),  -- 438
(20, '2025-12-23', 'Pending',   'UPI'),         -- 439
(42, '2025-12-24', 'Pending',   'Cash'),        -- 440
(64, '2025-12-25', 'Pending',   'UPI'),         -- 441
(86, '2025-12-25', 'Shipped',   'Credit Card'), -- 442
(8,  '2025-12-26', 'Pending',   'UPI'),         -- 443
(30, '2025-12-26', 'Shipped',   'Debit Card'),  -- 444
(52, '2025-12-27', 'Pending',   'UPI'),         -- 445
(74, '2025-12-27', 'Pending',   'Cash'),        -- 446
(96, '2025-12-28', 'Shipped',   'UPI'),         -- 447
(17, '2025-12-28', 'Pending',   'Credit Card'), -- 448
(39, '2025-12-29', 'Pending',   'UPI'),         -- 449
(61, '2025-12-29', 'Pending',   'Debit Card'),  -- 450
(83, '2025-12-30', 'Shipped',   'UPI'),         -- 451
(5,  '2025-12-30', 'Pending',   'Cash'),        -- 452
(27, '2025-12-31', 'Pending',   'UPI'),         -- 453
(49, '2025-12-31', 'Shipped',   'Credit Card'), -- 454
(71, '2025-12-31', 'Pending',   'UPI'),         -- 455
-- Extra orders to reach 500 (distributed across 2023-2025)
(6,  '2023-03-08', 'Delivered', 'UPI'),         -- 456
(17, '2023-06-16', 'Delivered', 'Credit Card'), -- 457
(28, '2023-09-21', 'Delivered', 'Debit Card'),  -- 458
(39, '2023-12-11', 'Cancelled', 'UPI'),         -- 459
(50, '2024-02-19', 'Delivered', 'Cash'),        -- 460
(62, '2024-05-30', 'Delivered', 'UPI'),         -- 461
(72, '2024-08-22', 'Delivered', 'Credit Card'), -- 462
(84, '2024-11-08', 'Delivered', 'UPI'),         -- 463
(94, '2025-01-31', 'Shipped',   'Debit Card'),  -- 464
(100,'2025-04-15', 'Delivered', 'UPI'),         -- 465
(6,  '2023-05-11', 'Delivered', 'Cash'),        -- 466
(18, '2023-07-29', 'Cancelled', 'UPI'),         -- 467
(28, '2023-10-17', 'Delivered', 'Credit Card'), -- 468
(40, '2023-12-29', 'Delivered', 'UPI'),         -- 469
(52, '2024-03-14', 'Delivered', 'Debit Card'),  -- 470
(62, '2024-06-28', 'Delivered', 'UPI'),         -- 471
(74, '2024-09-19', 'Cancelled', 'Cash'),        -- 472
(84, '2024-12-05', 'Delivered', 'UPI'),         -- 473
(94, '2025-03-25', 'Delivered', 'Credit Card'), -- 474
(100,'2025-06-20', 'Shipped',   'UPI'),         -- 475
(9,  '2023-04-19', 'Delivered', 'Debit Card'),  -- 476
(21, '2023-08-14', 'Delivered', 'UPI'),         -- 477
(31, '2023-11-28', 'Delivered', 'Cash'),        -- 478
(43, '2024-01-23', 'Cancelled', 'UPI'),         -- 479
(53, '2024-04-30', 'Delivered', 'Credit Card'), -- 480
(65, '2024-07-18', 'Delivered', 'UPI'),         -- 481
(75, '2024-10-11', 'Delivered', 'Debit Card'),  -- 482
(87, '2024-12-23', 'Delivered', 'UPI'),         -- 483
(97, '2025-02-14', 'Shipped',   'Cash'),        -- 484
(9,  '2025-05-08', 'Delivered', 'UPI'),         -- 485
(21, '2025-07-30', 'Delivered', 'Credit Card'), -- 486
(31, '2025-09-10', 'Pending',   'UPI'),         -- 487
(43, '2025-10-28', 'Delivered', 'Debit Card'),  -- 488
(53, '2025-11-25', 'Delivered', 'UPI'),         -- 489
(65, '2025-12-10', 'Shipped',   'Cash'),        -- 490
(75, '2023-02-17', 'Delivered', 'UPI'),         -- 491
(87, '2023-05-26', 'Delivered', 'Credit Card'), -- 492
(97, '2023-08-30', 'Cancelled', 'UPI'),         -- 493
(75, '2024-02-12', 'Delivered', 'Debit Card'),  -- 494
(87, '2024-05-25', 'Delivered', 'UPI'),         -- 495
(97, '2024-08-30', 'Delivered', 'Cash'),        -- 496
(75, '2025-02-20', 'Delivered', 'UPI'),         -- 497
(87, '2025-05-30', 'Shipped',   'Credit Card'), -- 498
(97, '2025-08-15', 'Delivered', 'UPI'),         -- 499
(100,'2025-12-15', 'Pending',   'Debit Card');  -- 500

-- ============================================================
--  ORDER_ITEMS  (~1000 rows)
--  unit_price reflects product price at time of purchase.
-- ============================================================
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
-- Orders 1-50 (2 items each = 100 rows)
(1, 1, 1, 24999.00),(1, 9, 1, 9999.00),
(2, 39, 2, 349.00),(2, 42, 1, 329.00),
(3, 11, 2, 599.00),(3, 18, 1, 699.00),
(4, 21, 2, 449.00),(4, 24, 1, 399.00),
(5, 44, 1, 2499.00),(5, 47, 1, 599.00),
(6, 29, 1, 2199.00),(6, 31, 1, 899.00),
(7, 37, 2, 199.00),(7, 40, 1, 249.00),
(8, 13, 1, 2999.00),(8, 14, 1, 799.00),
(9, 6, 1, 23999.00),(9, 10, 2, 1299.00),
(10, 22, 3, 249.00),(10, 25, 1, 280.00),
(11, 33, 1, 6999.00),(11, 36, 1, 799.00),
(12, 45, 1, 799.00),(12, 46, 1, 999.00),
(13, 2, 1, 22900.00),(13, 7, 1, 1499.00),
(14, 38, 2, 299.00),(14, 43, 1, 299.00),
(15, 12, 1, 899.00),(15, 17, 1, 1099.00),
(16, 23, 2, 699.00),(16, 28, 3, 55.00),
(17, 48, 1, 199.00),(17, 49, 1, 1299.00),
(18, 30, 1, 3299.00),(18, 34, 1, 1799.00),
(19, 4, 1, 42999.00),(19, 5, 1, 8499.00),
(20, 41, 1, 249.00),(20, 37, 3, 199.00),
(21, 15, 1, 1299.00),(21, 19, 1, 1799.00),
(22, 26, 2, 249.00),(22, 27, 1, 399.00),
(23, 50, 1, 3999.00),(23, 44, 1, 2499.00),
(24, 32, 2, 699.00),(24, 35, 2, 599.00),
(25, 3, 1, 29990.00),(25, 8, 1, 32999.00),
(26, 16, 3, 499.00),(26, 20, 1, 1499.00),
(27, 39, 1, 349.00),(27, 41, 1, 249.00),
(28, 1, 1, 24999.00),(28, 10, 2, 1299.00),
(29, 47, 2, 599.00),(29, 48, 1, 199.00),
(30, 29, 1, 2199.00),(30, 35, 1, 599.00),
(31, 21, 3, 449.00),(31, 22, 2, 249.00),
(32, 13, 1, 2999.00),(32, 18, 2, 699.00),
(33, 38, 2, 299.00),(33, 40, 1, 249.00),
(34, 6, 1, 23999.00),(34, 9, 1, 9999.00),
(35, 46, 1, 999.00),(35, 50, 1, 3999.00),
(36, 12, 2, 899.00),(36, 15, 1, 1299.00),
(37, 33, 1, 6999.00),(37, 36, 2, 799.00),
(38, 24, 2, 399.00),(38, 27, 1, 399.00),
(39, 2, 1, 22900.00),(39, 7, 2, 1499.00),
(40, 45, 1, 799.00),(40, 49, 1, 1299.00),
(41, 11, 3, 599.00),(41, 14, 2, 799.00),
(42, 39, 1, 349.00),(42, 43, 1, 299.00),
(43, 30, 1, 3299.00),(43, 31, 1, 899.00),
(44, 25, 2, 280.00),(44, 26, 2, 249.00),
(45, 4, 1, 42999.00),(45, 5, 1, 8499.00),
(46, 17, 1, 1099.00),(46, 20, 1, 1499.00),
(47, 28, 3, 55.00),(47, 23, 1, 699.00),
(48, 44, 1, 2499.00),(48, 47, 1, 599.00),
(49, 32, 1, 699.00),(49, 34, 1, 1799.00),
(50, 8, 1, 32999.00),(50, 3, 1, 29990.00),
-- Orders 51-100 (mix: some 1 item, some 3 items)
(51, 1, 1, 24999.00),
(52, 39, 2, 349.00),(52, 42, 1, 329.00),(52, 37, 1, 199.00),
(53, 21, 2, 449.00),(53, 24, 1, 399.00),
(54, 50, 1, 3999.00),
(55, 11, 2, 599.00),(55, 18, 1, 699.00),(55, 16, 1, 499.00),
(56, 29, 1, 2199.00),(56, 31, 1, 899.00),
(57, 13, 1, 2999.00),
(58, 6, 1, 23999.00),(58, 10, 1, 1299.00),(58, 7, 1, 1499.00),
(59, 38, 2, 299.00),(59, 41, 1, 249.00),
(60, 45, 1, 799.00),
(61, 33, 1, 6999.00),(61, 36, 1, 799.00),(61, 35, 1, 599.00),
(62, 22, 3, 249.00),(62, 25, 1, 280.00),
(63, 2, 1, 22900.00),
(64, 12, 2, 899.00),(64, 15, 1, 1299.00),(64, 17, 1, 1099.00),
(65, 39, 1, 349.00),(65, 43, 1, 299.00),
(66, 44, 1, 2499.00),
(67, 4, 1, 42999.00),(67, 5, 1, 8499.00),(67, 9, 1, 9999.00),
(68, 46, 1, 999.00),(68, 48, 1, 199.00),
(69, 30, 1, 3299.00),
(70, 24, 2, 399.00),(70, 27, 2, 399.00),(70, 23, 1, 699.00),
(71, 11, 3, 599.00),(71, 14, 1, 799.00),
(72, 3, 1, 29990.00),
(73, 47, 2, 599.00),(73, 49, 1, 1299.00),(73, 50, 1, 3999.00),
(74, 40, 2, 249.00),(74, 42, 1, 329.00),
(75, 8, 1, 32999.00),
(76, 21, 2, 449.00),(76, 28, 3, 55.00),(76, 26, 1, 249.00),
(77, 13, 1, 2999.00),(77, 18, 1, 699.00),
(78, 1, 1, 24999.00),
(79, 38, 1, 299.00),(79, 39, 1, 349.00),(79, 41, 1, 249.00),
(80, 33, 1, 6999.00),(80, 34, 1, 1799.00),
(81, 45, 1, 799.00),
(82, 6, 1, 23999.00),(82, 7, 2, 1499.00),(82, 10, 1, 1299.00),
(83, 22, 2, 249.00),(83, 25, 2, 280.00),
(84, 29, 1, 2199.00),
(85, 12, 1, 899.00),(85, 15, 1, 1299.00),(85, 20, 1, 1499.00),
(86, 44, 1, 2499.00),(86, 46, 1, 999.00),
(87, 4, 1, 42999.00),
(88, 32, 2, 699.00),(88, 35, 2, 599.00),(88, 31, 1, 899.00),
(89, 2, 1, 22900.00),(89, 9, 1, 9999.00),
(90, 37, 3, 199.00),
(91, 16, 2, 499.00),(91, 17, 1, 1099.00),(91, 19, 1, 1799.00),
(92, 47, 1, 599.00),(92, 48, 1, 199.00),
(93, 24, 2, 399.00),
(94, 50, 1, 3999.00),(94, 43, 2, 299.00),(94, 42, 1, 329.00),
(95, 11, 2, 599.00),(95, 14, 1, 799.00),
(96, 8, 1, 32999.00),
(97, 27, 2, 399.00),(97, 23, 2, 699.00),(97, 28, 2, 55.00),
(98, 30, 1, 3299.00),(98, 36, 1, 799.00),
(99, 1, 1, 24999.00),
(100, 39, 1, 349.00),(100, 40, 1, 249.00),(100, 41, 1, 249.00),
-- Orders 101-150
(101, 6, 1, 23999.00),(101, 9, 1, 9999.00),
(102, 21, 3, 449.00),(102, 24, 2, 399.00),
(103, 13, 1, 2999.00),(103, 18, 1, 699.00),
(104, 44, 1, 2499.00),(104, 50, 1, 3999.00),
(105, 39, 2, 349.00),(105, 43, 1, 299.00),
(106, 29, 1, 2199.00),(106, 35, 1, 599.00),
(107, 11, 3, 599.00),(107, 16, 2, 499.00),
(108, 2, 1, 22900.00),(108, 10, 2, 1299.00),
(109, 38, 2, 299.00),(109, 42, 1, 329.00),
(110, 47, 1, 599.00),(110, 49, 1, 1299.00),
(111, 33, 1, 6999.00),(111, 36, 1, 799.00),
(112, 22, 2, 249.00),(112, 27, 2, 399.00),
(113, 4, 1, 42999.00),(113, 7, 1, 1499.00),
(114, 12, 2, 899.00),(114, 17, 1, 1099.00),
(115, 45, 1, 799.00),(115, 48, 1, 199.00),
(116, 30, 1, 3299.00),(116, 31, 1, 899.00),
(117, 25, 2, 280.00),(117, 26, 2, 249.00),
(118, 1, 1, 24999.00),(118, 5, 1, 8499.00),
(119, 40, 2, 249.00),(119, 41, 1, 249.00),
(120, 15, 1, 1299.00),(120, 19, 1, 1799.00),
(121, 6, 1, 23999.00),(121, 9, 2, 9999.00),
(122, 37, 3, 199.00),(122, 43, 2, 299.00),
(123, 20, 1, 1499.00),(123, 14, 2, 799.00),
(124, 8, 1, 32999.00),(124, 3, 1, 29990.00),
(125, 23, 2, 699.00),(125, 28, 3, 55.00),
(126, 46, 1, 999.00),(126, 50, 1, 3999.00),
(127, 2, 1, 22900.00),(127, 7, 2, 1499.00),
(128, 11, 2, 599.00),(128, 18, 1, 699.00),
(129, 33, 1, 6999.00),(129, 34, 1, 1799.00),
(130, 39, 1, 349.00),(130, 42, 1, 329.00),
(131, 21, 3, 449.00),(131, 24, 1, 399.00),
(132, 29, 1, 2199.00),(132, 32, 1, 699.00),
(133, 4, 1, 42999.00),(133, 9, 1, 9999.00),
(134, 44, 1, 2499.00),(134, 47, 1, 599.00),
(135, 13, 1, 2999.00),(135, 16, 3, 499.00),
(136, 22, 2, 249.00),(136, 25, 2, 280.00),
(137, 38, 2, 299.00),(137, 41, 1, 249.00),
(138, 1, 1, 24999.00),(138, 10, 2, 1299.00),
(139, 30, 1, 3299.00),(139, 36, 2, 799.00),
(140, 15, 1, 1299.00),(140, 20, 1, 1499.00),
(141, 6, 1, 23999.00),(141, 5, 1, 8499.00),
(142, 45, 1, 799.00),(142, 46, 1, 999.00),
(143, 39, 2, 349.00),(143, 40, 1, 249.00),
(144, 12, 1, 899.00),(144, 17, 1, 1099.00),
(145, 8, 1, 32999.00),(145, 3, 1, 29990.00),
(146, 26, 2, 249.00),(146, 28, 3, 55.00),
(147, 2, 1, 22900.00),(147, 7, 1, 1499.00),
(148, 50, 1, 3999.00),(148, 44, 1, 2499.00),
(149, 23, 2, 699.00),(149, 27, 1, 399.00),
(150, 11, 3, 599.00),(150, 14, 2, 799.00),
-- Orders 151-200
(151, 33, 1, 6999.00),(151, 35, 2, 599.00),
(152, 21, 2, 449.00),(152, 24, 2, 399.00),
(153, 4, 1, 42999.00),(153, 9, 1, 9999.00),
(154, 47, 1, 599.00),(154, 48, 1, 199.00),
(155, 13, 1, 2999.00),(155, 18, 2, 699.00),
(156, 38, 2, 299.00),(156, 43, 1, 299.00),
(157, 1, 1, 24999.00),(157, 10, 1, 1299.00),
(158, 29, 1, 2199.00),(158, 31, 1, 899.00),
(159, 39, 1, 349.00),(159, 42, 1, 329.00),
(160, 6, 1, 23999.00),(160, 7, 2, 1499.00),
(161, 22, 3, 249.00),(161, 25, 1, 280.00),
(162, 45, 1, 799.00),(162, 50, 1, 3999.00),
(163, 2, 1, 22900.00),(163, 5, 1, 8499.00),
(164, 30, 1, 3299.00),(164, 36, 1, 799.00),
(165, 11, 2, 599.00),(165, 16, 2, 499.00),
(166, 44, 1, 2499.00),(166, 46, 1, 999.00),
(167, 15, 1, 1299.00),(167, 19, 1, 1799.00),
(168, 8, 1, 32999.00),(168, 3, 1, 29990.00),
(169, 27, 2, 399.00),(169, 23, 1, 699.00),
(170, 40, 2, 249.00),(170, 41, 1, 249.00),
(171, 21, 2, 449.00),(171, 28, 3, 55.00),
(172, 12, 1, 899.00),(172, 17, 1, 1099.00),
(173, 4, 1, 42999.00),(173, 9, 2, 9999.00),
(174, 37, 3, 199.00),(174, 43, 1, 299.00),
(175, 33, 1, 6999.00),(175, 34, 1, 1799.00),
(176, 1, 1, 24999.00),(176, 6, 1, 23999.00),
(177, 22, 2, 249.00),(177, 26, 2, 249.00),
(178, 13, 1, 2999.00),(178, 14, 1, 799.00),
(179, 47, 2, 599.00),(179, 49, 1, 1299.00),
(180, 29, 1, 2199.00),(180, 35, 2, 599.00),
(181, 2, 1, 22900.00),(181, 10, 2, 1299.00),
(182, 11, 3, 599.00),(182, 18, 1, 699.00),
(183, 38, 1, 299.00),(183, 42, 1, 329.00),
(184, 44, 1, 2499.00),(184, 50, 1, 3999.00),
(185, 30, 1, 3299.00),(185, 31, 1, 899.00),
(186, 6, 1, 23999.00),(186, 7, 1, 1499.00),
(187, 21, 3, 449.00),(187, 24, 2, 399.00),
(188, 39, 2, 349.00),(188, 40, 1, 249.00),
(189, 8, 1, 32999.00),(189, 5, 1, 8499.00),
(190, 15, 2, 1299.00),(190, 20, 1, 1499.00),
(191, 45, 1, 799.00),(191, 46, 1, 999.00),
(192, 22, 2, 249.00),(192, 27, 2, 399.00),
(193, 4, 1, 42999.00),(193, 9, 1, 9999.00),
(194, 33, 1, 6999.00),(194, 36, 2, 799.00),
(195, 12, 1, 899.00),(195, 16, 3, 499.00),
(196, 1, 1, 24999.00),(196, 3, 1, 29990.00),
(197, 25, 3, 280.00),(197, 23, 1, 699.00),
(198, 47, 1, 599.00),(198, 48, 2, 199.00),
(199, 13, 1, 2999.00),(199, 18, 1, 699.00),
(200, 37, 2, 199.00),(200, 41, 2, 249.00),
-- Orders 201-250
(201, 2, 1, 22900.00),(201, 10, 1, 1299.00),
(202, 29, 1, 2199.00),(202, 32, 1, 699.00),
(203, 6, 1, 23999.00),(203, 9, 1, 9999.00),
(204, 44, 1, 2499.00),(204, 50, 1, 3999.00),
(205, 11, 2, 599.00),(205, 14, 1, 799.00),
(206, 39, 2, 349.00),(206, 43, 1, 299.00),
(207, 21, 3, 449.00),(207, 24, 1, 399.00),
(208, 33, 1, 6999.00),(208, 34, 1, 1799.00),
(209, 4, 1, 42999.00),(209, 7, 1, 1499.00),
(210, 30, 1, 3299.00),(210, 35, 1, 599.00),
(211, 15, 1, 1299.00),(211, 19, 1, 1799.00),
(212, 38, 1, 299.00),(212, 42, 1, 329.00),
(213, 1, 1, 24999.00),(213, 5, 1, 8499.00),
(214, 47, 2, 599.00),(214, 48, 1, 199.00),
(215, 22, 2, 249.00),(215, 26, 2, 249.00),
(216, 13, 1, 2999.00),(216, 17, 1, 1099.00),
(217, 8, 1, 32999.00),(217, 3, 1, 29990.00),
(218, 45, 1, 799.00),(218, 46, 1, 999.00),
(219, 29, 1, 2199.00),(219, 31, 1, 899.00),
(220, 12, 2, 899.00),(220, 16, 2, 499.00),
(221, 6, 1, 23999.00),(221, 9, 1, 9999.00),
(222, 25, 2, 280.00),(222, 27, 2, 399.00),
(223, 2, 1, 22900.00),(223, 10, 1, 1299.00),
(224, 44, 1, 2499.00),(224, 49, 1, 1299.00),
(225, 39, 2, 349.00),(225, 40, 1, 249.00),
(226, 21, 3, 449.00),(226, 23, 1, 699.00),
(227, 33, 1, 6999.00),(227, 36, 1, 799.00),
(228, 11, 2, 599.00),(228, 14, 1, 799.00),
(229, 4, 1, 42999.00),(229, 5, 1, 8499.00),
(230, 38, 2, 299.00),(230, 41, 1, 249.00),
(231, 30, 1, 3299.00),(231, 32, 1, 699.00),
(232, 6, 1, 23999.00),(232, 7, 2, 1499.00),
(233, 1, 1, 24999.00),(233, 9, 2, 9999.00),
(234, 15, 1, 1299.00),(234, 20, 1, 1499.00),
(235, 22, 2, 249.00),(235, 26, 2, 249.00),
(236, 50, 1, 3999.00),(236, 44, 1, 2499.00),
(237, 8, 1, 32999.00),(237, 3, 1, 29990.00),
(238, 13, 1, 2999.00),(238, 18, 2, 699.00),
(239, 47, 1, 599.00),(239, 46, 1, 999.00),
(240, 29, 1, 2199.00),(240, 35, 2, 599.00),
(241, 2, 1, 22900.00),(241, 10, 2, 1299.00),
(242, 12, 1, 899.00),(242, 17, 1, 1099.00),
(243, 21, 2, 449.00),(243, 28, 3, 55.00),
(244, 4, 1, 42999.00),(244, 9, 1, 9999.00),
(245, 39, 1, 349.00),(245, 43, 1, 299.00),
(246, 33, 1, 6999.00),(246, 34, 1, 1799.00),
(247, 6, 1, 23999.00),(247, 5, 1, 8499.00),
(248, 45, 1, 799.00),(248, 48, 1, 199.00),
(249, 11, 3, 599.00),(249, 16, 2, 499.00),
(250, 30, 1, 3299.00),(250, 31, 1, 899.00),
-- Orders 251-300
(251, 1, 1, 24999.00),(251, 7, 1, 1499.00),
(252, 22, 3, 249.00),(252, 25, 2, 280.00),
(253, 13, 1, 2999.00),(253, 14, 1, 799.00),
(254, 47, 2, 599.00),(254, 50, 1, 3999.00),
(255, 2, 1, 22900.00),(255, 10, 1, 1299.00),
(256, 38, 2, 299.00),(256, 42, 1, 329.00),
(257, 21, 2, 449.00),(257, 24, 2, 399.00),
(258, 29, 1, 2199.00),(258, 35, 1, 599.00),
(259, 4, 1, 42999.00),(259, 9, 1, 9999.00),
(260, 39, 2, 349.00),(260, 41, 1, 249.00),
(261, 6, 1, 23999.00),(261, 8, 1, 32999.00),
(262, 33, 1, 6999.00),(262, 36, 1, 799.00),
(263, 15, 1, 1299.00),(263, 19, 1, 1799.00),
(264, 44, 1, 2499.00),(264, 46, 1, 999.00),
(265, 11, 2, 599.00),(265, 18, 1, 699.00),
(266, 30, 1, 3299.00),(266, 32, 1, 699.00),
(267, 1, 1, 24999.00),(267, 5, 1, 8499.00),
(268, 22, 2, 249.00),(268, 27, 2, 399.00),
(269, 13, 1, 2999.00),(269, 16, 2, 499.00),
(270, 45, 1, 799.00),(270, 48, 1, 199.00),
(271, 2, 1, 22900.00),(271, 7, 1, 1499.00),
(272, 38, 1, 299.00),(272, 40, 2, 249.00),
(273, 6, 1, 23999.00),(273, 9, 2, 9999.00),
(274, 29, 1, 2199.00),(274, 34, 1, 1799.00),
(275, 21, 3, 449.00),(275, 23, 1, 699.00),
(276, 4, 1, 42999.00),(276, 10, 2, 1299.00),
(277, 12, 1, 899.00),(277, 17, 1, 1099.00),
(278, 33, 1, 6999.00),(278, 35, 2, 599.00),
(279, 50, 1, 3999.00),(279, 44, 1, 2499.00),
(280, 39, 2, 349.00),(280, 43, 1, 299.00),
(281, 11, 3, 599.00),(281, 14, 2, 799.00),
(282, 1, 1, 24999.00),(282, 6, 1, 23999.00),
(283, 22, 2, 249.00),(283, 26, 3, 249.00),
(284, 4, 1, 42999.00),(284, 5, 1, 8499.00),
(285, 29, 1, 2199.00),(285, 31, 1, 899.00),
(286, 8, 1, 32999.00),(286, 3, 1, 29990.00),
(287, 21, 2, 449.00),(287, 24, 1, 399.00),
(288, 15, 1, 1299.00),(288, 20, 1, 1499.00),
(289, 47, 1, 599.00),(289, 49, 1, 1299.00),
(290, 13, 1, 2999.00),(290, 18, 1, 699.00),
(291, 2, 1, 22900.00),(291, 9, 1, 9999.00),
(292, 38, 2, 299.00),(292, 42, 1, 329.00),
(293, 30, 1, 3299.00),(293, 36, 1, 799.00),
(294, 6, 1, 23999.00),(294, 7, 2, 1499.00),
(295, 44, 1, 2499.00),(295, 46, 1, 999.00),
(296, 11, 2, 599.00),(296, 16, 2, 499.00),
(297, 1, 1, 24999.00),(297, 10, 1, 1299.00),
(298, 22, 3, 249.00),(298, 25, 1, 280.00),
(299, 33, 1, 6999.00),(299, 34, 1, 1799.00),
(300, 29, 1, 2199.00),(300, 35, 1, 599.00),
-- Orders 301-350
(301, 4, 1, 42999.00),(301, 9, 2, 9999.00),
(302, 13, 1, 2999.00),(302, 17, 1, 1099.00),
(303, 2, 1, 22900.00),(303, 7, 1, 1499.00),
(304, 47, 2, 599.00),(304, 50, 1, 3999.00),
(305, 6, 1, 23999.00),(305, 5, 1, 8499.00),
(306, 21, 3, 449.00),(306, 24, 2, 399.00),
(307, 12, 1, 899.00),(307, 15, 1, 1299.00),
(308, 38, 2, 299.00),(308, 41, 1, 249.00),
(309, 33, 1, 6999.00),(309, 36, 2, 799.00),
(310, 1, 1, 24999.00),(310, 10, 1, 1299.00),
(311, 8, 1, 32999.00),(311, 3, 1, 29990.00),
(312, 22, 2, 249.00),(312, 27, 2, 399.00),
(313, 44, 1, 2499.00),(313, 46, 1, 999.00),
(314, 29, 1, 2199.00),(314, 32, 1, 699.00),
(315, 13, 1, 2999.00),(315, 18, 1, 699.00),
(316, 4, 1, 42999.00),(316, 9, 1, 9999.00),
(317, 39, 2, 349.00),(317, 43, 1, 299.00),
(318, 6, 1, 23999.00),(318, 7, 1, 1499.00),
(319, 11, 3, 599.00),(319, 14, 2, 799.00),
(320, 2, 1, 22900.00),(320, 10, 1, 1299.00),
(321, 30, 1, 3299.00),(321, 35, 2, 599.00),
(322, 50, 1, 3999.00),(322, 44, 1, 2499.00),
(323, 21, 2, 449.00),(323, 28, 3, 55.00),
(324, 1, 1, 24999.00),(324, 5, 1, 8499.00),
(325, 38, 1, 299.00),(325, 40, 2, 249.00),
(326, 33, 1, 6999.00),(326, 36, 1, 799.00),
(327, 22, 3, 249.00),(327, 26, 2, 249.00),
(328, 4, 1, 42999.00),(328, 7, 1, 1499.00),
(329, 13, 1, 2999.00),(329, 16, 2, 499.00),
(330, 29, 1, 2199.00),(330, 31, 1, 899.00),
(331, 6, 1, 23999.00),(331, 9, 1, 9999.00),
(332, 2, 1, 22900.00),(332, 10, 2, 1299.00),
(333, 45, 1, 799.00),(333, 48, 1, 199.00),
(334, 47, 2, 599.00),(334, 49, 1, 1299.00),
(335, 11, 2, 599.00),(335, 17, 1, 1099.00),
(336, 8, 1, 32999.00),(336, 3, 1, 29990.00),
(337, 21, 3, 449.00),(337, 23, 1, 699.00),
(338, 39, 2, 349.00),(338, 42, 1, 329.00),
(339, 1, 1, 24999.00),(339, 6, 1, 23999.00),
(340, 22, 2, 249.00),(340, 25, 2, 280.00),
(341, 33, 1, 6999.00),(341, 34, 1, 1799.00),
(342, 4, 1, 42999.00),(342, 9, 2, 9999.00),
(343, 13, 1, 2999.00),(343, 18, 1, 699.00),
(344, 30, 1, 3299.00),(344, 35, 1, 599.00),
(345, 44, 1, 2499.00),(345, 46, 1, 999.00),
(346, 2, 1, 22900.00),(346, 7, 1, 1499.00),
(347, 15, 1, 1299.00),(347, 20, 1, 1499.00),
(348, 38, 2, 299.00),(348, 41, 1, 249.00),
(349, 6, 1, 23999.00),(349, 5, 1, 8499.00),
(350, 11, 3, 599.00),(350, 14, 1, 799.00),
-- Orders 351-400
(351, 29, 1, 2199.00),(351, 32, 1, 699.00),
(352, 4, 1, 42999.00),(352, 9, 1, 9999.00),
(353, 22, 2, 249.00),(353, 27, 2, 399.00),
(354, 1, 1, 24999.00),(354, 10, 2, 1299.00),
(355, 8, 1, 32999.00),(355, 3, 1, 29990.00),
(356, 21, 3, 449.00),(356, 24, 2, 399.00),
(357, 33, 1, 6999.00),(357, 36, 1, 799.00),
(358, 13, 1, 2999.00),(358, 16, 2, 499.00),
(359, 6, 1, 23999.00),(359, 7, 2, 1499.00),
(360, 45, 1, 799.00),(360, 46, 1, 999.00),
(361, 2, 1, 22900.00),(361, 5, 1, 8499.00),
(362, 39, 2, 349.00),(362, 43, 1, 299.00),
(363, 11, 2, 599.00),(363, 18, 1, 699.00),
(364, 50, 1, 3999.00),(364, 44, 1, 2499.00),
(365, 30, 1, 3299.00),(365, 35, 2, 599.00),
(366, 4, 1, 42999.00),(366, 9, 1, 9999.00),
(367, 22, 3, 249.00),(367, 26, 2, 249.00),
(368, 13, 1, 2999.00),(368, 17, 1, 1099.00),
(369, 1, 1, 24999.00),(369, 6, 1, 23999.00),
(370, 47, 2, 599.00),(370, 48, 1, 199.00),
(371, 29, 1, 2199.00),(371, 31, 1, 899.00),
(372, 8, 1, 32999.00),(372, 3, 1, 29990.00),
(373, 21, 2, 449.00),(373, 24, 1, 399.00),
(374, 33, 1, 6999.00),(374, 34, 1, 1799.00),
(375, 2, 1, 22900.00),(375, 10, 1, 1299.00),
(376, 4, 1, 42999.00),(376, 7, 1, 1499.00),
(377, 11, 3, 599.00),(377, 14, 2, 799.00),
(378, 38, 2, 299.00),(378, 42, 1, 329.00),
(379, 6, 1, 23999.00),(379, 9, 2, 9999.00),
(380, 22, 2, 249.00),(380, 25, 2, 280.00),
(381, 13, 1, 2999.00),(381, 18, 1, 699.00),
(382, 44, 1, 2499.00),(382, 46, 1, 999.00),
(383, 30, 1, 3299.00),(383, 35, 1, 599.00),
(384, 1, 1, 24999.00),(384, 5, 1, 8499.00),
(385, 15, 1, 1299.00),(385, 19, 1, 1799.00),
(386, 39, 2, 349.00),(386, 40, 1, 249.00),
(387, 33, 1, 6999.00),(387, 36, 2, 799.00),
(388, 4, 1, 42999.00),(388, 9, 1, 9999.00),
(389, 2, 1, 22900.00),(389, 7, 1, 1499.00),
(390, 21, 3, 449.00),(390, 23, 1, 699.00),
(391, 8, 1, 32999.00),(391, 3, 1, 29990.00),
(392, 11, 2, 599.00),(392, 16, 2, 499.00),
(393, 6, 1, 23999.00),(393, 10, 1, 1299.00),
(394, 22, 2, 249.00),(394, 27, 2, 399.00),
(395, 29, 1, 2199.00),(395, 32, 1, 699.00),
(396, 13, 1, 2999.00),(396, 17, 1, 1099.00),
(397, 50, 1, 3999.00),(397, 44, 1, 2499.00),
(398, 1, 1, 24999.00),(398, 5, 1, 8499.00),
(399, 45, 1, 799.00),(399, 46, 1, 999.00),
(400, 4, 1, 42999.00),(400, 9, 2, 9999.00),
-- Orders 401-500
(401, 38, 2, 299.00),(401, 41, 1, 249.00),
(402, 21, 2, 449.00),(402, 24, 2, 399.00),
(403, 6, 1, 23999.00),(403, 7, 1, 1499.00),
(404, 33, 1, 6999.00),(404, 34, 1, 1799.00),
(405, 2, 1, 22900.00),(405, 10, 2, 1299.00),
(406, 13, 1, 2999.00),(406, 16, 2, 499.00),
(407, 11, 3, 599.00),(407, 18, 1, 699.00),
(408, 44, 1, 2499.00),(408, 46, 1, 999.00),
(409, 30, 1, 3299.00),(409, 35, 2, 599.00),
(410, 1, 1, 24999.00),(410, 9, 1, 9999.00),
(411, 8, 1, 32999.00),(411, 3, 1, 29990.00),
(412, 22, 3, 249.00),(412, 25, 2, 280.00),
(413, 39, 2, 349.00),(413, 43, 1, 299.00),
(414, 4, 1, 42999.00),(414, 5, 1, 8499.00),
(415, 29, 1, 2199.00),(415, 31, 1, 899.00),
(416, 47, 2, 599.00),(416, 48, 1, 199.00),
(417, 6, 1, 23999.00),(417, 10, 1, 1299.00),
(418, 13, 1, 2999.00),(418, 17, 1, 1099.00),
(419, 2, 1, 22900.00),(419, 7, 2, 1499.00),
(420, 33, 1, 6999.00),(420, 36, 1, 799.00),
(421, 21, 2, 449.00),(421, 28, 3, 55.00),
(422, 11, 3, 599.00),(422, 14, 2, 799.00),
(423, 1, 1, 24999.00),(423, 6, 1, 23999.00),
(424, 44, 1, 2499.00),(424, 50, 1, 3999.00),
(425, 38, 1, 299.00),(425, 42, 1, 329.00),
(426, 4, 1, 42999.00),(426, 9, 1, 9999.00),
(427, 22, 2, 249.00),(427, 26, 2, 249.00),
(428, 29, 1, 2199.00),(428, 35, 1, 599.00),
(429, 13, 1, 2999.00),(429, 18, 1, 699.00),
(430, 8, 1, 32999.00),(430, 3, 1, 29990.00),
(431, 2, 1, 22900.00),(431, 10, 1, 1299.00),
(432, 6, 1, 23999.00),(432, 7, 1, 1499.00),
(433, 33, 1, 6999.00),(433, 34, 1, 1799.00),
(434, 11, 2, 599.00),(434, 16, 3, 499.00),
(435, 21, 3, 449.00),(435, 24, 2, 399.00),
(436, 45, 1, 799.00),(436, 46, 1, 999.00),
(437, 1, 1, 24999.00),(437, 5, 1, 8499.00),
(438, 39, 2, 349.00),(438, 40, 1, 249.00),
(439, 30, 1, 3299.00),(439, 32, 1, 699.00),
(440, 4, 1, 42999.00),(440, 9, 2, 9999.00),
(441, 13, 1, 2999.00),(441, 17, 1, 1099.00),
(442, 22, 2, 249.00),(442, 27, 2, 399.00),
(443, 2, 1, 22900.00),(443, 7, 1, 1499.00),
(444, 47, 2, 599.00),(444, 49, 1, 1299.00),
(445, 6, 1, 23999.00),(445, 10, 2, 1299.00),
(446, 33, 1, 6999.00),(446, 36, 2, 799.00),
(447, 11, 3, 599.00),(447, 14, 1, 799.00),
(448, 4, 1, 42999.00),(448, 5, 1, 8499.00),
(449, 29, 1, 2199.00),(449, 35, 1, 599.00),
(450, 1, 1, 24999.00),(450, 9, 1, 9999.00),
(451, 8, 1, 32999.00),(451, 3, 1, 29990.00),
(452, 21, 2, 449.00),(452, 24, 1, 399.00),
(453, 38, 2, 299.00),(453, 43, 1, 299.00),
(454, 13, 1, 2999.00),(454, 18, 1, 699.00),
(455, 44, 1, 2499.00),(455, 46, 1, 999.00),
(456, 22, 3, 249.00),(456, 26, 2, 249.00),
(457, 2, 1, 22900.00),(457, 10, 1, 1299.00),
(458, 30, 1, 3299.00),(458, 35, 2, 599.00),
(459, 6, 1, 23999.00),(459, 7, 1, 1499.00),
(460, 39, 2, 349.00),(460, 42, 1, 329.00),
(461, 4, 1, 42999.00),(461, 9, 1, 9999.00),
(462, 11, 2, 599.00),(462, 16, 2, 499.00),
(463, 33, 1, 6999.00),(463, 34, 1, 1799.00),
(464, 1, 1, 24999.00),(464, 5, 1, 8499.00),
(465, 22, 2, 249.00),(465, 27, 2, 399.00),
(466, 13, 1, 2999.00),(466, 18, 1, 699.00),
(467, 50, 1, 3999.00),(467, 44, 1, 2499.00),
(468, 29, 1, 2199.00),(468, 31, 1, 899.00),
(469, 8, 1, 32999.00),(469, 3, 1, 29990.00),
(470, 2, 1, 22900.00),(470, 10, 1, 1299.00),
(471, 6, 1, 23999.00),(471, 9, 2, 9999.00),
(472, 21, 3, 449.00),(472, 24, 1, 399.00),
(473, 38, 1, 299.00),(473, 40, 2, 249.00),
(474, 4, 1, 42999.00),(474, 7, 1, 1499.00),
(475, 33, 1, 6999.00),(475, 36, 1, 799.00),
(476, 11, 2, 599.00),(476, 14, 1, 799.00),
(477, 1, 1, 24999.00),(477, 5, 1, 8499.00),
(478, 22, 3, 249.00),(478, 25, 2, 280.00),
(479, 13, 1, 2999.00),(479, 17, 1, 1099.00),
(480, 29, 1, 2199.00),(480, 32, 1, 699.00),
(481, 6, 1, 23999.00),(481, 10, 2, 1299.00),
(482, 2, 1, 22900.00),(482, 7, 2, 1499.00),
(483, 44, 1, 2499.00),(483, 46, 1, 999.00),
(484, 8, 1, 32999.00),(484, 3, 1, 29990.00),
(485, 21, 2, 449.00),(485, 24, 2, 399.00),
(486, 4, 1, 42999.00),(486, 9, 1, 9999.00),
(487, 11, 3, 599.00),(487, 16, 2, 499.00),
(488, 33, 1, 6999.00),(488, 34, 1, 1799.00),
(489, 22, 2, 249.00),(489, 27, 2, 399.00),
(490, 6, 1, 23999.00),(490, 5, 1, 8499.00),
(491, 13, 1, 2999.00),(491, 18, 1, 699.00),
(492, 1, 1, 24999.00),(492, 9, 2, 9999.00),
(493, 30, 1, 3299.00),(493, 35, 2, 599.00),
(494, 2, 1, 22900.00),(494, 10, 1, 1299.00),
(495, 38, 2, 299.00),(495, 42, 1, 329.00),
(496, 4, 1, 42999.00),(496, 7, 1, 1499.00),
(497, 21, 3, 449.00),(497, 23, 1, 699.00),
(498, 8, 1, 32999.00),(498, 3, 1, 29990.00),
(499, 11, 2, 599.00),(499, 14, 1, 799.00),
(500, 50, 1, 3999.00),(500, 44, 1, 2499.00);

-- ============================================================
--  VERIFY ROW COUNTS
-- ============================================================
SELECT 'customers'   AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL
SELECT 'products',   COUNT(*) FROM products
UNION ALL
SELECT 'orders',     COUNT(*) FROM orders
UNION ALL
SELECT 'order_items',COUNT(*) FROM order_items;
