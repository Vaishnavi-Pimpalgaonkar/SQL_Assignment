### Tips Assignmet
use cohhort130;
select*from tips;
#### Retrieve all records where the day is Sunday and the customer is a smoker.
select * from tips where day="sun" and smoker="Yes";

#### Display the records where the tip is greater than 5 and the total bill is less than 25.
select * from tips where tip >5 and total_bill <25;

#### Get all records where the customer is female and visited during Dinner time.
select * from tips where sex="Female" and time="Dinner";

#### Show all entries where the size of the group is greater than or equal to 4 and day = 'Sat'.
select * from tips where size>=4 and day="sat";


#### Retrieve the top 10 highest total bills using the ORDER BY and LIMIT clauses.
select * from tips order by total_bill desc limit 10;

### Display the 5 lowest tips given on Fridays using ORDER BY and LIMIT.
SELECT *FROM tips WHERE day = 'Fri'ORDER BY tip ASC LIMIT 5;
#### Fetch all rows where the tip is between 3 and 6 and the customer is not a smoker.
select* from tips where tip between 3 and 6 and smoker="No";

#### List the first 10 rows, then use OFFSET to display the next 10 rows (rows 11–20).
select * from tips limit 10 offset 10;
#### Retrieve all records where the total bill exceeds 40, order them by tip in descending order, and show only the top 5 results.
select * from tips where total_bill < 40 order by tip desc limit 5;
#### Get all records where the time is Lunch and the tip is greater than 20% of the total bill (use a calculated condition in the WHERE clause)
select * from tips where time="Lunch" and tip > (0.20 * total_bill);

#### Find the total number of records in the tips table.
SELECT COUNT(*) AS total_records FROM tips;
#### Calculate the total sum of tips given by all customers.
SELECT SUM(tip) AS total_tip_amount FROM tips;

#### Find the average total bill amount.
select avg(total_bill) AS total_bill from tips;
#### Determine the maximum tip and minimum tip from the dataset.
select max(tip) as max_tip, min(tip) as min_tip from tips;
#### Calculate the average tip given by male and female customers separately.
SELECT sex,AVG(tip) AS average_tip FROM tips GROUP BY sex;

#### Find the total number of smokers and non-smokers.
SELECT smoker,COUNT(*) AS total_customers FROM tips GROUP BY smoker;
#### Compute the average total bill per day (group by day).
SELECT day,AVG(total_bill) AS average_total_bill FROM tips GROUP BY day;
#### Find the total tip amount per day and sort the result in descending order of total tips.
SELECT 
    day,
    SUM(tip) AS total_tip_amount
FROM tips
GROUP BY day;
#### Determine the average tip percentage (tip / total\_bill \* 100) for each day.
SELECT 
    day,
    AVG((tip / total_bill) * 100) AS avg_tip_percentage
FROM tips
GROUP BY day;

#### Calculate the average party size for each day and time combination.
SELECT 
    day,
    time,
    AVG(size) AS average_party_size
FROM tips
GROUP BY day, time;









