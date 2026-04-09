--1) Find the revenue we got from each sales channel in a given year
SELECT
    cs.sales_channel,
    SUM(cs.amount) AS total_revenue
FROM clinic.clinic_sales cs
WHERE YEAR(cs.datetime) = 2021
GROUP BY cs.sales_channel
ORDER BY total_revenue DESC;

--2) Find top 10 most valuable customers for a given year



SELECT TOP 10
    c.uid,
    c.name,
    SUM(cs.amount) AS total_revenue
FROM clinic.clinic_sales cs
JOIN clinic.customer c
    ON cs.uid = c.uid
WHERE YEAR(cs.datetime) = 2021
GROUP BY
    c.uid,
    c.name
ORDER BY total_revenue DESC, c.uid;  


-- 3) Find month wise revenue, expense, profit, status (profitable / not-profitable) for a given year


WITH monthly_revenue AS (
    SELECT
        MONTH(cs.datetime) AS month_no,
        SUM(cs.amount) AS revenue
    FROM clinic.clinic_sales cs
    WHERE YEAR(cs.datetime) = 2021
    GROUP BY MONTH(cs.datetime)
),
monthly_expense AS (
    SELECT
        MONTH(e.datetime) AS month_no,
        SUM(e.amount) AS expense
    FROM clinic.expenses e
    WHERE YEAR(e.datetime) = 2021
    GROUP BY MONTH(e.datetime)
),
all_months AS (
    SELECT month_no FROM monthly_revenue
    UNION
    SELECT month_no FROM monthly_expense
)
SELECT
    am.month_no,
    ISNULL(mr.revenue, 0) AS revenue,
    ISNULL(me.expense, 0) AS expense,
    ISNULL(mr.revenue, 0) - ISNULL(me.expense, 0) AS profit,
    CASE
        WHEN ISNULL(mr.revenue, 0) - ISNULL(me.expense, 0) > 0 THEN 'profitable'
        ELSE 'not-profitable'
    END AS status
FROM all_months am
LEFT JOIN monthly_revenue mr
    ON am.month_no = mr.month_no
LEFT JOIN monthly_expense me
    ON am.month_no = me.month_no
ORDER BY am.month_no;  


--  4) For each city find the most profitable clinic for a given month


WITH clinic_revenue AS (
    SELECT
        cs.cid,
        SUM(cs.amount) AS revenue
    FROM clinic.clinic_sales cs
    WHERE YEAR(cs.datetime) = 2021
      AND MONTH(cs.datetime) = 11
    GROUP BY cs.cid
),
clinic_expense AS (
    SELECT
        e.cid,
        SUM(e.amount) AS expense
    FROM clinic.expenses e
    WHERE YEAR(e.datetime) = 2021
      AND MONTH(e.datetime) = 11
    GROUP BY e.cid
),
clinic_profit AS (
    SELECT
        cl.city,
        cl.cid,
        cl.clinic_name,
        ISNULL(cr.revenue, 0) AS revenue,
        ISNULL(ce.expense, 0) AS expense,
        ISNULL(cr.revenue, 0) - ISNULL(ce.expense, 0) AS profit
    FROM clinic.clinics cl
    LEFT JOIN clinic_revenue cr
        ON cl.cid = cr.cid
    LEFT JOIN clinic_expense ce
        ON cl.cid = ce.cid
),
ranked_clinics AS (
    SELECT
        city,
        cid,
        clinic_name,
        revenue,
        expense,
        profit,
        DENSE_RANK() OVER (
            PARTITION BY city
            ORDER BY profit DESC
        ) AS rnk
    FROM clinic_profit
)
SELECT
    city,
    cid,
    clinic_name,
    revenue,
    expense,
    profit
FROM ranked_clinics
WHERE rnk = 1
ORDER BY city, cid;  


--5) For each state find the second least profitable clinic for a given month



WITH clinic_revenue AS (
    SELECT
        cs.cid,
        SUM(cs.amount) AS revenue
    FROM clinic.clinic_sales cs
    WHERE YEAR(cs.datetime) = 2021
      AND MONTH(cs.datetime) = 11
    GROUP BY cs.cid
),
clinic_expense AS (
    SELECT
        e.cid,
        SUM(e.amount) AS expense
    FROM clinic.expenses e
    WHERE YEAR(e.datetime) = 2021
      AND MONTH(e.datetime) = 11
    GROUP BY e.cid
),
clinic_profit AS (
    SELECT
        cl.state,
        cl.cid,
        cl.clinic_name,
        ISNULL(cr.revenue, 0) AS revenue,
        ISNULL(ce.expense, 0) AS expense,
        ISNULL(cr.revenue, 0) - ISNULL(ce.expense, 0) AS profit
    FROM clinic.clinics cl
    LEFT JOIN clinic_revenue cr
        ON cl.cid = cr.cid
    LEFT JOIN clinic_expense ce
        ON cl.cid = ce.cid
),
ranked_clinics AS (
    SELECT
        state,
        cid,
        clinic_name,
        revenue,
        expense,
        profit,
        DENSE_RANK() OVER (
            PARTITION BY state
            ORDER BY profit ASC
        ) AS rnk
    FROM clinic_profit
)
SELECT
    state,
    cid,
    clinic_name,
    revenue,
    expense,
    profit
FROM ranked_clinics
WHERE rnk = 2
ORDER BY state, cid;  