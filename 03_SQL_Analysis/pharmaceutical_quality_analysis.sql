-- A. Basic data exploration

-- Q1. How many products are available in the product master?
SELECT COUNT(*) AS total_products
FROM product_master;

-- Q2. How many batches were manufactured?
SELECT COUNT(*) AS total_batches
FROM batch_details;

-- Q3. How many rejection records are available?
SELECT COUNT(*) AS total_rejection_records
FROM rejection_log;

-- Q4. How many quality inspections were conducted?
SELECT COUNT(*) AS total_inspections
FROM quality_inspection;

-- Q5. What are the different dosage forms available?
SELECT DISTINCT dosage_form
FROM product_master;

-- Q6. What are the different batch statuses?
SELECT DISTINCT batch_status
FROM batch_details;

-- Q7. What are the different defect categories recorded?
SELECT DISTINCT defect_category
FROM rejection_log;

-- Q8. What are the different inspection results?
SELECT DISTINCT inspection_result
FROM quality_inspection;

-- Q9. Display all available product details.
SELECT * FROM product_master;

-- Q10. Display the latest 10 manufactured batches.
SELECT *
FROM batch_details
ORDER BY batch_date DESC
LIMIT 10;



-- B. Batch Production Analysis

-- Q11. How many batches have Rejected status?
SELECT COUNT(*) AS rejected_batches
FROM batch_details
WHERE batch_status = 'Rejected';

-- Q12. Which batches have a planned production quantity greater than 10,000 units?
SELECT batch_id, product_id, planned_quantity
FROM batch_details
WHERE planned_quantity > 10000
ORDER BY planned_quantity DESC;

-- Q13. How many batches are there under each batch status?
select batch_status, 
		count(*) as Total_batches
from batch_details
group by batch_status;

-- Q14. What is the total planned quantity and actual filled quantity?
select
	sum(planned_quantity) as Total_planned_quantity,
	sum(actual_filled_quantity) as Total_actual_filled_quantity
from batch_details;

-- Q15. What is the batch-wise production yield percentage?
select batch_id,
	product_id,
    batch_date,
    round((good_quantity/planned_quantity)*100,2) as Total_yeild
from batch_details;

-- Q16. Which batches have actual filled quantity lower than planned quantity?
select batch_id,
	product_id,
    actual_filled_quantity,
    planned_quantity
from batch_details
where actual_filled_quantity < planned_quantity;

-- Q17. How many batches were manufactured for each product?
select 
	p.product_id,
    p.product_name,
    count(b.batch_id) as total_batch
from product_master p
inner join batch_details b
on p.product_id = b.product_id
group by p.product_id, p.product_name;

-- Q18. What is the total good quantity produced for each product?
select 
	p.product_id,
    p.product_name,
    sum(b.good_quantity) as total_good_quantity
from product_master p
inner join batch_details b
on p.product_id = b.product_id
group by p.product_id, p.product_name;

-- Q19. How much quantity was rejected under each inspection disposition?
SELECT
    inspection_disposition,
    SUM(rejected_quantity) AS total_rejected_quantity
FROM rejection_log
GROUP BY inspection_disposition;

-- Q20. Which defect categories have the highest rejected quantity?
select 
	defect_category,
    sum(rejected_quantity) as total_rejected_quantity
from rejection_log
group by defect_category
order by total_rejected_quantity desc;



-- C. Quality Inspection and Rejection Analysis

-- Q21. How many quality inspections were performed at each inspection stage?
select 
	inspection_stage,
    count(*) as total_Inspection
from quality_inspection
group by inspection_stage;


-- Q22. How many inspections resulted in Pass, Conditional Pass, and Fail?
select
    inspection_result,
    count(*) as total_Inspection
from quality_inspection
group by inspection_result;


-- Q23. How many failed inspections occurred for each inspection stage?
select 
	inspection_stage,
    count(*) as Total_inspection
from quality_inspection
where inspection_result = 'Fail'
group by inspection_stage;


-- Q24. Which batches had at least one failed quality inspection?
SELECT DISTINCT
    b.batch_id,
    b.batch_status
FROM batch_details b
JOIN quality_inspection q
    ON b.batch_id = q.batch_id
WHERE q.inspection_result = 'Fail';

-- Q25. What is the total number of defects found at each inspection stage?
select 
	inspection_stage,
    sum(defects_found) as Total_defects
from quality_inspection
group by inspection_stage;


-- Q26. Which batches have the highest number of defects found during inspection?
SELECT 
    batch_id, SUM(defects_found) AS Highest_defects
FROM
    quality_inspection
GROUP BY batch_id
ORDER BY highest_defects DESC;

-- Q27. Which equipment stages have the highest rejected quantity?
select batch_id,
	equipment_stage,
    sum(rejected_quantity) as Total_rejected_quantity
from rejection_log
group by equipment_stage, batch_id
order by Total_rejected_quantity desc;

-- Q28. What are the different defect categories found at each equipment stage?
select * from rejection_log;
select 
	equipment_stage,
    defect_category,
    count(*) as defect_record,
    sum(rejected_quantity) as total_rejected_quantity
from rejection_log
group by equipment_stage, defect_category
order by equipment_stage, total_rejected_quantity desc;

-- Q29. Which batches have the highest total rejected quantity?
select batch_id,
	sum(rejected_quantity) as total_rejected_quantity
from rejection_log
group by batch_id
order by total_rejected_quantity desc;


-- Q30. How many rejection records fall under each inspection disposition?
select
	inspection_disposition,
    count(*) as rejection_rocord,
	SUM(rejected_quantity) AS total_rejected_quantity
from rejection_log
group by inspection_disposition
order by total_rejected_quantity;



-- D. Product Performance and Batch Quality Analysis

-- Q31. Which products have the highest total rejected quantity?
select 
	p.product_id,
    p.product_name,
    b.batch_id,
    sum(r.rejected_quantity) as total_rejected_quantity
from product_master p
inner join batch_details b
on p.product_id = b.product_id
inner join rejection_log r
on b.batch_id = r.batch_id
group by p.product_id, p.product_name, b.batch_id
order by total_rejected_quantity desc;

-- Q32. What is the total number of quality inspections performed for each product?
select
	p.product_id,
    p.product_name,
    b.batch_id,
    count(q.inspection_id) as total_inspection
from product_master p
join batch_details b
on p.product_id = b.product_id
join quality_inspection q
on b.batch_id = q.batch_id
group by p.product_id, p.product_name, b.batch_id
order by total_inspection desc;

-- Q33. Which products have the highest number of failed quality inspections?
select
	p.product_id,
    p.product_name,
    count(q.inspection_result) as failed_inspection
from product_master p
join batch_details b
on p.product_id = b.product_id
join quality_inspection q
on b.batch_id = q.batch_id
where q.inspection_result = 'Fail'
group by p.product_id, p.product_name
order by failed_inspection desc;

-- Q34. What is the average production yield for each product?
	select
		p.product_id,
        p.product_name,
        round(avg((b.good_quantity/b.planned_quantity)*100),2) as average_production_yeild
	from product_master p
    join batch_details b
    on p.product_id = b.product_id
    group by p.product_id, p.product_name
    order by average_production_yeild desc;
    

-- Q35. Which products have the highest number of rejected batches?
select
	p.product_id,
	p.product_name,
	b.batch_id,
    count(b.batch_status) as Rejected_batches
from product_master p
join batch_details b
on p.product_id = b.product_id
where b.batch_status = 'Rejected'
group by p.product_id, p.product_name, b.batch_id
order by rejected_batches desc;

-- Q36. What is the total planned quantity, filled quantity, and good quantity for each product?
select
	p.product_id,
	p.product_name,
	sum(b.planned_quantity) as Total_planned_quantity,
    sum(b.actual_filled_quantity)  as Total_filled_quantity,
    sum(b.good_quantity) as Total_good_quantity
from product_master p
join batch_details b
on p.product_id = b.product_id
group by p.product_id, p.product_name
order by Total_planned_quantity, Total_filled_quantity, Total_good_quantity desc;

-- Q37. Which batches have more than one quality inspection?
SELECT
    batch_id,
    COUNT(inspection_id) AS total_inspections
FROM quality_inspection
GROUP BY batch_id
HAVING COUNT(inspection_id) > 1
ORDER BY total_inspections DESC;

-- Q38. Which batches have more than one rejection record?
SELECT
    batch_id,
    COUNT(rejection_id) AS rejection_records
FROM rejection_log
GROUP BY batch_id
HAVING COUNT(rejection_id) > 1
ORDER BY rejection_records DESC;

-- Q39. What is the average number of defects found per inspection stage?
SELECT
    inspection_stage,
    ROUND(AVG(defects_found), 2) AS average_defects
FROM quality_inspection
GROUP BY inspection_stage;

-- Q40. Which products have an average production yield below 95%?
select 
	p.product_id,
    p.product_name,
    round(avg((b.good_quantity/b.planned_quantity)*100),2) as average_yeild_percentage
from product_master p
join batch_details b
on p.product_id = b.product_id 
group by p.product_id, p.product_name
having average_yeild_percentage < 95
order by average_yeild_percentage desc;

