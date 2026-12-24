# Spec 02: Data Understanding

## Goal
Find out whether the imported data can support the KPIs in `README.md`, and list every problem that needs a cleaning rule. This phase finds problems. It does not fix them.

## Input
- The nine tables from `sql/01_create_tables.sql`
- Row counts from `sql/02_import_check.sql`
- The original Kaggle CSV files, for comparison
- KPI definitions and scope from `README.md`

## Output
- `sql/03_data_quality_checks.sql`: one commented query per check, written by Mat
- The results table at the end of this spec: check ID, result, % of rows affected, decision

## Grain
Confirm each expected grain. Do not assume it.

| Table | Expected: one row per | Primary key now |
|---|---|---|
| orders | order_id | Yes |
| customers | customer_id | Yes |
| sellers | seller_id | Yes |
| products | product_id | Yes |
| order_items | order_id + order_item_id | No |
| order_payment | order_id + payment_sequential | No |
| order_review | review_id + order_id | No |
| product_category_name_translation | product_category_name | No |
| geolocation | No unique key expected | No |

## Rules
1. Do not update or delete raw data.
2. Report each problem as a count and a % of rows.
3. Run C1–C3 on the full tables. Run C4–C8 on the full tables and on the README scope.
4. Compare late delivery by date, not time, as the README defines it.
5. Record only results that came from a query.

## Steps

| ID | Check | Why it matters |
|---|---|---|
| C1 | Table row counts match the CSV record counts | Missing rows bias every KPI |
| C2 | Each expected key is unique and not NULL | Duplicates inflate counts after joins |
| C3 | Every ID has a match in its parent table | Broken links drop rows in joins |
| C4 | Orders by status, and delivered orders with no delivery date | Defines which orders are in scope |
| C5 | Date range, missing estimated dates, and impossible order (e.g. delivered before purchase) | Affects late rate and delivery days |
| C6 | Orders with zero, one or several reviews, and scores outside 1–5 | Affects bad review rate |
| C7 | Orders with several sellers or several categories | One late order could count more than once |
| C8 | Missing or untranslated product categories, and missing states | Affects the breakdowns |

## Checks (done when)
- [ ] C1–C8 each have a query and a recorded result
- [ ] Every table's grain is confirmed or corrected
- [ ] The number of in-scope orders is known, with a count for each exclusion reason
- [ ] Every open decision has an answer and a reason

## Open decisions (Mat)
1. If an order has several reviews, which score counts?
2. Are orders with no review kept for late delivery rate?
3. How are orders with impossible dates handled?
4. If an order has several sellers or categories, which one gets the late delivery?
5. Does "state" mean the customer's state, the seller's state, or both?
6. How are missing or untranslated categories labelled?

## Results

| Check | Result | % of rows affected | Decision |
|---|---|---|---|
| C1 | | | |
| C2 | | | |
| C3 | | | |
| C4 | | | |
| C5 | | | |
| C6 | | | |
| C7 | | | |
| C8 | | | |
