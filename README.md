# Superstore Sales & Profit Performance Dashboard

Analysis of 9,994 retail order records (2014–2017) to find where profit is being lost and what drives it.

**Tools:** Python (Pandas, Matplotlib), SQL (SQLite), Power BI, DAX, Excel

## Dashboard

### Executive Overview
![Executive Overview](images/page1_overview.png)

### Product & Discount
![Product and Discount](images/page2_products.png)

### Region & Customer
![Region and Customer](images/page3_regions.png)

## Headline numbers
- Sales: $2.30M
- Profit: $286K
- Profit margin: 12.5%
- Orders: 5,009

## Key findings
- **Growth:** sales rose about 51% from 2014 to 2017 (-2.8% in 2015, +29.5% in 2016, +20.4% in 2017).
- **Seasonality:** September, November and December are consistently strong; January and February are weak.
- **Discounts:** orders discounted above 20% brought in about $363K in sales but lost about $135K.
- **Products:** Tables (-$17.7K), Bookcases (-$3.5K) and Supplies (-$1.2K) lose money.
- **Regions:** Central has the lowest margin (7.9%) and the highest average discount (24%, against 10.9% in West).
- **States and customers:** Texas, Ohio, Pennsylvania and Illinois are loss-making. Some high-sales customers are also unprofitable.

## Recommendations
1. Cap discounts at 20% and require approval for anything higher.
2. Review pricing and discounting for Tables and Bookcases.
3. Review discount approvals in the Central region first.
4. Plan stock for the September–December peak and test promotions in January–February.

## Project structure
| Folder | Contents |
|---|---|
| `data/` | Raw and cleaned data, SQLite database |
| `notebook/` | Cleaning and exploratory analysis |
| `sql/` | Queries using joins, CTEs and window functions |
| `dashboard/` | Power BI file |
| `images/` | Charts and dashboard screenshots |

**Data source:** [Sample Superstore dataset on Kaggle](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final)
