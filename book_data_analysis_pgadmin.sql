SELECT * FROM book_data_table
ALTER TABLE book_data_table
ADD CONSTRAINT pk_book_data_table
PRIMARY KEY (product_id);


SELECT * FROM book_id_table
ALTER TABLE book_id_table
ADD CONSTRAINT pk_book_id_table
PRIMARY KEY (id);


SELECT * FROM comments_table
ALTER TABLE comments_table
ADD CONSTRAINT fk_product_id
FOREIGN KEY (product_id)
REFERENCES book_id_table(id);


SELECT * FROM prepared_book_table
ALTER TABLE prepared_book_table
ADD CONSTRAINT fk_prepared_book_table
FOREIGN KEY (product_id)
REFERENCES book_id_table(id);


ALTER TABLE book_data_table
DROP CONSTRAINT pk_book_data_table;


SELECT * FROM book_data_table
ALTER TABLE book_data_table
ADD CONSTRAINT fk_book_data_table
FOREIGN KEY (product_id)
REFERENCES book_id_table(id);

---------------------------------------------------------------------------------------------------------------------------->>>>


-- 🔹 1️⃣ Book Popularity Analysis

-- Which books have the highest number of reviews?

-- Which books have the lowest engagement?

-- What are the top 10 most popular books?

SELECT * FROM book_data_table
SELECT * FROM book_id_table
SELECT * FROM comments_table
SELECT * FROM prepared_book_table

-- Which books have the highest number of reviews?
SELECT 
    title,
    n_review
FROM book_data_table
WHERE n_review = (
    SELECT MAX(n_review)
    FROM book_data_table
);

-- Which books have the lowest engagement?
SELECT 
    category,
    n_review
FROM prepared_book_table
WHERE n_review = (
    SELECT MIN(n_review)
    FROM prepared_book_table
);

-- What are the top 10 most popular books?
SELECT 
    b.title,
    b.authors,
    COUNT(c.comment_id) AS total_reviews,
    AVG(c.rating) AS avg_rating
FROM book_data_table b
JOIN comments_table c
    ON b.product_id = c.product_id
GROUP BY 
    b.title,
    b.authors
ORDER BY 
    total_reviews DESC
LIMIT 10;


------------------------------------------------------------------------>


-- 🔹 2️⃣ Rating & Satisfaction Analysis

-- What is the average rating of each book?

-- Which books have a rating above 4.5?

-- Which books have poor ratings (< 2)?

SELECT * FROM book_data_table
SELECT * FROM book_id_table
SELECT * FROM comments_table
SELECT * FROM prepared_book_table

-- What is the average rating of each book?
SELECT  b.title ,
AVG(c.rating) as avg_rating_of_each_book
FROM book_data_table b
JOIN comments_table c
	ON b.product_id = c.product_id
GROUP BY b.title
ORDER BY avg_rating_of_each_book DESC;

-- Which books have a rating above 4.5?
SELECT  title, rating 
FROM comments_table
WHERE rating >= 4.5
GROUP BY title , rating
ORDER BY rating 
DESC;

-- Which books have poor ratings (< 2) with authors?
SELECT c.title , 
		c.thank_count,
		p.n_review
FROM comments_table c
JOIN prepared_book_table p
	ON c.product_id = p.product_id
WHERE p.avg_rating <= 2
ORDER BY c.thank_count,p.avg_rating DESC;
		
------------------------------------------------------------------------->


-- 🔹 3️⃣ Author Performance Analysis

-- Which authors have the highest rated books?

-- Which authors have consistent ratings across books?

-- Do authors with more books get more engagement?

SELECT * FROM book_data_table
SELECT * FROM book_id_table
SELECT * FROM comments_table
SELECT * FROM prepared_book_table

-- Which authors have the highest rated books?
SELECT 
    authors,
	SUM(quantity) AS sum_of_quqntity_books,
    AVG(avg_rating) AS avarage_rating
FROM book_data_table
GROUP BY authors
ORDER BY sum_of_quqntity_books DESC;

-- Which authors have consistent ratings across books?
SELECT 
    p.authors,
    COUNT(*) AS total_books,
    AVG(c.rating) AS avg_rating,
    STDDEV(c.rating) AS rating_std_dev
FROM comments_table c
JOIN prepared_book_table p
	ON c.product_id = p.product_id
GROUP BY p.authors
HAVING COUNT(*) > 1
   AND STDDEV(c.rating) < 0.3
ORDER BY rating_std_dev ASC;

-- Do authors with more books get more engagement?
SELECT  
b.authors,  
SUM(DISTINCT b.quantity) AS total_books,  
SUM(b.n_review) AS total_reviews  
FROM book_data_table b  
LEFT JOIN comments_table c  
ON b.product_id = c.product_id  
GROUP BY b.authors  
ORDER BY total_books DESC;

------------------------------------------------------------------------->


-- 🔹 4️⃣ Hidden Gems Analysis

-- Which books have high ratings but low reviews?

-- Which authors have quality but low reach?


SELECT * FROM book_data_table
SELECT * FROM book_id_table
SELECT * FROM comments_table
SELECT * FROM prepared_book_table

-- Which books have high ratings but low reviews?
SELECT 
    p.title,
    p.authors,
    AVG(c.rating) AS avg_rating,
    SUM(p.n_review) AS total_reviews
FROM prepared_book_table p
JOIN comments_table c
    ON p.product_id = c.product_id
GROUP BY 
    p.title,
    p.authors
HAVING 
    AVG(c.rating) >= 4.5 AND COUNT(p.n_review)<10
ORDER BY avg_rating DESC;

-- Which authors have quality but low reach?
SELECT 
    authors,
    SUM(quantity) AS total_books,
    AVG(avg_rating) AS avg_rating_book,
    SUM(n_review) AS total_reviews
FROM prepared_book_table
GROUP BY authors,avg_rating
HAVING 
    AVG(avg_rating) >= 4.5
    AND SUM(n_review) <= 100
ORDER BY total_books DESC;

-------------------------------------------------------------------------------------------------------------------------------------->


-- ============================================

-- Project Completed Successfully
-- Book Analytics & Engagement Analysis

-- ============================================
-- ============================================

-- This project analyzes book performance, author quality,
-- user engagement using SQL.
-- Primary and Foreign Keys were used to establish relational integrity.
-- Aggregation, GROUP BY, HAVING, JOIN, and filtering techniques
-- were applied to derive meaningful business insights.

-- ============================================
-- ============================================

-- Final Insights:
-- 1. Identified top-performing books based on engagement.
-- 2. Analyzed authors with consistent and high-quality ratings.
-- 3. Evaluated relationship between productivity and engagement.

-- ============================================
-- ============================================

-- Conclusion:
-- This SQL project demonstrates the ability to transform
-- raw relational datasets into actionable insights using
-- structured query techniques and relational modeling.
-- The analysis supports data-driven decision-making
-- for recommendation and engagement optimization.

-- ============================================

