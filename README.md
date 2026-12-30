# Nexora Retail Group — DA-001: Retail Business Performance Analysis

## Project overview
A 2025 retail performance analysis covering revenue, orders, average order value, units sold, monthly trends, store performance, product categories, top-selling products, sales channels and payment outcomes.

## Business questions
- What was the overall revenue and order performance?
- How did revenue vary by month and store?
- Which categories and products performed best?
- Which sales channels contributed the most orders?
- What was the distribution of payment outcomes?

## Tools used
- Microsoft Power BI: data model, DAX measures and management dashboard.
- Excel / Power Query: workbook consolidation and data preparation as performed during the project.
- SQL and Python: not represented as completed deliverables in this package. Add executed scripts/notebooks only after completing and validating those workstreams.

## Key findings
- Revenue: approximately ₦563.71M
- Orders: 1,200
- Average order value: approximately ₦469,762
- Units sold: 9,050
- Highest-revenue month: March; lowest: November
- Highest-revenue store: Ikeja Central (approximately ₦119M)
- Lowest-revenue store: Port Harcourt Hub (approximately ₦104M)
- Highest-revenue category: Home & Kitchen (₦140,368,590)
- Lowest-revenue category: Groceries (₦61,670,210)
- Top-selling product by quantity: Beauty Product 04 (405 units)
- Leading sales channel: In-store (54.08%)
- Payment outcomes: Paid 83.50%; Pending 6.67%; Failed 6.08%; Refunded 3.75%

## Payment validation
The Payments table contained 1,200 rows and 1,200 distinct order IDs. A DAX check returned zero order IDs with more than one payment row. This supports one payment record per order in this dataset.

## Dashboard
The Power BI dashboard was built with four KPI cards and six visuals:
1. Monthly Revenue Trend
2. Revenue by Store
3. Revenue by Product Category
4. Top 10 Selling Products
5. Sales Channel Distribution
6. Payment Status Distribution

Add your `.pbix` file and final dashboard screenshot to `power_bi/` before publishing.

## Repository contents
- `report/DA-001_Management_Report.docx` — management report
- `power_bi/DA-001_DAX_Measures.dax` — documented DAX measures used or validated
- `sql/Payment_Validation_Queries.sql` — SQL equivalents for independent validation (review table/column names before execution)
- `documentation/Findings_and_Methodology.md` — summary of method, results and limitations

## Important
This package does not include the raw dataset or Power BI `.pbix` file because those source files were not attached in this session. Add only the original project files; do not recreate or fabricate source data. Preserve the raw files separately from cleaned outputs.
