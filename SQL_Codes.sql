--------------------------------------------------------------------------------Counting Null Values------------------------------------------------------------------------------------

--Customer Table
SELECT
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS null_customer_id,
    SUM(CASE WHEN customer_unique_id IS NULL THEN 1 ELSE 0 END) AS null_customer_unique_id,
    SUM(CASE WHEN customer_zip_code_prefix IS NULL THEN 1 ELSE 0 END) AS null_customer_zip_code_prefix,
    SUM(CASE WHEN customer_city IS NULL THEN 1 ELSE 0 END) AS null_customer_city,
    SUM(CASE WHEN customer_state IS NULL THEN 1 ELSE 0 END) AS null_customer_state
FROM Customer;
    --Customer Table have no null values.

--Order Table
SELECT
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS null_order_id,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS null_customer_id,
    SUM(CASE WHEN order_status IS NULL THEN 1 ELSE 0 END) AS null_order_status,
    SUM(CASE WHEN order_purchase_timestamp IS NULL THEN 1 ELSE 0 END) AS null_order_purchase_timestamp,
    SUM(CASE WHEN order_approved_at IS NULL THEN 1 ELSE 0 END) AS null_order_approved_at,
    SUM(CASE WHEN order_delivered_carrier_date IS NULL THEN 1 ELSE 0 END) AS null_order_delivered_carrier_date,
    SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS null_order_delivered_customer_date,
    SUM(CASE WHEN order_estimated_delivery_date IS NULL THEN 1 ELSE 0 END) AS null_order_estimated_delivery_date
FROM orders;
    -- Order Table have 160 null values in order_approved_at, 1783 null values in order_delivered_carrier_date, 2965 null values in order_delivered_customer_date.

--Order Items Table
SELECT
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS null_order_id,
    SUM(CASE WHEN order_item_id IS NULL THEN 1 ELSE 0 END) AS null_item_id,
    SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS null_product_id,
    SUM(CASE WHEN seller_id IS NULL THEN 1 ELSE 0 END) AS null_seller_id,
    SUM(CASE WHEN shipping_limit_date IS NULL THEN 1 ELSE 0 END) AS null_shipping_date,
    SUM(CASE WHEN price IS NULL THEN 1 ELSE 0 END) AS null_price,
    SUM(CASE WHEN freight_value IS NULL THEN 1 ELSE 0 END) AS null_freight
FROM order_items;
    -- Order Item Table have 0 null values.

--Order Payments Table
SELECT
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS null_order_id,
    SUM(CASE WHEN payment_sequential IS NULL THEN 1 ELSE 0 END) AS null_sequential,
    SUM(CASE WHEN payment_type IS NULL THEN 1 ELSE 0 END) AS null_payment_type,
    SUM(CASE WHEN payment_installments IS NULL THEN 1 ELSE 0 END) AS null_installments,
    SUM(CASE WHEN payment_value IS NULL THEN 1 ELSE 0 END) AS null_payment_value
FROM order_payments;
    -- Order Payments Table have 0 null values.

--Order Reviews Table
SELECT
    SUM(CASE WHEN review_id IS NULL THEN 1 ELSE 0 END) AS null_review_id,
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS null_order_id,
    SUM(CASE WHEN review_score IS NULL THEN 1 ELSE 0 END) AS null_score,
    SUM(CASE WHEN review_comment_title IS NULL THEN 1 ELSE 0 END) AS null_comment_title,
    SUM(CASE WHEN review_comment_message IS NULL THEN 1 ELSE 0 END) AS null_comment,
    SUM(CASE WHEN review_creation_date IS NULL THEN 1 ELSE 0 END) AS null_creation_date,
    SUM(CASE WHEN review_answer_timestamp IS NULL THEN 1 ELSE 0 END) AS null_answer_date
FROM order_reviews;
    -- Order Reviews Table have 87658 null values in review_comment_title and 58256 in review_comment_message.

--Products Table
SELECT
    SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS null_product_id,
    SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) AS null_product_category_name,
    SUM(CASE WHEN product_name_lenght IS NULL THEN 1 ELSE 0 END) AS null_product_category_length,
    SUM(CASE WHEN product_description_lenght IS NULL THEN 1 ELSE 0 END) AS null_product_description_lenght,
    SUM(CASE WHEN product_photos_qty IS NULL THEN 1 ELSE 0 END) AS null_product_photos_qty,
    SUM(CASE WHEN product_weight_g IS NULL THEN 1 ELSE 0 END) AS null_product_weight_g,
    SUM(CASE WHEN product_length_cm IS NULL THEN 1 ELSE 0 END) AS null_product_length_cm,
    SUM(CASE WHEN product_height_cm IS NULL THEN 1 ELSE 0 END) AS null_product_height_cm,
    SUM(CASE WHEN product_width_cm IS NULL THEN 1 ELSE 0 END) AS null_product_width_cm
FROM products;
    -- Product table has 610 null values in product_category_name, 610 in product_name_length,610 in product_description_length
    -- 610 in product_photos_qty, 2 in product_weight_g, 2 in product_lenght_cm, 2 in product_height_cm
    -- and 2 in product_width_cm.

--Product Category Name Translation Table
SELECT
    SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) AS null_product_category_name,
    SUM(CASE WHEN product_category_name_english IS NULL THEN 1 ELSE 0 END) AS null_product_category_name_english
FROM product_category_name_translation
    -- Product Category Name Translation Table 0 Null Values.

--Sellers Table
SELECT
    SUM(CASE WHEN seller_id IS NULL THEN 1 ELSE 0 END) AS null_seller_id,
    SUM(CASE WHEN seller_zip_code_prefix IS NULL THEN 1 ELSE 0 END) AS null_seller_zip_code_prefix,
    SUM(CASE WHEN seller_city IS NULL THEN 1 ELSE 0 END) AS null_seller_city,
    SUM(CASE WHEN seller_state IS NULL THEN 1 ELSE 0 END) AS null_seller_state
FROM sellers
    -- Sellers Table have 0 Null Values

--Geolocation Table
SELECT
    SUM(CASE WHEN geolocation_zip_code_prefix IS NULL THEN 1 ELSE 0 END) AS null_,
    SUM(CASE WHEN geolocation_lat IS NULL THEN 1 ELSE 0 END) AS null_geolocation_lat,
    SUM(CASE WHEN geolocation_lng IS NULL THEN 1 ELSE 0 END) AS null_geolocation_lng,
    SUM(CASE WHEN geolocation_city IS NULL THEN 1 ELSE 0 END) AS null_geolocation_city,
    SUM(CASE WHEN geolocation_state IS NULL THEN 1 ELSE 0 END) AS null_geolocation_state
FROM geolocation
    -- Geolocation Table have 0 Null Values


-------------------------------------------------------------------------------- Duplicated Values --------------------------------------------------------------------------------------


-- Checking duplicate customer IDs.
SELECT customer_id, COUNT(*) FROM Customer
GROUP BY customer_id
HAVING COUNT(*) > 1
    -- No duplicate record of Customer IDs in customer table.

-- Checking duplicate order IDs in the orders table.

SELECT order_id, COUNT(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;
    -- There is no duplicate order IDs in orders table

-- Checking duplicate order and item ID combinations.

SELECT order_id, order_item_id, COUNT(*) AS duplicate_count
FROM order_items
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1;
    -- There is no repeating combination of order id and order items.

-- Checking duplicate product IDs.
SELECT product_id, COUNT(*) AS cnt
FROM products
GROUP BY product_id
HAVING COUNT(*) > 1;
    --There is no duplicate product IDs in product table

-- Checking duplicate seller IDs.
SELECT seller_id, COUNT(*) AS cnt
FROM sellers
GROUP BY seller_id
HAVING COUNT(*) > 1;
    --There is no duplicate seller IDs in sellers table.

-- Checking duplicate payment sequence per order.
SELECT order_id, payment_sequential, COUNT(*) AS cnt
FROM order_payments
GROUP BY order_id, payment_sequential
HAVING COUNT(*) > 1;
    -- No duplicate combinations were identified in the order payments table.

-- Checking duplicate review IDs.
SELECT review_id, COUNT(*) AS cnt
FROM order_reviews
GROUP BY review_id
HAVING COUNT(*) > 1;
    -- Nearly 789 Duplicates record found for review IDs.

-- Checking duplicate review and order ID combinations.
SELECT review_id, order_id, COUNT(*) AS cnt
FROM order_reviews
GROUP BY review_id, order_id
HAVING COUNT(*) > 1;
    -- No duplicate combinations of review and order ID

-- Checking repeated review IDs associated with different orders.
SELECT
    review_id,
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS different_orders
FROM order_reviews
GROUP BY review_id
HAVING COUNT(*) > 1;
    -- Repeated review IDs are associated with different order IDs.

-- Checking duplicate product category names.
SELECT product_category_name, COUNT(*) AS cnt
FROM product_category_name_translation
GROUP BY product_category_name
HAVING COUNT(*) > 1;
    --There are no duplicates records of product_category_name in product_category_name_translation table.

-- Checking exact duplicate geolocation records.
SELECT geolocation_zip_code_prefix, geolocation_lat,
       geolocation_lng, geolocation_city,
       geolocation_state, COUNT(*) AS cnt
FROM geolocation
GROUP BY geolocation_zip_code_prefix, geolocation_lat,
         geolocation_lng, geolocation_city,
         geolocation_state
HAVING COUNT(*) > 1;
       ---- Checking exact duplicate geolocation records across all columns.

----------------------------------------------------------- Numeric Quality Check--------------------------------------------------

--Checking negative values of price and freight in order_item table.
SELECT COUNT(*) AS invalid_records
FROM order_items
WHERE price < 0
   OR freight_value < 0;
    -- No negative values were found in the price and freight_value columns.

-- Checking negative product weight and dimensions.
SELECT COUNT(*) AS invalid_records
FROM products
WHERE product_weight_g < 0
   OR product_length_cm < 0
   OR product_height_cm < 0
   OR product_width_cm < 0;
   --No negative values were found in the product weight and dimension columns.

-- Checking negative payment values.
SELECT COUNT(*) AS invalid_records
FROM order_payments
WHERE payment_value < 0;
 --No negative values were found in the price value.
 
 -- Checking non-positive payment installments.
SELECT COUNT(*) AS invalid_records
FROM order_payments
WHERE payment_installments <= 0;

-- Displaying payment records with zero or negative installments.
SELECT *
FROM order_payments
WHERE payment_installments <= 0;
    -- Two credit card payment records have 0 installments, which requires investigation.

-- Checking review scores outside the valid 1–5 range.
SELECT COUNT(*) AS invalid_records
FROM order_reviews
WHERE review_score NOT BETWEEN 1 AND 5;
--No negative values were found in the review scores.
 

---------------------------------------------------------------------------------- Customer Discrepancies & Cleaning -------------------------------------------------------------------------------------------------

SELECT * FROM Customer
WHERE customer_unique_id = '1b6c7548a2a1f9037c1fd3ddfed95f33'

SELECT COUNT(DISTINCT customer_unique_id) AS total_unique_customers
FROM Customer;
    -- There are total 96096 unique customers in the customer table.(Out of 99441)

-- Checking duplicate customer IDs.
Select count(*) as repeated_customer_ids from (SELECT customer_unique_id, COUNT(*) AS cnt
FROM Customer
GROUP BY customer_unique_id
HAVING COUNT(*) > 1)
as repeated_ids;
    -- 2997 customer_unique_id values are repeated in the Customer table.
    -- These repetitions may represent customers who have placed multiple orders,
    -- so they should not automatically be treated as data discrepancies.

SELECT * FROM Customer
WHERE customer_zip_code_prefix < 1
    -- There are no -ve zip code all is good.

SELECT customer_state, count(*) FROM Customer
GROUP BY customer_state
ORDER BY count(*) DESC
    -- Number of Customer from different type of state

SELECT * FROM Customer
WHERE customer_unique_id in (SELECT customer_unique_id FROM Customer GROUP BY customer_unique_id HAVING COUNT(*) > 4)

SELECT customer_unique_id, COUNT(customer_unique_id) AS Time_Purchased FROM Customer
GROUP BY customer_unique_id
ORDER BY COUNT(customer_unique_id) DESC
    -- Customers which has ordered the most


---------------------------------------------------------------------------------- Order Discrepancies & Cleaning -------------------------------------------------------------------------------------

SELECT * FROM orders

SELECT c.customer_id, o.order_id, o.order_status,  c.customer_zip_code_prefix, c.customer_city, c.customer_state  FROM Customer c
INNER JOIN orders o
ON c.customer_id = o.customer_id
-- Checked which customer id/customer_unique_id is used as an refernce/fk from customer table (customer_id is used as an reference) 

-- checking null values
SELECT 
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS missing_order_id,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE WHEN order_status IS NULL THEN 1 ELSE 0 END) AS missing_order_status,
    SUM(CASE WHEN order_purchase_timestamp IS NULL THEN 1 ELSE 0 END) AS missing_purchase_date,
    SUM(CASE WHEN order_approved_at IS NULL THEN 1 ELSE 0 END) AS missing_approval_date,
    SUM(CASE WHEN order_delivered_carrier_date IS NULL THEN 1 ELSE 0 END) AS missing_carrier_date,
    SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS missing_delivery_date,
    SUM(CASE WHEN order_estimated_delivery_date IS NULL THEN 1 ELSE 0 END) AS missing_estimated_date
FROM orders

SELECT order_id, count(order_id) FROM orders

SELECT order_id, count(order_id) FROM orders
GROUP BY order_id
Having count(order_id) > 1
-- Checked if any order_id is repeating itself (none is repeating)

SELECT customer_id, count(customer_id) FROM orders
GROUP BY customer_id
Having count(customer_id) > 1
-- Checked if any customer_id is repeating itself (none is repeating)

SELECT DISTINCT order_status FROM orders
--Checked different types of order status is there

SELECT * FROM orders
WHERE order_status = 'created'
-- There are 5 orders which are yet to be approved

SELECT * FROM orders
WHERE order_status = 'approved'
-- There are only 2 orders which is approved and yet to be shipped

SELECT * FROM orders
WHERE order_status = 'processing'
-- There are 301 orders which are in processing 

SELECT * FROM orders
WHERE order_status = 'invoiced'
-- There are 314 orders which are invoiced by the seller(bill is genereted)

SELECT * FROM orders
WHERE order_status = 'shipped'
-- There are 1107 orders which are shipped to courier by the seller and ready to be delivered

SELECT * FROM orders
WHERE order_status = 'delivered'
-- There are 96,478 orders which are delivered out of 99,441

SELECT * FROM orders
WHERE order_status = 'unavailable'
-- There are 609 orders which are made unavailable (out of stock probable reason)

SELECT * FROM orders
WHERE order_status = 'canceled'
-- There are 625 orders which are cancelled

SELECT * FROM orders
WHERE order_status = 'canceled'
AND order_delivered_customer_date IS NOT NULL
-- Here we found out that 6 orders have been delivered yet showing cancelled

SELECT * FROM orders
WHERE order_approved_at IS NULL AND order_delivered_carrier_date IS NOT NULL;
-- Here we found out 14 order which are delivered but i don't think it is approved.

SELECT * FROM orders
WHERE order_delivered_carrier_date IS NULL AND order_delivered_customer_date IS NOT NULL;
-- Here we found out that Order is delivered but order carrier date is missing.

SELECT * FROM order_items
WHERE order_id = '2aa91108853cecb43c84a5dc5b277475'


SELECT * FROM orders
WHERE order_delivered_customer_date < order_delivered_carrier_date
-- Here we found out that 23 delivered order is recieved to customer before recieving by carrier

SELECT * FROM orders
WHERE order_delivered_customer_date < order_approved_at;
-- Here we found out that 61 orders delivered to customer before approval.

SELECT * FROM orders
WHERE order_delivered_customer_date < order_purchase_timestamp;

SELECT * FROM orders
WHERE order_approved_at < order_purchase_timestamp

SELECT * FROM orders
WHERE order_delivered_carrier_date < order_approved_at
-- Here we found out that there are 1358 orders recieved by carrier before approval.

SELECT * FROM orders
WHERE order_delivered_carrier_date < order_purchase_timestamp
-- Here we found that there are 161 orders recieved by carrier before purchasing.

SELECT * FROM orders
WHERE order_estimated_delivery_date < order_delivered_customer_date
-- Here we found that there are 7827 orders which were delivered late --------------------

SELECT AVG(DATEDIFF(Day, order_delivered_customer_date, order_estimated_delivery_date)) AS A 
FROM orders
WHERE order_delivered_customer_date IS NOT NULL;
-- Here we found out that on an avg the order is delivered 11days earliers from estimated delivery date.


-- Creating a backup for this table as if something goes south.
SELECT * INTO orders_backup FROM orders;

-- Checking if all the rows backed up or not
SELECT COUNT(*) FROM orders_backup
SELECT COUNT(*) FROM orders

-- Finding out what is the status of order where APPROVAL date is missing
SELECT
    order_status,
    COUNT(*) AS missing_approval_count
FROM orders
WHERE order_approved_at IS NULL
GROUP BY order_status
ORDER BY missing_approval_count DESC;
----Cancelled | 141 | Keep missing unless a reliable approval record is found
----Delivered | 14  | Investigate because delivered orders would normally have an approval timestamp
----Created   | 5   | Check whether the orders were still awaiting approval or were incomplete

-- Finding out what is the status of order where CARRIER date is missing
SELECT
    order_status,
    COUNT(*) AS missing_carrier_date_count
FROM orders
WHERE order_delivered_carrier_date IS NULL
GROUP BY order_status
ORDER BY missing_carrier_date_count DESC;
    

-- Finding out what is the status of order where DELIVERY date is missing
SELECT
    order_status,
    COUNT(*) AS missing_delivery_count
FROM orders
WHERE order_delivered_customer_date IS NULL
GROUP BY order_status
ORDER BY missing_delivery_count DESC;

SELECT *
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NULL;

SELECT *
FROM orders
WHERE
    (order_approved_at < order_purchase_timestamp)
    OR (order_delivered_carrier_date < order_approved_at)
    OR (order_delivered_customer_date < order_delivered_carrier_date);

SELECT *, (CASE WHEN 
          order_purchase_timestamp IS NULL
          OR
          order_approved_at IS NULL
          OR
          order_delivered_carrier_date IS NULL 
          OR 
          order_delivered_customer_date IS NULL
          THEN 1 ELSE 0 END) AS FLAGGED
FROM orders

---Creating a column where it will so 0 if the row is clean or good else 1 if we found any discperncies
ALTER TABLE orders
ADD flagged_row int;

--Updating that column basis on conditions but got to know that we can't put flagged to every other null value
UPDATE orders
SET flagged_row =
    CASE
        WHEN order_approved_at IS NULL
          OR order_delivered_carrier_date IS NULL
          OR order_delivered_customer_date IS NULL
          OR order_delivered_carrier_date < order_approved_at
          OR order_delivered_customer_date < order_delivered_carrier_date
          OR order_delivered_customer_date < order_approved_at
          OR order_delivered_carrier_date < order_purchase_timestamp
        THEN 1
        ELSE 0
    END;

-- Creating the new column flagged row based on conditions
UPDATE orders
SET flagged_row = 
    CASE
        WHEN order_status = 'canceled'
                AND order_delivered_customer_date IS NOT NULL
            THEN 1
        WHEN order_status = 'delivered'
                AND order_approved_at IS NULL
            THEN 1
        WHEN order_status = 'delivered'
                AND order_delivered_carrier_date IS NULL
            THEN 1
        WHEN order_status = 'delivered'
                AND order_delivered_customer_date IS NULL
            THEN 1
        WHEN order_delivered_customer_date < order_delivered_carrier_date
            THEN 1
        WHEN order_delivered_customer_date < order_approved_at
            THEN 1
        WHEN order_delivered_carrier_date < order_approved_at
            THEN 1
        WHEN order_delivered_carrier_date < order_purchase_timestamp
            THEN 1
        ELSE 0
    END;

SELECT * FROM orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NULL

--Updating the column basis on the condition where order status is marked cancelled but order is shown delivered in the timestamp
UPDATE orders
SET flagged_row = 1
WHERE order_status = 'canceled'
  AND order_delivered_customer_date IS NOT NULL;

-- So there are 1410 rows which are marked flagged 
SELECT * FROM orders
WHERE flagged_row = 0


SELECT order_status FROM orders
WHERE flagged_row = 0
GROUP BY order_status

SELECT * FROM orders
WHERE order_status = 'canceled'


-------------------------------------------------------------------- Order Payments Discrepancies --------------------------------------------------------------------

SELECT * FROM order_payments

SELECT o.order_id, o.order_status, o.customer_id, p.payment_sequential, p.payment_type FROM orders o
LEFT JOIN order_payments p
ON o.order_id = p.order_id
WHERE p.payment_type IS NULL

SELECT * FROM order_payments
WHERE order_id = 'bfbd0f9bdef84302105ad712db648a6c'
-- One order is there which showed delivered but has no payment records

SELECT order_id, count(order_id) AS Times_Appeared FROM order_payments
GROUP BY order_id
having count(order_id) > 1
ORDER BY count(order_id) desc
-- Order ID is repeating in this table as order have paid many times probabily paid via a voucher.

SELECT * FROM order_payments
WHERE order_id = 'ccc1762fa4bea334f80983e3f3a933b6'
ORDER BY payment_sequential
-- From here we found out that every time u pay to a single order id the payment sequential increses by 1

SELECT payment_type FROM order_payments
GROUP BY payment_type
-- From this we know how many payment types are there.

SELECT payment_sequential, payment_installments FROM order_payments
Where payment_type = 'boleto'
GROUP BY payment_sequential, payment_installments
-- Here we found out that Boleto payment type is only present in payment sequential 1 and 2 And haave only 1 payment installments

SELECT payment_sequential, payment_installments FROM order_payments
Where payment_type = 'voucher'
GROUP BY payment_sequential, payment_installments
-- Here we found out that voucher payment is also done in only 1 installments.

SELECT * FROM order_payments
WHERE payment_type = 'debit_card'
-- 1529 Orders have paid through debit card AND offcourse paid in 1 installment.

SELECT payment_installments FROM order_payments
WHERE payment_type = 'debit_card'
GROUP BY payment_installments
-- From this we have figured out that if paid payment installment shows 1

SELECT * FROM order_payments
WHERE payment_type = 'not_defined'

SELECT * FROM orders
WHERE order_id IN ('4637ca194b6387e2d538dc89b124b0ee','00b1cb0320190ca0daa2c88b35206009','c8c528189310eaa44a745b8d9d26908b')
-- From this we have figure out that order payment have been cancelled or denied but one thing also showing payment installemt is 1 that means
-- payment happend. 

SELECT  * FROM order_payments
Where payment_installments <= 0
-- Here we found that installement is 0 whereas payment type is from a credit card 

SELECT * FROM order_payments
WHERE payment_value < 0
-- All payments are fine none of them have issues 

SELECT DISTINCT payment_sequential from order_payments
ORDER BY payment_sequential

SELECT * FROM order_payments
WHERE payment_sequential = 1
-- So as total of 1,03,886 payments are there in this table
-- And 99,360 where present where payment_sequential is 1

SELECT payment_type FROM order_payments
WHERE payment_sequential = 1
group by payment_type

SELECT * FROM order_payments
WHERE payment_sequential = 2

SELECT payment_type FROM order_payments
WHERE payment_sequential = 2
group by payment_type

SELECT payment_installments FROM order_payments
GROUP BY payment_installments
ORDER BY payment_installments

-----Cleaning

-- Created a new column flagged_row
ALTER TABLE order_payments
ADD flagged_row INT;

--
UPDATE order_payments
SET flagged_row = 
    CASE 
        WHEN payment_installments = 0
            THEN 1
        WHEN payment_type = 'not_defined'
            THEN 1
        ELSE 0
    END;

SELECT * FROM order_payments
WHERE flagged_row = 1
----------------------------------------------------------------- Products Discrepancies --------------------------------------------------------

SELECT
    SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS null_product_id,
    SUM(CASE WHEN product_category_name IS NULL THEN 1 ELSE 0 END) AS null_product_category_name,
    SUM(CASE WHEN product_name_lenght IS NULL THEN 1 ELSE 0 END) AS null_product_category_length,
    SUM(CASE WHEN product_description_lenght IS NULL THEN 1 ELSE 0 END) AS null_product_description_lenght,
    SUM(CASE WHEN product_photos_qty IS NULL THEN 1 ELSE 0 END) AS null_product_photos_qty,
    SUM(CASE WHEN product_weight_g IS NULL THEN 1 ELSE 0 END) AS null_product_weight_g,
    SUM(CASE WHEN product_length_cm IS NULL THEN 1 ELSE 0 END) AS null_product_length_cm,
    SUM(CASE WHEN product_height_cm IS NULL THEN 1 ELSE 0 END) AS null_product_height_cm,
    SUM(CASE WHEN product_width_cm IS NULL THEN 1 ELSE 0 END) AS null_product_width_cm
FROM products;
    -- Product table has 610 null values in product_category_name, 610 in product_name_length,610 in product_description_length
    -- 610 in product_photos_qty, 2 in product_weight_g, 2 in product_lenght_cm, 2 in product_height_cm
    -- and 2 in product_width_cm.

select * from order_items
WHERE product_id = '81781c0fed9fe1ad6e8c81fca1e1cb08'

SELECT * FROM product_category_name_translation;

SELECT * FROM products
WHERE product_weight_g <= 0
-- From this we found out that Product category cama_mesa_banho have weight 0 in gm which is suspecious.

SELECT * FROM products
WHERE product_category_name = 'cama_mesa_banho'
-- From this we found out that not every item in product category cama_mesa_banho have weight = 0.

SELECT * FROM products
WHERE product_category_name IS NULL
-- 610 Null values 

-- Adding new column name flagged_row
ALTER TABLE products
ADD flagged_row INT;

--Updating that column with conditions
UPDATE products
SET flagged_row = 
CASE
    WHEN product_category_name IS NULL
        THEN 1
    WHEN product_name_lenght IS NULL
        THEN 1
    WHEN product_description_lenght IS NULL
        THEN 1
    WHEN product_photos_qty IS NULL
        THEN 1
    WHEN product_weight_g IS NULL OR
         product_length_cm IS NULL OR
         product_height_cm IS NULL OR
         product_width_cm IS NULL
        THEN 1
    WHEN product_weight_g = 0
        THEN 1
    ELSE 0
END;

SELECT * FROM products

-------------------------------------------------- Translation of Products Category Name is not given ------------------------------------------------------------ 

SELECT * FROM product_category_name_translation

SELECT DISTINCT product_category_name FROM product_category_name_translation

SELECT DISTINCT product_category_name FROM products
--------------------------
SELECT p.product_category_name, pr.product_category_name_english FROM products p
LEFT JOIN product_category_name_translation pr
ON p.product_category_name = pr.product_category_name
WHERE pr.product_category_name_english is null
GROUP BY p.product_category_name, pr.product_category_name_english
--From this we have figured out that there are 74 Product Categories in Products table, whereas in Products Translation Table 
--there are 71 Product Categoris Name, From this we have figured out that 3 Categories have not been translated which is
--(NULL, pc_gamer, portateis_cozinha_e_preparadores_de_alimentos)

-- Cleaning
SELECT * FROM product_category_name_translation
WHERE product_category_name IN ( 'portateis_cozinha_e_preparadores_de_alimentos','pc_gamer')

--Inserting the translation which are absent before
INSERT INTO product_category_name_translation
    (product_category_name, product_category_name_english)
VALUES
    ('pc_gamer', 'gaming_pc'),
    ('portateis_cozinha_e_preparadores_de_alimentos',
     'small_kitchen_appliances_and_food_processors');
----------------------------------------------------------------- Seller Discrepancies--------------------------------------------------------
SELECT * FROM sellers

SELECT seller_city FROM sellers
GROUP BY seller_city

Select seller_id, COUNT(seller_id) as slr_count
from sellers 
Group by seller_id
having COUNT(seller_id) > 1 
---There is no duplicates of seller id hence every seller have his/her unique id

Select seller_zip_code_prefix 
from sellers
Where seller_zip_code_prefix < 0;
--There is no invaild seller_zip_code_prefix

SELECT seller_zip_code_prefix, count(seller_id) FROM sellers
GROUP BY seller_zip_code_prefix
HAVING count(seller_id) > 0
ORDER BY count(seller_id) DESC

-- AND hence, i don't find any discrepancies in Seller Table

------------------------------------------------------------------ Geo Location Discrepancies ------------------------------------------------------------

SELECT * FROM geolocation
ORDER BY geolocation_zip_code_prefix

SELECT * FROM geolocation

SELECT * FROM geolocation
WHERE geolocation_city = 'sao pedro da aldeia' and geolocation_zip_code_prefix = 28941

SELECT geolocation_city FROM geolocation
GROUP BY geolocation_city
ORDER BY geolocation_city

-- Checking exact duplicate geolocation records.
SELECT geolocation_zip_code_prefix, geolocation_lat,
       geolocation_lng, geolocation_city,
       geolocation_state, COUNT(*) AS cnt
FROM geolocation
GROUP BY geolocation_zip_code_prefix, geolocation_lat,
         geolocation_lng, geolocation_city,
         geolocation_state
HAVING COUNT(*) > 0
ORDER BY COUNT(*) DESC
---- Checking exact duplicate geolocation records across all columns.

--- So creating backup of this table
SELECT *
INTO geolocation_backup
FROM geolocation;

--- So here we removing the duplicates
WITH DuplicateRows AS (
    SELECT *,
        ROW_NUMBER() OVER (
            PARTITION BY
                geolocation_zip_code_prefix,
                geolocation_lat,
                geolocation_lng,
                geolocation_city,
                geolocation_state
            ORDER BY
                geolocation_zip_code_prefix
        ) AS rn
    FROM geolocation
)
DELETE FROM DuplicateRows
WHERE rn > 1;



------------------------------------------------------------------ Order Review Discrepancies -----------------------------------------------------
-- order reviews table--

SELECT * FROM order_reviews

SELECT
    SUM(CASE WHEN review_id IS NULL THEN 1 ELSE 0 END) AS null_review_id,
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS null_order_id,
    SUM(CASE WHEN review_score IS NULL THEN 1 ELSE 0 END) AS null_score,
    SUM(CASE WHEN review_comment_title IS NULL THEN 1 ELSE 0 END) AS null_comment_title,
    SUM(CASE WHEN review_comment_message IS NULL THEN 1 ELSE 0 END) AS null_comment,
    SUM(CASE WHEN review_creation_date IS NULL THEN 1 ELSE 0 END) AS null_creation_date,
    SUM(CASE WHEN review_answer_timestamp IS NULL THEN 1 ELSE 0 END) AS null_answer_date
FROM order_reviews;
    -- Order reviews table has 87,658 review_comment_title amd 58,256 review_comment_message.
 
-- Checking for blank review titles and messages.
SELECT
    SUM(CASE WHEN LTRIM(RTRIM(review_comment_title)) = '' THEN 1 ELSE 0 END) AS blank_titles,
    SUM(CASE WHEN LTRIM(RTRIM(review_comment_message)) = '' THEN 1 ELSE 0 END) AS blank_messages
FROM order_reviews;

Select review_comment_message 
from order_reviews
WHERE LTRIM(RTRIM(review_comment_message)) = '';

Select review_comment_title
from order_reviews
WHERE LTRIM(RTRIM(review_comment_title)) = '';
-- Here we found out that there are only emojis no textual feedback is written for 8 rows in review_titles and 18 rows in review_message.

SELECT DISTINCT review_score FROM order_reviews
-- Here we found out that there are 5 category of giving reviews.

SELECT * FROM order_reviews
WHERE review_answer_timestamp < review_creation_date

--Cleaning
-- What we did here is we fill the comment title with something as not every customer provide a review 
UPDATE order_reviews
SET
    review_comment_title =
        ISNULL(review_comment_title, 'No Title Provided'),
    review_comment_message =
        ISNULL(review_comment_message, 'No Comment Provided')
WHERE
    review_comment_title IS NULL
    OR review_comment_message IS NULL;
   
SELECT * FROM order_reviews

SELECT review_id , count(review_id) as a FROM order_reviews
GROUP BY review_id
ORDER BY a DESC

SELECT * FROM order_reviews
WHERE order_id = '03c939fd7fd3b38f8485a0f95798f1f6'
ORDER BY review_creation_date

SELECT
    review_id,
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS different_orders
FROM order_reviews
GROUP BY review_id
HAVING COUNT(*) > 1
ORDER BY total_records DESC;

SELECT *
FROM order_reviews
WHERE review_id = '08528f70f579f0c830189efc523d2182'
ORDER BY review_answer_timestamp DESC;

SELECT *
INTO order_reviews_backup
FROM order_reviews;

ALTER TABLE order_reviews
ADD flagged_row INT;

WITH RankedReviews AS (
    SELECT
        review_id,
        order_id,
        ROW_NUMBER() OVER (
            PARTITION BY review_id
            ORDER BY order_id
        ) AS rn
    FROM order_reviews
)
UPDATE R
SET flagged_row = 1
FROM order_reviews AS R
INNER JOIN RankedReviews AS RR
    ON R.review_id = RR.review_id
    AND R.order_id = RR.order_id
WHERE RR.rn > 1;

SELECT * FROM order_reviews
WHERE flagged_row = 1

UPDATE order_reviews
SET flagged_row = 0
WHERE flagged_row IS NULL;

SELECT * FROM order_reviews

SELECT
    flagged_row,
    COUNT(*) AS total_rows
FROM order_reviews
GROUP BY flagged_row;

SELECT
    review_id,
    order_id,
    flagged_row
FROM order_reviews
WHERE review_id = '08528f70f579f0c830189efc523d2182'
ORDER BY order_id;

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT review_id) AS unique_review_ids,
    COUNT(DISTINCT order_id) AS unique_order_ids
FROM order_reviews;

------------------------------------------------------- Order Items Discrepancies -----------------------------------------------------------

SELECT * FROM order_items
WHERE ORDER_ID = '8272b63d03f5f79c56e9e4120aec44ef'
    
SELECT * FROM order_items
WHERE order_item_id = 21

SELECT order_item_id FROM order_items
GROUP BY order_item_id
ORDER BY order_item_id 

SELECT order_id, order_item_id, count(*) FROM order_items
GROUP BY  order_id, order_item_id 
ORDER BY count(*) DESC

SELECT * FROM order_items
WHERE freight_value <= 0

SELECT * FROM order_payments
where order_id = '00404fa7a687c8c44ca69d42695aae73'

--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------DATA CLEANING----------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

SELECT SUM(payment_value) FROM order_payments
-- Checking all the cost and all on 1 order
SELECT * FROM orders
WHERE order_id = '00010242fe8c5a6d1ba2dd792cb16214'

SELECT * FROM order_payments
WHERE order_id = '00010242fe8c5a6d1ba2dd792cb16214'

SELECT * FROM order_items
WHERE order_id = '00010242fe8c5a6d1ba2dd792cb16214'

SELECT * FROM products
WHERE product_id = '4244733e06e7ecb4970a6e2683c13e61'

SELECT * FROM Customer
Where customer_id = '3ce436f183e68e07877b285a838db11a'

SELECT * FROM order_reviews
WHERE order_id = '00010242fe8c5a6d1ba2dd792cb16214'

SELECT * FROM sellers
WHERE seller_id = '48436dade18ac8b2bce089ec2a041202'

SELECT COUNT(DISTINCT product_id) FROM products

SELECT * FROM order_payments

SELECT DISTINCT payment_type FROM order_payments
WHERE flagged_row = 0

