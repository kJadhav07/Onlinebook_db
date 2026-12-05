create database onlinebook_db;
use onlinebook_db;
select * from books;

#1 Retrieve all books in the “Fiction” genre.
select * from books where Genre="fiction";

#2 SELECT * FROM books WHERE Published_Year > 1950;
select * from books where Published_Year >1950;

#3 List all customers from Canada. 
select * from customers where country="Canada";

#4 Show orders placed in November 2023.  
select * from orders where Order_Date >= '2023-11-01' and Order_Date < '2023-12-01'order by Order_Date;

#5 Retrieve the total stock of books available.
select SUM(Stock) from books;

#6  Find the details of the most expensive book.
select * from books where price=(select max(price) from books);

# 7 Show all customers who ordered more than 1 quantity of a book.
select o.Customer_ID, c.Name,sum(o.Quantity) as total from orders o join customers c on o.Customer_ID =c. Customer_ID 
group by o.Customer_ID,c.Name having sum(o.Quantity) > 1;

# 8 Retrieve all orders where the total amount exceeds $20. 
select * from orders where Total_Amount > 20;

#9 List all distinct genres in the bookstore. 
select distinct genre from books order by genre;

#10 Find the book with the lowest stock available
select * from books where Stock= (select min(Stock) from books);

#11 Calculate the total revenue from all orders. 
select sum(Total_Amount)  FROM orders;

#12 Retrieve the total number of books sold for each genre.
select b.Genre, sum(o.Quantity) from books b join orders o on b.Book_ID = o.Book_ID group by b.Genre; 
 
#13  Find the average price of books in the “Fantasy” genre. 
select avg(price) from books where Genre="Fantasy";

#14 List customers who have placed at least 2 orders. 
 select Customer_ID, count(*) from orders group by Customer_ID having COUNT(*) >= 2;
 
#15 Find the most frequently ordered book.
select o.Book_ID, b.Title ,sum(o.quantity)  as total from orders o join books b on o.Book_ID = b.Book_ID  
group by o.Book_ID, b.Title order by total  desc limit 1;

#16 Show the top 3 most expensive books of the “Fantasy” genre. 
select * from books where Genre ="fantasy" order by price desc limit 3;

#17 Retrieve the total quantity of books sold by each author. 
select o.Book_ID, b.Author,sum(o.quantity) as total from orders o join books b on o.Book_ID = b.Book_ID 
group by o.Book_ID, b.Author order by total desc;

#18 List the cities of customers who spent over $30.
select distinct c.city ,c.name from customers c join orders o on c.Customer_ID = o.Customer_ID where o.Total_Amount>30;

#19 Find the customer who spent the most on orders. 
select c.Customer_ID ,c.Name ,round(sum(o.Total_Amount),2) as total from orders o join customers c on o.Customer_ID = c.Customer_ID
group by c.Customer_ID,c.Name  order by total desc limit 1;

#20 Calculate the stock remaining after fulfilling all orders. 
select (select sum(stock) from books)-(select sum(quantity) from orders) as total_stock;


