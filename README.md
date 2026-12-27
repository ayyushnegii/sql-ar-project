# Mini Retail & Accounts Receivable (AR) Ledger Analysis

I'm learning SQL and built this project to practise it. I have finished the introductory Kaggle and HackerRank SQL courses, and I wanted to try something that felt closer to a real finance task than another set of practice questions.

The idea is simple: a small shop gives credit to customers, sends invoices, and records payments. I put that into a SQLite database and wrote five queries to look at the numbers.

All data in this project is made up. Amounts are in Indian rupees (INR).

## The data

There are three tables:

- `customers`: 22 customers, with their region and credit limit
- `invoices`: 25 invoices dated between January and June 2025
- `payments`: 20 payments, up to 15 July 2025

Some invoices are fully paid, some are partly paid, and five have no payment at all. I made sure each invoice has no more than one payment row. Real shops can have split payments, but keeping one payment per invoice makes the joins easier to follow while I'm still learning.

## What I found

This is the summary after running the queries:

| What | Figure |
|---|---:|
| Total billed | ₹186,900.00 |
| Cash collected | ₹104,500.00 |
| Still owed | ₹82,400.00 |
| Collection rate | 55.9% |
| Customers over their credit limit | 4 |

A few details behind those numbers:

- Vertex Digital Studio billed the most (₹24,300). Harbor Fresh Foods and Metro Medical Clinic came next, both at ₹18,400.
- The four customers over their limit are Summit Office Supply, Northstar Logistics, Vertex Digital Studio, and Harbor Fresh Foods. Together they are ₹5,700 over. Summit is over by the most: it owes ₹14,200 against a ₹12,000 limit.
- March 2025 was the highest billing month, with ₹41,100 across 5 invoices.
- We collected 55.9% of what we billed. That is ₹104,500 out of ₹186,900, leaving ₹82,400 unpaid.

The credit limit query compares what each customer still owes with their limit, not what they have been billed in total. I think that is the right way to look at it. A customer can have big invoices and still be within their limit if they pay on time.

## Files

- `customers.csv`, `invoices.csv`, `payments.csv`: the made-up data
- `schema.sql`: creates the tables and the links between them
- `queries.sql`: the five queries
- `finance_ar.db`: the SQLite database, already built and checked
- `README.md`: this file

## Opening the project

Open `finance_ar.db` in DB Browser for SQLite. Go to the **Execute SQL** tab, open `queries.sql`, select one query at a time, and click **Run**. The result shows up underneath. You can also use **Browse Data** to look at the tables directly.

## Rebuilding finance_ar.db from the CSV files

`finance_ar.db` is already in the repo, so you do not need to do this unless you want to practise the import. If you do rebuild it, delete or rename the included database first.

1. Open DB Browser for SQLite and click **New Database**. Save it as `finance_ar.db` in this folder. If a **Create Table** window opens, close it.
2. Go to **Execute SQL**, open `schema.sql`, click **Run**, then click **Write Changes**.
3. Go to **Edit Pragmas**, tick **Foreign Keys**, and click **Save**.
4. Import the files in this order: `customers.csv`, then `invoices.csv`, then `payments.csv`. For each one, go to **File > Import > Table from CSV file**.
   Use the same name as the file for the table name. Keep **Column names in first line** ticked. The separator is a comma, the quote character is `"`, encoding is UTF-8, and **Trim fields** is ticked. Click **OK**.
   DB Browser will ask if you want to import into the existing table, because `schema.sql` already created it. Click **Yes**.
5. Click **Write Changes**.
6. Run this to check the row counts:

```sql
SELECT 'customers' AS table_name, COUNT(*) AS row_count FROM customers
UNION ALL
SELECT 'invoices', COUNT(*) FROM invoices
UNION ALL
SELECT 'payments', COUNT(*) FROM payments;
```

You should get 22 customers, 25 invoices, and 20 payments. Run `PRAGMA foreign_key_check;` as well. It should return no rows.

7. Open `queries.sql` and run the queries.

## What I practised

I used `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`, `JOIN`, `LEFT JOIN`, `GROUP BY`, `HAVING`, `CASE`, `COALESCE`, `UNION ALL`, `ROUND`, and `strftime()`.

Two things stuck with me. The first is `LEFT JOIN`. Unpaid invoices have no payment row, so a normal `JOIN` quietly drops them. You need `LEFT JOIN` and a check for `NULL` to keep them. The second is `HAVING`. `WHERE` filters rows before grouping, but `HAVING` filters the groups after `SUM` has run. I had to keep reminding myself of that.

If something looks wrong, feel free to open an issue.
