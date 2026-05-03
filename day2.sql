SELECT SUM(total_amount) FROM orders;
select order_date,SUM(total_amount) as tong_doanh_thu_ngay from orders
group by order_date
order by order_date ASC;

select customer_name, count(o.total_amount) as so_don_hang from customers c
join orders o on c.customer_id = o.customer_id
group by customer_name;

select product_name, count(o.order_id) as so_luong_ban_ra from products p 
join orders o on p.product_id = o.product_id 
group by product_name
order by so_luong_ban_ra desc
limit 3;
