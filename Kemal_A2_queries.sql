#q1 information on all Vendors that do or do not have a phone listed
use ap;
select vendor_name, 
       vendor_address1,  
       CASE 
			WHEN vendor_address2 IS NULL THEN 'N/A' 
			ELSE vendor_address2 
       END AS vendor_address2,  
       CONCAT(vendor_city, ', ', vendor_state, ' ', vendor_zip_code) as vendor_location,  
       CONCAT(vendor_contact_first_name, ' ', vendor_contact_last_name) as vendor_contact,  
       CASE 
           WHEN vendor_phone IS NULL THEN 'N/A' 
           ELSE vendor_phone 
       END AS vendor_phone,  
       default_terms_id  
FROM vendors  
ORDER BY vendor_name;  


#q2 Information on Items ordered that shipped with seven days
use om;
select
    c.customer_id, 
    CONCAT(c.customer_first_name, ' ', c.customer_last_name) AS customer_name, 
    o.order_id, o.order_date, o.shipped_date, 
    i.item_id, i.title AS item_title
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_details od ON o.order_id = od.order_id
JOIN items i ON od.item_id = i.item_id
WHERE DATEDIFF(o.shipped_date, o.order_date) BETWEEN 0 AND 7
ORDER BY c.customer_id, o.order_date;





























