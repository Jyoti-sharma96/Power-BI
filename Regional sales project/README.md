# Unlocking Revenue: Regional Sales Pipeline 2025

Business case analysis to find bottlenecks, underperforming regions and high-value opportunities for a retail chain.

> **Data note:** the dataset is synthetic (AI-generated), with patterns built in for analysis.

## Headline results

| Measure | Value |
| --- | --- |
| Orders analysed | 100,000 |
| Completed sales | ₹125.64 crore |
| Average completed order value | ₹15,017 |
| Revenue lost (cancelled and returned) | ₹23.39 crore (15.7%) |
| Most returned product | Kurta |

## Key findings

- **South is the main bottleneck:** 24.69% of its orders are cancelled or returned, against about 14% elsewhere.
- **Two agents stand out:** Suresh and Vikram cancel about 18.7% of orders.
- **Clothing has the highest return rate:** 10.92%.
- **Sales are concentrated:** Electronics brings 57.04% of completed sales.
- **Demand peaks** from October to December.

## Screenshots

1. ![Sales dashboard](screenshots/dashboard.png)
2. ![SQL analysis page](screenshots/SQL-analysis.png)
3. ![Insights and actions](screenshots/Insights.png)

## Project files

| File | Purpose |
| --- | --- |
| `RegionalSales2025.csv` | Dataset |
| `SalesBottleneck.sql` | Seven analysis queries |
| `SQL_Results.zip` | Query outputs as CSV |
| `ExecutiveSummary.txt` | Insights and suggested actions |
| `SalesBottleneck_Presentation.pptx` | 7-slide presentation |
| `SALES DASHBOARD.pbix` | Power BI dashboard  |

## Dataset columns

`OrderID`, `Date`, `CustomerID`, `Region`, `ProductName`, `Category`, `Quantity`, `UnitPrice`, `TotalAmount`, `OrderStatus`, `SalesAgent`

## How to run the SQL

Requires MySQL 8+ . Keep the CSV in the same folder as the script.

```bash
mysql --local-infile=1 -u root -p < SalesBottleneck.sql
```
Results are held in temporary tables (`q1_...` to `q7_...`) for the session.

## Documents

- CAR report (Context, Action, Result)-Word document report-Regional Sales Pipeline Report 2025
- Powerpoint presentation for the same


## Recommended actions

1. Record a reason for every cancellation and return in South.
2. Review and coach Suresh and Vikram.
3. Improve Clothing size charts and quality checks.
4. Confirm high-value orders before dispatch.
5. Plan stock ahead of the October to December peak.

Bringing South's loss rate in line with other regions could recover about ₹2.9 crore a year (estimate).
