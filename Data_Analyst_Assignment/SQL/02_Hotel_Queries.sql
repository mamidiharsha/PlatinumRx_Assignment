--Q1 For every user in the system, get the user_id and last booked room_no 
WITH ranked_bookings AS (
    SELECT
        b.user_id,
        b.room_no,
        b.booking_date,
        ROW_NUMBER() OVER (
            PARTITION BY b.user_id
            ORDER BY b.booking_date DESC
        ) AS rn
    FROM hotel.bookings b
)
SELECT
    u.user_id,
    rb.room_no AS last_booked_room_no
FROM hotel.users u
LEFT JOIN ranked_bookings rb
    ON u.user_id = rb.user_id
   AND rb.rn = 1
ORDER BY u.user_id;

--Q2 Get booking_id and total billing amount of every booking created in November, 2021
SELECT
    b.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM hotel.bookings b
JOIN hotel.booking_commercials bc
    ON b.booking_id = bc.booking_id
JOIN hotel.items i
    ON bc.item_id = i.item_id
WHERE b.booking_date >= '2021-11-01'
  AND b.booking_date < '2021-12-01'
GROUP BY b.booking_id
ORDER BY b.booking_id;  


--Q3 Get bill_id and bill amount of all the bills raised in October, 2021 having bill amount > 1000
SELECT
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM hotel.booking_commercials bc
JOIN hotel.items i
    ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-10-01'
  AND bc.bill_date < '2021-11-01'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000
ORDER BY bc.bill_id;  


--Q4 Determine the most ordered and least ordered item of each month of year 2021

WITH monthly_item_totals AS (
    SELECT
        YEAR(bc.bill_date) AS yr,
        MONTH(bc.bill_date) AS mn,
        bc.item_id,
        i.item_name,
        SUM(bc.item_quantity) AS total_quantity
    FROM hotel.booking_commercials bc
    JOIN hotel.items i
        ON bc.item_id = i.item_id
    WHERE bc.bill_date >= '2021-01-01'
      AND bc.bill_date < '2022-01-01'
    GROUP BY
        YEAR(bc.bill_date),
        MONTH(bc.bill_date),
        bc.item_id,
        i.item_name
),
ranked_items AS (
    SELECT
        yr,
        mn,
        item_id,
        item_name,
        total_quantity,
        RANK() OVER (
            PARTITION BY yr, mn
            ORDER BY total_quantity DESC
        ) AS most_rank,
        RANK() OVER (
            PARTITION BY yr, mn
            ORDER BY total_quantity ASC
        ) AS least_rank
    FROM monthly_item_totals
)
SELECT
    yr,
    mn,
    item_id,
    item_name,
    total_quantity,
    'MOST_ORDERED' AS item_type
FROM ranked_items
WHERE most_rank = 1

UNION ALL

SELECT
    yr,
    mn,
    item_id,
    item_name,
    total_quantity,
    'LEAST_ORDERED' AS item_type
FROM ranked_items
WHERE least_rank = 1
ORDER BY yr, mn, item_type;  

---Q5  Find the customers with the second highest bill value of each month of year 2021

WITH monthly_bill_values AS (
    SELECT
        YEAR(bc.bill_date) AS yr,
        MONTH(bc.bill_date) AS mn,
        bc.bill_id,
        b.user_id,
        u.name,
        SUM(bc.item_quantity * i.item_rate) AS bill_value
    FROM hotel.booking_commercials bc
JOIN hotel.bookings b
        ON bc.booking_id = b.booking_id
    JOIN hotel.users u
        ON b.user_id = u.user_id
    JOIN hotel.items i
        ON bc.item_id = i.item_id
    WHERE bc.bill_date >= '2021-01-01'
      AND bc.bill_date < '2022-01-01'
    GROUP BY
        YEAR(bc.bill_date),
        MONTH(bc.bill_date),
        bc.bill_id,
        b.user_id,
        u.name
),
ranked_bills AS (
    SELECT
        yr,
        mn,
        bill_id,
        user_id,
        name,
        bill_value,
        DENSE_RANK() OVER (
            PARTITION BY yr, mn
            ORDER BY bill_value DESC
        ) AS bill_rank
    FROM monthly_bill_values
)
SELECT
    yr,
    mn,
    user_id,
    name,
    bill_id,
    bill_value
FROM ranked_bills
WHERE bill_rank = 2
ORDER BY yr, mn, user_id;  
