select * from customers;

SET SQL_SAFE_UPDATES = 0;
UPDATE customers 
SET city = 'Unknown City'
WHERE city IS NULL or city = '' or city ='';
SET SQL_SAFE_UPDATES = 1;
SELECT * FROM customers; 

SET SQL_SAFE_UPDATES = 0;
update customers 
set email=
 trim(email);
 SET SQL_SAFE_UPDATES = 1;
SELECT * FROM customers; 


        alter table customers 
        modify column signup_date DATE;
        
        
        SELECT * FROM orders;
        
        select * from order_items;
        
        select 
        case 
        when quantity < 0 
        then 'retured'
        else 'sale'
        end as  transaction_type,
        count(*) as total_count, 
        sum(quantity) as total_quantity
         from order_items
         group by transaction_type;
         
         
         select 
         sum(quantity) as total_quantity_sold 
         from order_items
         where quantity > 0 ;
         
        
        
        select *  from products;
        
         select *  from staff;
         
         SET SQL_SAFE_UPDATES = 0;
UPDATE staff 
SET staff_name = 'Docas'
WHERE staff_name IS NULL or staff_name = '' or staff_name ='';
SET SQL_SAFE_UPDATES = 1;
SELECT * FROM staff; 


           select  
             sum( quantity * price) as total_revenue
             from order_items
             join products 
             on products.product_id = order_items.product_id
             where quantity > 0;
             
             
             select distinct customer_name,
                               city,
				sum( quantity * price) as total_revenue
                from customers
                join orders 
                on customers.customer_id = orders.customer_id
                join order_items
                  on orders.order_id = order_items.order_id
                  join products 
                  on order_items.product_id = products.product_id
                  where quantity > 0 
                  group by city,customer_name
                  order by total_revenue desc;
                  
                  
                  
                  select staff_name,
                  sum( quantity * price) as total_revenue
                  from staff
                  join orders
                  on staff.staff_id = orders.staff_id
                  join order_items
                  on orders.order_id = order_items.order_id
                  join products 
                  on order_items.product_id = products.product_id
                  where quantity > 0 
                   and staff_name = 'Docas'
                   group by staff_name;
                         
                  
         
          select staff_name,
                  sum( quantity * price) as total_revenue
                  from staff
                  join orders
                  on staff.staff_id = orders.staff_id
                  join order_items
                  on orders.order_id = order_items.order_id
                  join products 
                  on order_items.product_id = products.product_id
                  where quantity > 0 
                   group by staff_name
                   order by total_revenue desc;
                   
                   
            
            select category,
             count(quantity) as quantity_count 
             from products
            join order_items
            on products.product_id = order_items.product_id
            where quantity < 0 
            group by category
            order by quantity_count desc;
            
            
            
            with top as ( 
            select category,
            sum( quantity * price) as total_revenue
             from products
            join order_items
            on products.product_id = order_items.product_id
            where quantity > 0 
            group by category )
            select * from top 
            order by total_revenue desc;
              
            
            
            select distinct customer_name,
                    count(orders.order_id) as order_count 
                    from orders 
                    join customers
                    on orders.customer_id = customers.customer_id
                    group by customer_name
                    having order_count > 3
                    order by order_count desc;
                    
                    
                    select products.product_name,
                     sum( quantity * price) as total_revenue
                     from products
                     left join order_items
                     on products.product_id = order_items.product_id
                     where quantity > 0
                     group by product_name
                     order by total_revenue desc;
                     
                     
                     select product_name,
                       sum( quantity * price) as total_revenue
                     from products
                     join order_items
                     on products.product_id = order_items.product_id
                     where quantity > 0
                     group by product_name
                     order by total_revenue asc;
                     
                     
                     select 
                     month(orders.order_date) as month_,
                      sum( quantity * price) as total_revenue
                      from orders
                      join order_items
                      on orders.order_id = order_items.order_id
                      join products
                      on order_items.product_id = products.product_id
                      where month(orders.order_date) = '3'
                       and quantity > 0
                       group by month_;
                       
                      
                           
                           
                           with sale as ( 
                           select category,
                           month(orders.order_date) as month_,
                           sum(quantity * price) as totalsales 
                           from orders
                     join order_items 
                     on orders.order_id = order_items.order_id 
                     join products 
                     on order_items.product_id = products.product_id
                     where month(orders.order_date) = 01 
                       and quantity > 0 
                       group by category,month_
                       ) 
                       select * from sale 
                       order by totalsales desc;
                       
                       
                       with vlaue as ( 
                       select order_id,
                       sum(price) as totalprice
                       from orders 
                       join order_item
                       on orders.order_id = order_item.order_id 
                       join products 
                       on order_item.product_id = products.product_id
                       group by orders  
                       )
                       select 
                        avg(totalprice / orders) as order_value;
                        
                        SELECT product_name,
                        sum(quantity) as quantity_sold 
                        from products
                        join order_items
                        on products.product_id = order_items.product_id
                        where quantity > 0 
                        group by product_name 
                        order by quantity_sold desc;
                        
                        
                        
                        SELECT product_name,
                        sum(quantity) as quantity_sold 
                        from products
                        join order_items
                        on products.product_id = order_items.product_id
                        where quantity > 0
                        group by product_name 
                        order by quantity_sold asc limit 5;
                        
                        
                        
                        with pct_revenue as ( 
                        select category,
                          sum(quantity * price) as category_revenue
                          from products 
                          join order_items
                          on products.product_id = order_items.product_id
                        where quantity > 0
                        group by category
                        ),
                        total_revenue as ( select 
                        sum(quantity * price) as total_revenue 
                          from products 
                          join order_items
                          on products.product_id = order_items.product_id
                        where quantity > 0 )
                        select category,
                        category_revenue *100 / total_revenue * 100 as
                        pct_category
                        from pct_revenue 
                        cross join total_revenue 
                        order by pct_category desc;
                        
                        
                        select category,
                         sum(quantity) as total_unit 
                         from products
                        join order_items
                        on products.product_id = order_items.product_id
                        where quantity > 0 
                        group by category
                        order by total_unit desc limit 1;
                        
                        
                        select 
                        category,
                        sum(quantity * price ) as total_revenue 
                        from products 
                          join order_items
                          on products.product_id = order_items.product_id
                        where quantity > 0
                        group by category 
                        order by total_revenue desc limit 1;
                        
                        
                        select distinct 
                         customer_id, 
                         count( order_id ) as orders_count
                         from orders
						     group by customer_id
                             having count( order_id ) > 3
                             order by orders_count desc;
                             
                             select 
                             count(distinct customer_id) as total_customers 
                             from orders;
                             
                             
                             
                             select customer_id,
                                sum(quantity * price) as total_made 
                                from orders 
                                join order_items
                                on orders.order_id = order_items.order_id
                                join products 
                                on order_items.product_id = products.product_id
                                where quantity > 0
                                group by customer_id
                                order by total_made desc limit 10;
                                
                                
                                with spending as (
                                select distinct customer_id, 
                                sum(quantity * price) as total_spending 
                                from orders 
                                join order_items
                                on orders.order_id = order_items.order_id
                                join products 
                                on order_items.product_id = products.product_id
                                where quantity > 0
                                group by customer_id)
                                select 
                                 avg(total_spending) as avg_spending 
                                 from spending 
                                 order by avg_spending desc;
                                 
                                 
                                 select city,
                                   sum(quantity * price) as revenue_generated
                                   from customers
                                   join orders 
                                   on customers.customer_id = orders.customer_id
                                   join order_items
                                   on orders.order_id = order_items.order_id
                                   join products
                                   on order_items.product_id = products.product_id
                                   where quantity > 0
                                   group by city 
                                   order by revenue_generated desc;
                                   
                                   
                                   
                                   select staff_name,
                                   orders.staff_id,
                                   count(order_id) as order_count
                                   from staff 
                                   join orders 
                                   on staff.staff_id = orders.staff_id
                                   group by staff_name,orders.staff_id
                                   order by order_count desc;
                                   
                                   
                                   select staff_name,
                                       sum(quantity * price) as total_revenue
                                       from staff
                                       join orders
                                       on staff.staff_id = orders.staff_id
                                       join order_items
                                       on orders.order_id = order_items.order_id
                                join products 
                                on order_items.product_id = products.product_id
                                where quantity > 0
                                group by staff_name
							order by total_revenue desc; 
                                
                               
                               with value_ as (
                                select staff_name,
                                 sum(quantity * price) as total_revenue,
                                 count(distinct orders.order_id) as total_orders 
                                 from staff 
                                       join orders
                                       on staff.staff_id = orders.staff_id
                                       join order_items
                                       on orders.order_id = order_items.order_id
                                join products 
                                on order_items.product_id = products.product_id
                                where quantity > 0
                                group by staff_name
                                )
                                select staff_name,
							(total_revenue *1.0 / total_orders) as avg_order_value 
                              from value_ 
                              order by avg_order_value desc;
                              
                              
                              select staff_name,
                                 sum(quantity * price) as total_revenue,
                                 count(distinct orders.order_id) as total_orders 
                                 from staff 
                                       join orders
                                       on staff.staff_id = orders.staff_id
                                       join order_items
                                       on orders.order_id = order_items.order_id
                                join products 
                                on order_items.product_id = products.product_id
                                where quantity > 0
                                group by staff_name
                                order by total_orders asc;
                                
                               
                               
                               
                               with avg_ as (
                               select staff_name,
                               sum(quantity * price) as total_revenue,
                               sum(quantity) as total_unit_sold 
                               from staff 
                                       join orders
                                       on staff.staff_id = orders.staff_id
                                       join order_items
                                       on orders.order_id = order_items.order_id
                                join products 
                                on order_items.product_id = products.product_id
                                where quantity > 0
                                group by staff_name )
                                select staff_name,
                                (total_revenue * 1.0 / total_unit_sold ) as avg_unit_sold
                                from avg_
                                order by avg_unit_sold desc;
                                
                                with avg_num as (
                                select product_name,
                                sum(quantity * price) as total_revenue,
                                count(distinct orders.order_id) as total_orders 
                                from orders
                                join order_items
                                on orders.order_id = order_items.order_id
                                join products
                                on order_items.product_id = products.product_id
                                where quantity > 0
                                group by product_name ) 
                                select product_name,
                                (total_revenue *1.0 / total_orders) as avg_num_items 
                                from avg_num 
                                order by avg_num_items desc;
                                
                                
                                 select order_date,
                                 dayname(orders.order_date) as day_of_week,
                                 sum(quantity * price ) as total_sales 
                                 from orders
                                join order_items
                                on orders.order_id = order_items.order_id
                                join products
                                on order_items.product_id = products.product_id 
                                where quantity > 0
                                group by order_date
                                order by total_sales desc;
                                
                                
                                select 
                                order_items.product_id as product_1,
                                order_items.product_id as product_2,
                                count(*) as times_bought_together 
                                from order_items
                                where product_id < product_id 
                                group by product_1,product_2
                                order by  times_bought_together desc;
                                
                                
                                select distinct product_name,
                                    monthname(orders.order_date) as monthname_,
                                    sum( quantity * price) as total_sales 
                                from orders
                                join order_items
                                on orders.order_id = order_items.order_id
                                join products
                                on order_items.product_id = products.product_id 
                                where quantity > 0
                                group by monthname_,product_name
                                order by total_sales desc;
                                
                                
                                select 
                               distinct customer_id,
                                count(distinct orders.order_id) as order_count 
                                from orders
                                group by customer_id
                                having  count(orders.order_id) >= 2
                                order by order_count desc;
                                
                                
                                select 
                                   distinct customer_name,
                                    customers.customer_id, 
                                    sum(quantity * price ) as life_time_value 
                                    from customers
                                    join orders
                                    on customers.customer_id = orders.customer_id
                                    join order_items
                                    on orders.order_id = order_items.order_id
                                    join products 
                                    on order_items.product_id = products.product_id
                                    group by customer_name,customer_id
                                    order by life_time_value desc;
                                
                                
                                with rankk as (
                                select 
                                     category,
                                     product_name,
                                     sum(quantity * price) as total_revenue 
                                     from products
                                     join order_items
                                     on products.product_id = order_items.product_id
                                     group by product_name, category)
                                     select *,
                                     rank() over(partition by category order by total_revenue desc)
                                     as number_
                                     from rankk;
                                     
                                   
                                   
                                   with customer_rank as ( 
                                     select customers.customer_name,
                                     city,
                                     sum(quantity * price ) as total_revenue
                                     from customers
                                    join orders
                                    on customers.customer_id = orders.customer_id
                                    join order_items
                                    on orders.order_id = order_items.order_id
                                    join products 
                                    on order_items.product_id = products.product_id
                                    group by customer_name,city ),
                                     ranked_customer as (
                                    select *,
									   row_number() over( partition by city 
                                       order by total_revenue desc) as customer_ranks 
                                       from customer_rank )
                                       select * 
                                       from ranked_customer 
                                       where customer_ranks <=3;
                                       
                                       
                                       with rankk as ( 
                                       select staff_name,
                                        sum(quantity * price) as performance 
                                        from staff
                                           join orders
                                           on staff.staff_id = orders.staff_id
                                           join 
                                                  order_items
                                    on orders.order_id = order_items.order_id
                                    join products 
                                    on order_items.product_id = products.product_id
                                    where quantity > 0
                                    group by staff_name )
                                    select staff_name,performance,
                                        row_number () over ( order by performance desc )
                                        as staff_rank 
                                        from rankk;
                                        
                                        
                                        
                                        with top_customers as (
                                         select customers.customer_id,
                                         customer_name,
                                         sum(quantity * price) as total_revenue 
                                         from customers
                                         join orders
                                         on customers.customer_id = orders.customer_id
                                         join order_items
                                         on orders.order_id = order_items.order_id
                                         join products
                                         on order_items.product_id = products.product_id
                                         where quantity > 0
                                         group by customer_id,customer_name
                                         ) 
                                         select *
                                             from top_customers 
                                             order by total_revenue desc limit 11;
                                         
                                         
                                         
                                         
                                        
                                       
                                       
                                       
								
                                     
                                     
                                     
                                     
                                       
                                
                                
                                
                                
                                
                                
                               
                               
                               
                                
                                
                                
                                
                                
                              
                              

                                 
                                 
                                 
                                 
                                 
                                 
                                 
                                 
                                 
                                 
                                 
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                                
                             
                             
                        
                        
                          
                           
                        
                        
                        
                        
                        
                       
                       
                       
                       
                       
                        
                     
                       
                       
                       
                       
                       
                       
                       
                       
                       
                       
                       
                       
                       
                       
                       
                       
                       
                      
                     
                     
                    
                        
            
            
            
            
            
            

   
           
           
    
         