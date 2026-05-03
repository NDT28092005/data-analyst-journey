select * from orders;

select * from payments;
UPDATE customers c
SET signup_date = o.order_date
FROM orders o
WHERE c.customer_id = o.customer_id;

delete FROM customers c
WHERE (c.customer_name = '' OR c.customer_name IS NULL)
  AND NOT EXISTS (
    SELECT 1 
    FROM orders o 
    WHERE o.customer_id = c.customer_id
  );
delete from products p 
where (category = '' or category is null) or price <= 0;

delete from payments p
where NOT EXISTS (
    SELECT 1 
    FROM orders o 
    WHERE o.order_id = p.order_id
  );

select city, sum(o.total_amount) as daonh_thu_theo_city from customers c
join orders o on c.customer_id = o.customer_id 
group by city;

select category, sum(o.total_amount) as daonh_thu_theo_city from products p
join orders o on p.product_id = o.product_id 
group by category;

select customer_name, sum(o.total_amount) as tong_tien from customers c
join orders o on o.customer_id = c.customer_id
group by customer_name
order by tong_tien DESC
limit 5;