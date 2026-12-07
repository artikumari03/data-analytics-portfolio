# Market Analysis: Customer Purchasing Behaviour (SQL)

**Client project CDACL-006 (DataMites)** · **Tools:** MySQL 5.7, MySQL Workbench

## Business problem
An online grocery business wants to understand how customers shop and which products perform best. The goal is to turn that into marketing and customer-satisfaction actions.

## Dataset
The `project_orders` database is Instacart-style grocery data with five related tables:

| Table | Rows |
| --- | --- |
| orders | 1,048,575 |
| order_products_train | 1,048,575 |
| products | 49,355 |
| aisles | 134 |
| departments | 21 |

## Approach
1. **Profiled data quality first** (`DQ_data_quality_checks.sql`). Found that:
   - only 30,252 of 99,574 order-item orders match the orders table
   - both large tables stop at exactly 1,048,575 rows (Excel's limit), so they were probably truncated when loaded
   - first orders store a 0-day gap instead of NULL
2. **Answered 20 business questions** with MySQL. Each has its own `.sql` file and an exported CSV of its output.
3. **Joined order items** to products, aisles, departments and orders. On MySQL 5.7, which has no window functions, I used a join to each department's maximum to find its top product.
4. **Turned the findings into recommendations** in a stakeholder presentation.

## Key findings
- **63,100 customers** place 10.53 items per order and return every **15.4 days** on average (median 14.9).
- **Peak demand:** orders cluster between 9 a.m. and 5 p.m. (65% of orders), and days 0 and 1 carry **34.7%** of the week's orders.
- **Produce sells most:** all top 10 products are fruit and vegetables, led by bananas (14,136 orders).
- **Loyalty comes from staples:** 59.9% of items are reorders. Milk has the highest aisle reorder rate (79.2%), and 8 of the top 10 reordered products are milk.
- **Baskets are small:** 60% of orders have 10 items or fewer, which leaves room to grow basket size.

## Recommendations
- Time campaigns to the 9–11 a.m. peak and to days 0 and 1.
- Offer subscribe-and-save on staples whose reorder rates are 72–90%.
- Send reminders at each customer's usual gap, and win-back offers after 21+ days.
- Keep best-sellers in stock and add delivery slots at peak times.
- Re-categorise the 1,254 products with a "missing" aisle.

## Files
| Path | What it is |
| --- | --- |
| `CDACL-006_Market_Analysis_Presentation.pptx` | Findings and recommendations, with a speaker script in the slide notes |
| `CDACL-006_Market_Analysis_All_Queries.sql` | All 20 queries in one script |
| `SQL_Queries/` | One script per question, plus the data-quality checks |
| `Query_Outputs/` | CSV output of every query |
