Use m4_gsstore;

drop view orders_view;

create view orders_view as 
select o.OrderID, c.CustomerID, c.FullName, p.ProductName, o.Quantity, o.TotalCost, 
s.ShipStatus, s.ShipDate, a.Street, a.City, a.State, a.Country
from customer c inner join orders o using (CustomerID)
inner join product p using (ProductID)
inner join shipping s using (ShipID)
inner join address a using (AddressID);

select * from orders_view;
