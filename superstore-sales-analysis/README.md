# Superstore Sales Performance Analysis (2011–2014)

**Sales nearly doubled in four years, but discounting is eating the profit.** About one in four order lines loses money, and those losses wipe out roughly 38% of the profit earned on the profitable lines.

I analysed 51,325 order lines from a global retail business to find out where it makes money, where it loses it, and what to do about it. The project runs from messy raw data through to SQL analysis, an interactive Power BI dashboard and a written report for decision-makers.

**Tools:** Google Sheets · MySQL · Power BI (DAX) · Excel pivot tables

![Sales Performance Review, page 1](images/report-page-1.png)

---

## The business question

Where is the business growing, where is it losing money, and which levers should management pull first?

## The data

| | |
|---|---|
| Rows | 51,325 order lines (25,029 orders) |
| Period | 1 Jan 2011 – 31 Dec 2014 |
| Coverage | 7 markets, 795 named customers, 3 categories |
| Fields | order and ship dates, ship mode, customer, segment, geography, product, sales, quantity, discount, profit, shipping cost, order priority |

Notes on the data:
- There is no customer ID, so customers are identified by name. 79 order lines have no customer name.
- The currency is not stated in the dataset. I assumed USD.

## What I did

1. **Cleaned the raw export in Google Sheets.** Fixed mixed date formats, numbers stored as text and stray symbols, then split the product name into product and type. The workbook keeps every stage: `Raw Dataset` → `Working sheet` → `Clean Data` → `SQL Ready`, plus `Analysis` and `Pivot & Charts` tabs.
2. **Analysed it in MySQL.** Ten queries covering profit by product and sub-category, customer concentration, regional and market performance, discount behaviour, loss-making orders, the monthly sales trend and shipping mode usage. See [`sql/superstore_insights.sql`](sql/superstore_insights.sql).
3. **Built a three-page Power BI dashboard.** Executive Overview, Sales Analysis, and Product & Customer Insight, with KPI cards and slicers. DAX measures include Total Sales, Total Profit, Total Orders, Average Discount and Profit Margin %. See [`dashboard/Superstore_Viz.pbix`](dashboard/Superstore_Viz.pbix).
4. **Wrote it up for decision-makers.** A four-page report with findings and recommendations: [`report/Sales_Performance_Review_2011_2014.pdf`](report/Sales_Performance_Review_2011_2014.pdf).

## Key findings

| Metric | Value |
|---|---|
| Total sales | 12.65M |
| Total profit | 1.47M (11.6% margin) |
| Sales growth, 2011 → 2014 | +90% |
| Average discount | 14.3% |
| Order lines losing money | 12,549 (24%), totalling −920,690 |

- **Growth is steady and margin is stable.** Sales rose from 2.26M to 4.30M while margin stayed between 11% and 12%.
- **APAC and EU lead.** APAC is the largest market at 28% of sales. EMEA is the weak spot with a 5.4% margin. Canada is tiny (0.5% of sales) but earns a 26.5% margin.
- **Discounting is the main cause of losses.** Loss-making lines average a 45% discount, against 4.3% on profitable lines.
- **Furniture is the weakest category.** It has a 7.0% margin against about 14% for Technology and Office Supplies, and the highest average discount (16.8%, up to 85%).
- **Tables is the only sub-category losing money:** −64,113 on 756,031 in sales.
- **Copiers, Phones and Bookcases earn the most profit.** The top product is the Canon imageCLASS 2200 Advanced Copier (25,200 profit).
- **Sales are seasonal.** November and December bring about 25% of annual sales, and January and February are the weakest months.
- **No customer dependency.** The top 10 customers make up only 2.7% of sales.
- **Shipping:** Standard Class covers 60% of order lines. Faster modes cost more to ship (about 20 for Standard vs 41–43 for First Class and Same Day).

## Recommendations

1. Tighten discount control, starting with Furniture. Lines discounted around 45% are what turn orders into losses.
2. Reprice or review the Tables range.
3. Keep growing APAC and EU, and investigate why EMEA earns only a 5.4% margin.
4. Plan stock and promotions around the September to December peak.
5. Keep the highest-profit lines (Copiers, Phones, Bookcases) in stock, and check that premium shipping fees cover their higher cost.

## Repository structure

```
superstore-sales-analysis/
├── README.md
├── sql/
│   └── superstore_insights.sql
├── dashboard/
│   └── Superstore_Viz.pbix
├── report/
│   └── Sales_Performance_Review_2011_2014.pdf
├── data/
│   ├── orders.csv
│   └── Superstore_cleaning_and_pivots.xlsx
└── images/
```

## How to reproduce

1. Load `data/orders.csv` into MySQL as a table called `orders`.
2. Run the queries in `sql/superstore_insights.sql`.
3. Open `dashboard/Superstore_Viz.pbix` in Power BI Desktop.

## What I'd do next

- Add a customer ID check or a lookup table, since names alone can hide duplicates.
- Model discount thresholds explicitly: at what discount level does the average order line turn unprofitable?
- Break the Furniture and Tables losses down by market to see whether the problem is global or local.
