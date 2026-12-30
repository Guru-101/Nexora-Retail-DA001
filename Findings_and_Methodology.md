# Findings, Methodology and QA Notes

## Scope
2025 retail business performance across five stores, product categories, products, sales channels and payment statuses.

## Method
The user consolidated the supplied CSV worksheets into a workbook and imported the workbook into Power BI. Data preparation, relationships and DAX measures were completed in Power BI. A one-page management dashboard was created with four KPI cards and six visuals.

## Confirmed results
| Measure | Result |
|---|---:|
| Total revenue | Approx. ₦563.71M |
| Total orders | 1,200 |
| Average order value | Approx. ₦469,762 |
| Units sold | 9,050 |
| Highest month | March |
| Lowest month | November |
| Highest store | Ikeja Central, approx. ₦119M |
| Lowest store | Port Harcourt Hub, approx. ₦104M |
| Highest category | Home & Kitchen, ₦140,368,590 |
| Lowest category | Groceries, ₦61,670,210 |
| Top product by units | Beauty Product 04, 405 |
| In-store share | 54.08% |
| Online share | 37.92% |
| Phone share | 8.00% |

## Payment validation
- Payment records: 1,200
- Distinct order IDs in Payments: 1,200
- Orders with multiple payment records: 0
- Result: payment records appear one-to-one with orders in this dataset, assuming order_id is the correct key and the measures are evaluated without restrictive filters.

## Payment status mix
- Paid: 83.50%
- Pending: 6.67%
- Failed: 6.08%
- Refunded: 3.75%

## Data-quality observations captured during early profiling
Customers: 501 records; 19 missing email values; 12 missing phone values; 10 uppercase state-value inconsistencies were reported; no duplicate customer IDs were reported; registration dates had no blanks and ranged from 4 Jan 2022 to 25 Oct 2025.
Products: 30 records; one missing unit cost; one zero unit price; no duplicate product IDs or category capitalization issue was reported.
These are the user's reported profiling results and should be reconciled against the final cleaned model if the report is expanded.

## Interpretation cautions
- Store revenue amounts were read from a chart and are rounded to millions.
- Category revenue figures sum to ₦563,714,480, consistent with total revenue displayed as ₦563.71M.
- Payment status percentages are rounded.
- A payment status distribution is not itself a payment recovery analysis.
- Correlation or causal explanations for monthly/store differences were not tested.
- SQL scripts in this package are validation templates; review schema names before execution.
- No separate Python analysis notebook is included because that workstream has not been confirmed as completed.

## Before publishing
1. Add the actual `.pbix` file.
2. Add the final dashboard screenshot.
3. Add the original dataset only if permitted and appropriately anonymised.
4. If SQL/Python work is completed, add executed scripts/notebooks and verified outputs.
5. Confirm all table/column names in the SQL and DAX files match the final model.
