# Mini Retail & Accounts Receivable (AR) Ledger Analysis

A beginner-friendly SQLite portfolio project built to practice introductory SQL on a realistic retail finance dataset. It answers five practical questions: who bills the most, how much cash was collected, which invoices are still open, which customers are over their credit limit, and how billings change by month.

> Synthetic data for learning and portfolio use. Amounts are in USD.

## Dataset snapshot

- **22 customers**, **25 invoices**, **20 payments**; invoices dated January–June 2025, with payments through July 15, 2025.
- Includes **5 unpaid invoices**, **7 partially paid invoices**, **13 fully paid invoices**, and **2 customers with no invoices**.
- Each invoice has at most one payment row, which keeps the join logic simple for a first project.
- **4 customers** exceed their credit limit when exposure is measured as outstanding AR (billed minus paid).

## Key findings

| Metric | Result |
|---|---:|
| Total billed | $186,900.00 |
| Cash collected | $104,500.00 |
| Outstanding AR | $82,400.00 |
| Collection rate | 55.9% |
| Customers over credit limit | 4 (total $5,700.00 over) |

- **Top 5 by total billed:** Vertex Digital Studio ($24,300), Harbor Fresh Foods ($18,400), Metro Medical Clinic ($18,400), Northstar Logistics ($17,800), Summit Office Supply ($15,700).
- **Largest credit-limit breach:** Summit Office Supply — $14,200 outstanding against a $12,000 limit ($2,200 over).
- **Peak billing month:** March 2025 — $41,100 across 5 invoices.

## Files

| File | Purpose |
|---|---|
| `customers.csv`, `invoices.csv`, `payments.csv` | Source data (one header row, UTF-8, comma-separated) |
| `schema.sql` | Creates the three tables with primary and foreign keys |
| `queries.sql` | Five beginner-level analysis queries |
| `finance_ar.db` | Verified SQLite database ready to open |

## Build `finance_ar.db` in DB Browser for SQLite

A verified `finance_ar.db` is included. To rebuild it yourself, delete or rename it first, then:

1. Open DB Browser for SQLite and click **New Database**. Save it as `finance_ar.db` inside `sql-ar-project`. If a **Create Table** wizard opens, cancel it.
2. Go to the **Execute SQL** tab, click **Open SQL file**, select `schema.sql`, click **Run**, then click **Write Changes** (Ctrl+S).
3. Go to the **Edit Pragmas** tab, tick **Foreign Keys**, and click **Save**.
4. Import parents before children: **File → Import → Table from CSV file…**
   - Select `customers.csv`. Set **Table name** to `customers`, keep **Column names in first line** checked, **Field separator** `,`, **Quote character** `"`, **Encoding** `UTF-8`, and **Trim fields** checked. Click **OK**. When asked *"There is already a table named 'customers'. Do you want to import the data into it?"*, click **Yes**.
   - Repeat for `invoices.csv` with table name `invoices`.
   - Repeat for `payments.csv` with table name `payments`.
5. Click **Write Changes** (Ctrl+S).
6. Verify in **Execute SQL**:

```sql
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL
SELECT 'invoices', COUNT(*) FROM invoices
UNION ALL
SELECT 'payments', COUNT(*) FROM payments;
```

Expected counts: `customers = 22`, `invoices = 25`, `payments = 20`. Then run `PRAGMA foreign_key_check;` — it should return no rows.

7. Open `queries.sql` in the **Execute SQL** tab, select one query at a time, and click **Run** to view each result.

## SQL skills practiced

- `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`
- `INNER JOIN` and `LEFT JOIN`
- `SUM`, `COUNT`, `GROUP BY`, `HAVING`
- `CASE` for simple labels
- `COALESCE` and `IS NULL` for missing payments
- `UNION ALL` to combine summary rows
- `ROUND` and `strftime()` for formatting numbers and dates

## Method notes

- **Credit limit test:** exposure is outstanding AR (total billed minus total paid), not lifetime billings.
- **Revenue:** counted as the billed invoice amount by `invoice_date`; cash collections are tracked separately.
- **Collection rate:** cash collected divided by total billed (104,500 / 186,900 = 55.9%).
- Each invoice has at most one payment row, and each payment is already linked to the invoice shown in `payments.csv`.

## LinkedIn Featured blurb

After earning introductory SQL certificates from Kaggle and HackerRank, I built a beginner SQLite portfolio project to apply the basics to a realistic retail finance dataset. The project uses 22 customers, 25 invoices, and 20 payments, with five queries covering top customers by billings, cash collected vs. total billed, unpaid and partially paid invoices, customers over their credit limit, and monthly revenue.

The ledger shows $186,900 billed, $104,500 collected (55.9%), $82,400 still outstanding, and four customers over their credit limit. Building it helped me practice joins, `GROUP BY`, `HAVING`, `CASE`, and basic date functions, and I also documented the DB Browser import steps so others can rebuild the database from the CSV files.

`#SQL #SQLite #LearningSQL #AccountsReceivable #DataAnalytics`
