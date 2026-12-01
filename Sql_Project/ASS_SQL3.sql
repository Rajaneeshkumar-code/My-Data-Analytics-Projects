--Q1. Customers needing KYC follow-up 

SELECT
    customer_id,
    full_name,
    city,
    kyc_status,
    joined_date
FROM `bank_solo.customers`
WHERE kyc_status IN ('Pending', 'Expired')  # multiple 'OR' i  have used 'IN' operator.
  AND joined_date >= '2020-01-01'
  AND city IN ('Mumbai', 'Delhi')
ORDER BY joined_date ASC,
         customer_id ASC;

--Q2. Net flow by channel in 2025
SELECT 
  channel, 
  COUNT(*) AS txns, 
  ROUND(SUM(IF(txn_type = 'Credit', amount, 0)), 2) AS total_credits, 
  ROUND(SUM(IF(txn_type = 'Debit',  amount, 0)), 2) AS total_debits, 
  ROUND(SUM(IF(txn_type = 'Credit', amount, -amount)), 2) AS net_flow 
FROM `bank_solo.transactions` 
WHERE txn_date BETWEEN DATE '2025-01-01' AND DATE '2025-12-31' 
GROUP BY channel 
ORDER BY net_flow DESC; 

--Q3. Account status matrix 
 select account_type ,
 countif(status = 'Active') as active,
 countif(status = 'Dormant') as dormant,
 countif(status = 'Closed')  as closed,
 count(*) as total  from  `bank_solo.accounts` 
 group by account_type 
 ORDER BY total DESC;

-- Q4. Customers with no account

SELECT
    c.customer_id,
    c.full_name,
    c.joined_date
FROM `bank_solo.customers` c
LEFT JOIN `bank_solo.accounts` as a
    ON c.customer_id = a.customer_id
WHERE a.customer_id IS NULL
ORDER BY c.joined_date DESC,
         c.customer_id ASC;

--  Q5. Customers who never referred anyone (the NOT IN trap)
  
--A colleague wrote this query to count customers who never referred anyone. It returns no rows, but the team knows 
--many such customers exist. 

--SELECT city, COUNT(*) FROM bank_solo.customers WHERE customer_id NOT IN (SELECT referred_by FROM 
--bank_solo.customers) GROUP BY city; 

--Task. Explain in a SQL comment why the query returns nothing, then write a correct query. Return city and 
--never_referred (the number of customers who never referred anyone), largest first, ties by city.    '''

---ANS
-- The query returns no rows because the subquery
-- (SELECT referred_by FROM bank_solo.customers)
-- contains NULL values. When NULL appears in a NOT IN list,
-- comparisons such as customer_id NOT IN (...) evaluate to
-- UNKNOWN for every row, so no rows satisfy the WHERE clause.
-- Use NOT EXISTS (or exclude NULLs from the subquery) instead.

SELECT
    city,
    COUNT(*) AS never_referred
FROM bank_solo.customers
WHERE customer_id NOT IN (
    SELECT referred_by
    FROM bank_solo.customers
    WHERE referred_by IS NOT NULL
)
GROUP BY city
ORDER BY never_referred DESC,
         city ASC;


-- Q6. Customer value without double counting   
WITH txn_summary AS ( SELECT  a.customer_id,
        ROUND( SUM(CASE WHEN t.txn_type = 'Credit' THEN t.amount
             WHEN t.txn_type = 'Debit'  THEN -t.amount
                    ELSE 0 END), 2) AS net_flow_2025
    FROM `bank_solo.accounts`  a
    JOIN `bank_solo.transactions` t
        ON a.account_id = t.account_id
    WHERE t.txn_date >= '2025-01-01'
      AND t.txn_date < '2026-01-01'
    GROUP BY a.customer_id),
loan_summary AS (
    SELECT customer_id,SUM(principal) AS active_loan_principal
    FROM `bank_solo.loans` WHERE status = 'Active' GROUP BY customer_id
)
SELECT c.customer_id, c.full_name,
    COALESCE(ts.net_flow_2025, 0) AS net_flow_2025,
    COALESCE(ls.active_loan_principal, 0) AS active_loan_principal
FROM `bank_solo.customers` c LEFT JOIN txn_summary ts
    ON c.customer_id = ts.customer_id  LEFT JOIN loan_summary ls
    ON c.customer_id = ls.customer_id
ORDER BY net_flow_2025 DESC, c.customer_id ASC
LIMIT 10;

-- Q7. Top spending category each month

WITH category_spend AS (
    SELECT  DATE_TRUNC(txn_date, MONTH) AS month,
        COALESCE(merchant_category, 'Uncategorised') AS merchant_category,
        SUM(amount) AS spend FROM `bank_solo.transactions`
    WHERE txn_type = 'Debit' AND txn_date >= '2025-01-01'
      AND txn_date < '2026-01-01' GROUP BY 1, 2
),
month_totals AS (
    SELECT  month, SUM(spend) AS month_spend
    FROM category_spend
    GROUP BY month
),
ranked_categories AS (SELECT
   cs.month,cs.merchant_category,cs.spend,mt.month_spend,
        ROW_NUMBER() OVER (PARTITION BY cs.month
            ORDER BY cs.spend DESC, cs.merchant_category
        ) AS rn
    FROM category_spend cs JOIN month_totals mt
        ON cs.month = mt.month
)
SELECT month,merchant_category,ROUND(spend, 2) AS spend,
    ROUND(100.0 * spend / month_spend, 1) AS pct_of_month
FROM ranked_categories WHERE rn = 1
ORDER BY month;

-- Q8. Late or missed loan payments by loan type

SELECT l.loan_type, COUNT(*) AS payments_due,
    SUM( CASE WHEN p.paid_date IS NULL OR p.paid_date > DATE_ADD(p.due_date, INTERVAL 7 DAY)
            THEN 1 ELSE 0
        END) AS late_or_missed,
    ROUND(100.0 * SUM(CASE WHEN p.paid_date IS NULL OR p.paid_date > DATE_ADD(p.due_date, INTERVAL 7 DAY) THEN 1 ELSE 0 END) / COUNT(*),1) AS late_pct
FROM `bank_solo.loans` l
JOIN `bank_solo.loan_payments` p
    ON l.loan_id = p.loan_id   WHERE p.due_date <= '2025-12-31'
GROUP BY l.loan_type ORDER BY late_pct DESC,l.loan_type;
--Q9. Customers at risk: repeated late payments

WITH `bank_solo.late_payments` AS (
    SELECT l.customer_id,p.loan_id, COUNT(*) AS late_payment_count
    FROM `bank_solo.loan_payments` p JOIN `bank_solo.loans` l ON p.loan_id = l.loan_id
    WHERE p.due_date >= '2025-01-01' AND p.due_date < '2026-01-01'
      AND (p.paid_date IS NULL OR p.paid_date > DATE_ADD(p.due_date, INTERVAL 7 DAY)
          )  GROUP BY l.customer_id, p.loan_id
),
customer_lates AS (SELECT
        customer_id,SUM(late_payment_count) AS late_payments,
        COUNT(DISTINCT loan_id) AS loans_affected
    FROM `bank_solo.late_payments` GROUP BY customer_id
),
defaulted_flag AS ( SELECT l.customer_id, CASE WHEN MAX(CASE  WHEN l.status = 'Defaulted' THEN 1
                    ELSE 0 END ) = 1 THEN 'Yes' ELSE 'No'
        END AS has_defaulted_loan
    FROM `bank_solo.loans` l  JOIN `bank_solo.loan_payments` p  ON l.loan_id = p.loan_id
    WHERE p.due_date >= '2025-01-01' AND p.due_date < '2026-01-01'
    GROUP BY l.customer_id
)
SELECT c.customer_id,c.full_name,cl.late_payments,cl.loans_affected,
    df.has_defaulted_loan FROM customer_lates cl
JOIN `bank_solo.customers` c
    ON cl.customer_id = c.customer_id
LEFT JOIN defaulted_flag df
    ON cl.customer_id = df.customer_id
WHERE cl.late_payments >= 3 ORDER BY cl.late_payments DESC, c.customer_id ASC;

-- Q10. Month-over-month change in spending

WITH monthly_debits AS (
    SELECT  DATE_TRUNC(txn_date, MONTH) AS month,
        ROUND(SUM(amount), 2) AS debit_total
    FROM `bank_solo.transactions`
    WHERE txn_type = 'Debit'
      AND txn_date >= '2024-01-01'
      AND txn_date < '2026-01-01'
    GROUP BY 1
),
mom_calc AS (SELECT month, debit_total,
        LAG(debit_total) OVER (ORDER BY month) AS prev_month_total
    FROM monthly_debits)

SELECT  month,debit_total, ROUND(
        100 * (debit_total - prev_month_total) / prev_month_total,
        1) AS mom_pct,
    CASE  WHEN prev_month_total IS NULL THEN 'n/a'
        WHEN ROUND(100 * (debit_total - prev_month_total) / prev_month_total,
                 1 ) < -15
             THEN 'Drop over 15%' ELSE 'OK'
    END AS flag
FROM mom_calc
ORDER BY month;

-- Q11. Two largest debits for busy active accounts
WITH busy_accounts AS (
    SELECT  a.account_id FROM `bank_solo.accounts` a
    JOIN `bank_solo.transactions` t
        ON a.account_id = t.account_id
    WHERE a.status = 'Active' AND t.txn_date >= '2025-01-01'
      AND t.txn_date < '2026-01-01' GROUP BY a.account_id
    HAVING COUNT(*) >= 10
),
ranked_debits AS (SELECT  t.account_id, t.txn_id, t.txn_date, t.amount,
        ROW_NUMBER() OVER (PARTITION BY t.account_id
            ORDER BY t.amount DESC, t.txn_id ASC
        ) AS debit_rank
    FROM `bank_solo.transactions` t
    JOIN busy_accounts ba
        ON t.account_id = ba.account_id
    WHERE t.txn_type = 'Debit' AND t.txn_date >= '2025-01-01'
      AND t.txn_date < '2026-01-01'
)
SELECT account_id, debit_rank, txn_id, txn_date,  amount
FROM ranked_debits WHERE debit_rank <= 2
ORDER BY account_id, debit_rank;

-- Q12. Active accounts gone quiet

WITH last_transactions AS (SELECT account_id,
        MAX(txn_date) AS last_txn_date
    FROM `bank_solo.transactions` GROUP BY account_id
)
SELECT  a.account_id, c.full_name, lt.last_txn_date,
    CASE   WHEN lt.last_txn_date IS NULL THEN NULL
        ELSE DATE_DIFF(DATE '2025-12-31', lt.last_txn_date, DAY)
    END AS days_inactive
FROM `bank_solo.accounts` a
JOIN `bank_solo.customers` c
    ON a.customer_id = c.customer_id
LEFT JOIN last_transactions lt
    ON a.account_id = lt.account_id
WHERE a.status = 'Active'
  AND (lt.last_txn_date < DATE '2025-10-02'
        OR lt.last_txn_date IS NULL)
ORDER BY
    CASE WHEN lt.last_txn_date IS NULL THEN 1
        ELSE 0 END,
    lt.last_txn_date ASC,
    a.account_id ASC;



-- Q13. When did an account first go negative?

WITH running_balances AS (
    SELECT t.account_id, t.txn_id, t.txn_date,
        SUM(CASE WHEN t.txn_type = 'Credit' THEN t.amount
                WHEN t.txn_type = 'Debit'  THEN -t.amount
                ELSE 0
            END
        ) OVER (PARTITION BY t.account_id
            ORDER BY t.txn_date, t.txn_id
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) AS running_balance
    FROM `bank_solo.transactions` t
),
negative_events AS (
    SELECT  account_id, txn_date,txn_id,
        ROUND(running_balance, 2) AS balance_at_that_point,
        ROW_NUMBER() OVER (PARTITION BY account_id
            ORDER BY txn_date, txn_id
        ) AS rn
    FROM running_balances WHERE running_balance < 0
)
SELECT account_id, txn_date AS first_negative_date,
    txn_id AS first_negative_txn_id,balance_at_that_point
FROM negative_events WHERE rn = 1
ORDER BY first_negative_date, account_id  LIMIT 10;

--Q14. Review an AI-written query and prove the total ties

/*
Problems with the AI-generated query:

1. It does not restrict transactions to Credits, so it includes Debits.
   The requirement is to show total deposits (credits) only.

2. It uses INNER JOINs from branches -> accounts -> transactions.
   Accounts without a branch_id are excluded, but the requirement
   explicitly asks for an 'Unassigned' row.

3. GROUP BY branch_name can incorrectly merge different branches if
   two branches share the same name. Grouping should be based on the
   branch identifier (or branch_id + branch_name).

4. SUM(amount) may return more than deposits because non-credit
   transactions are included.

5. Starting from branches omits unassigned accounts entirely because
   such accounts have no matching branch row.
*/

-- output1
SELECT COALESCE(b.branch_name, 'Unassigned') AS branch_name,
    ROUND(SUM(t.amount), 2) AS deposits_2025
FROM bank_solo.transactions t
JOIN bank_solo.accounts a
    ON t.account_id = a.account_id
LEFT JOIN bank_solo.branches b
    ON a.branch_id = b.branch_id
WHERE t.txn_type = 'Credit'
  AND t.txn_date >= DATE '2025-01-01'
  AND t.txn_date < DATE '2026-01-01'
GROUP BY COALESCE(b.branch_name, 'Unassigned')
ORDER BY deposits_2025 DESC;

--output 2

WITH branch_totals AS (SELECT COALESCE(b.branch_name, 'Unassigned') AS branch_name,
        SUM(t.amount) AS deposits_2025
    FROM bank_solo.transactions t    JOIN bank_solo.accounts a
        ON t.account_id = a.account_id
    LEFT JOIN bank_solo.branches b
        ON a.branch_id = b.branch_id
    WHERE t.txn_type = 'Credit' AND t.txn_date >= DATE '2025-01-01'
      AND t.txn_date < DATE '2026-01-01' GROUP BY COALESCE(b.branch_name, 'Unassigned')
)
 
SELECT ROUND((SELECT SUM(deposits_2025)  FROM branch_totals), 2) AS branch_sum,
    ROUND((SELECT SUM(amount)  FROM bank_solo.transactions
           WHERE txn_type = 'Credit' AND txn_date >= DATE '2025-01-01'
             AND txn_date < DATE '2026-01-01'), 2) AS bank_total,
    ROUND((SELECT SUM(deposits_2025)
         FROM branch_totals)
        - (SELECT SUM(amount)
         FROM bank_solo.transactions
         WHERE txn_type = 'Credit' AND txn_date >= DATE '2025-01-01'
           AND txn_date < DATE '2026-01-01'),
        2
    ) AS difference;