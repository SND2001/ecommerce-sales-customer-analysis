# Power BI Dashboard Build Guide

## Data Model

Load:
- customers.csv
- orders.csv
- products.csv
- marketing_campaigns.csv
- customer_rfm_segments.csv
- product_performance.csv
- channel_metrics.csv

### Relationships
`customers[customer_id]` 1 -> * `orders[customer_id]`
`products[product_id]` 1 -> * `orders[product_id]`

## Page 1 — Executive Overview
Cards:
- Revenue
- Profit
- Profit Margin
- Orders
- Customers
- AOV

Visuals:
- Monthly Revenue & Profit
- Revenue by Category
- Profit by Category
- Revenue by State
- Revenue by Acquisition Channel

## Page 2 — Customer Intelligence
Cards:
- Active Customers
- Repeat Purchase Rate
- Average Customer Revenue
- Average AOV

Visuals:
- Customer Segment Distribution
- Segment Revenue
- Recency vs Monetary scatter
- New vs Returning Customers
- Segment table with recommended action

## Page 3 — Product & Profitability
Visuals:
- Product Revenue vs Profit
- Category Profit Margin
- Discount vs Margin
- Top 10 Products
- Product Performance Group
- Return Rate

## Page 4 — Marketing & Growth
Cards:
- Marketing Spend
- CAC
- ROAS
- Conversions

Visuals:
- ROAS by Channel
- CAC by Channel
- Spend vs Revenue
- Campaign Performance

## Suggested Slicers
Date | State | Category | Brand | Acquisition Channel | Payment Method | Customer Segment

## Design Principle
Keep the dashboard decision-oriented. Every page should answer a management question and contain a small insight/recommendation area.
