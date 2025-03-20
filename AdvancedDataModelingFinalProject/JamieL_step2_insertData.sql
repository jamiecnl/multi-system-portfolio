Use m4_gsstore;

INSERT INTO customer VALUES 
(1, 'Vanessa McCarthy', 757536378, 'vm@yahoo.com'), 
(2, 'Marcos Romero', 757536379, 'mr@mangatagallo.com'), 
(3, 'Hiroki Yamane', 757536376, 'hy@gmail.com'), 
(4, 'Anna Iversen', 757536375, 'ai@hotmail.com'), 
(5, 'Diana Pinto', 757536374, 'dp@mangatagallo.com');

INSERT INTO product
VALUES 
(1, 'Engagement ring', 'Accessories','Jewelry', 2000, 2500, 25), 
(2, 'Silver brooch', 'Accessories', 'Jewelry', 300, 400, 100), 
(3, 'Earrings', 'Accessories', 'Jewelry', 1000, 1250, 100), 
(4, 'Luxury watch', 'Accessories', 'Watch', 500, 800, 50), 
(5, 'Golden bracelet', 'Accessories', 'Jewelry', 800, 1200, 100);

INSERT INTO orders 
VALUES 
(1, '2022-10-15', 1, 1, 1, 0.1, 2500, 'High', 1), 
(2, '2022-10-16', 2, 2, 2, 0.2, 800, 'Medium', 2), 
(3, '2022-10-17', 3, 5, 1, 0.3, 800, 'Low', 3), 
(4, '2022-10-17', 4, 3, 3, 0.4, 1050, 'Critical', 4), 
(5, '2022-10-18', 5, 4, 1, 0.5, 1250, 'Low', 5);

INSERT INTO address
VALUES 
(1, '1 Putra Permai', 'Subang', 'Selangor', '47650', 'Malaysia'),
(2, '119 Silver Street', 'Bouldin Creek', 'Texas', '78737', 'USA'), 
(3, '785 Manuka Drive', 'Ferntree Gully', 'Victoria', '3152', 'Australia'), 
(4, '908 Diamond Crescent', 'South Lamar', 'Texas','76643 ', 'USA'), 
(5, '223 Golden Hills', 'North Austin', 'Texas', '78759', 'USA'), 
(6, '812 Diamond Crescent', 'North Burnet', 'Texas', '78611', 'USA');

INSERT INTO shipping 
VALUES 
(1, '2022-10-17', 'Done', 1, 'None', 1), 
(2, '2022-10-20', 'Done', 2, 'None', 2), 
(3, '2022-10-22', 'Done', 3, 'None', 3), 
(4, '2022-10-25', 'Done', 4, 'None', 4), 
(5, '2022-10-27', 'Done', 5, 'None', 5);

commit;

select count(*) from customer;
select count(*) from product;
select count(*) from orders;
select count(*) from address;
select count(*) from shipping;
