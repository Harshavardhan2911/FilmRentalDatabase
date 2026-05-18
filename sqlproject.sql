select distinct replacement_cost from film order by 1 limit 1;	
----------------------------------------------------------------------
with cte as(select film_id,case when replacement_cost>=9.99 and replacement_cost<=19.99 then 'low'
when replacement_cost>=20 and replacement_cost<=24.99 then 'medium'
else 'high' end as category from film )
select count(film_id) from cte where category='low';

--------------------------------------------------------------
with  cte as(select f.title,f.length,c.name from film f join 
film_category fm on f.film_id=fm.film_id join category c on fm.category_id=c.category_id)
select name,length from cte where name in('Drama','Sports') order by length desc limit 1;

--------------------------------------------------------------------
with  cte as(select f.title,f.length,c.name from film f join 
film_category fm on f.film_id=fm.film_id join category c on fm.category_id=c.category_id)
select name,count(title) from cte group by 1 order by count(title) desc limit 1;

------------------------------------------------------------------------------	


with  cte as(select concat(c.first_name,' ',c.last_name) as actor,f.title from film f join 
film_actor fm on f.film_id=fm.film_id join actor c on fm.actor_id=c.actor_id)
select concat(lower(actor),' has done ',count(title),' movies') as actor_with_most_no_of_movies from cte group by actor order by count(title) desc limit 1;

--------------------------------------------------------------------------------


with cte as(select a.address_id,a.address,c.customer_id from address a left join customer c on a.address_id=c.address_id)
select count(address) as count from cte where customer_id is  null;

----------------------------------------------------------------------------------

select   ci.city,sum(p.amount) from customer c join 
address a on c.address_id=a.address_id join 
city ci on a.city_id=ci.city_id join 
payment p  on c.customer_id=p.customer_id 
group by ci.city order by sum(p.amount) desc limit 1 ;

---------------------------------------------------------------------------------

 SELECT 
staff_id,
round(avg(total),2) as avg_amount from (
select sum(amount) as total,customer_id,staff_id
from payment
group by customer_id, staff_id) a
group by staff_id;

---------------------------------------------------------------

with cte as(select  extract(day from payment_date), extract(dow from payment_date),sum(amount)as amount from 
payment 
where  extract(dow from payment_date)=0
group by  1,2)
select avg(amount) from cte;

-----------------------------------------------------------------

select title,length,replacement_cost from film f where length>
(select avg(length) from film e where f.replacement_cost=e.replacement_cost  )
order by length limit 2;

-----------------------------------------------------------------------

with cte as(select c.customer_id,a.district,sum(p.amount)as amount from customer c 
join address a on c.address_id=a.address_id join 
payment p on c.customer_id=p.customer_id group by 1,2 )	
select district,avg(amount)as amount from cte group by 1 order by amount desc limit 1;

--------------------------------------------------------------------------------

select c.name,sum(p.amount),min(p.payment_id) from category c join 
film_category fi on c.category_id=fi.category_id 
join inventory i on fi.film_id=i.film_id 
join rental r on i.inventory_id=r.inventory_id
join payment p on r.rental_id=p.rental_id where c.name='Action' group by c.name order by 1 desc;

----------------------------------------------------------------------------------------

select c.name,f.title,sum(p.amount)over(partition by c.name,f.title order by p.amount desc)as r from
category c join 
film_category fi on c.category_id=fi.category_id join
film f on fi.film_id=f.film_id join inventory i on f.film_id=i.film_id 
join rental r on i.inventory_id=r.inventory_id
join payment p on r.rental_id=p.rental_id where c.name='Animation' order by r desc limit 1;

--------------------------------------------------------------------------------------------