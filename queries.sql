SELECT
    c.customer_id,
    c.name,
    ROUND(SUM(i.amount), 2) AS total_billed
FROM customers AS c
JOIN invoices AS i
    ON i.customer_id = c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY total_billed DESC, c.name ASC
LIMIT 5;

SELECT
    'Total Billed' AS metric,
    ROUND(SUM(amount), 2) AS total
FROM invoices
UNION ALL
SELECT
    'Cash Collected' AS metric,
    ROUND(SUM(amount_paid), 2) AS total
FROM payments;

SELECT
    i.invoice_id,
    c.name AS customer_name,
    i.invoice_date,
    i.due_date,
    ROUND(i.amount, 2) AS invoice_amount,
    ROUND(COALESCE(p.amount_paid, 0), 2) AS amount_paid,
    ROUND(i.amount - COALESCE(p.amount_paid, 0), 2) AS outstanding_amount,
    CASE
        WHEN p.amount_paid IS NULL THEN 'Unpaid'
        ELSE 'Partially Paid'
    END AS payment_status
FROM invoices AS i
JOIN customers AS c
    ON c.customer_id = i.customer_id
LEFT JOIN payments AS p
    ON p.invoice_id = i.invoice_id
WHERE p.amount_paid IS NULL
   OR p.amount_paid < i.amount
ORDER BY i.due_date ASC, i.invoice_id ASC;

SELECT
    c.customer_id,
    c.name,
    ROUND(c.credit_limit, 2) AS credit_limit,
    ROUND(COALESCE(SUM(i.amount), 0), 2) AS total_billed,
    ROUND(COALESCE(SUM(p.amount_paid), 0), 2) AS total_paid,
    ROUND(COALESCE(SUM(i.amount), 0) - COALESCE(SUM(p.amount_paid), 0), 2) AS outstanding_balance,
    ROUND(COALESCE(SUM(i.amount), 0) - COALESCE(SUM(p.amount_paid), 0) - c.credit_limit, 2) AS amount_over_limit
FROM customers AS c
LEFT JOIN invoices AS i
    ON i.customer_id = c.customer_id
LEFT JOIN payments AS p
    ON p.invoice_id = i.invoice_id
GROUP BY c.customer_id, c.name, c.credit_limit
HAVING COALESCE(SUM(i.amount), 0) - COALESCE(SUM(p.amount_paid), 0) > c.credit_limit
ORDER BY amount_over_limit DESC, c.name ASC;

SELECT
    strftime('%Y-%m', invoice_date) AS invoice_month,
    COUNT(*) AS invoice_count,
    ROUND(SUM(amount), 2) AS total_billed
FROM invoices
GROUP BY strftime('%Y-%m', invoice_date)
ORDER BY invoice_month ASC;
