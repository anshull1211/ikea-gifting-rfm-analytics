# IKEA Gifting: Customer Analytics & RFM Segmentation

An end-to-end data analytics project built with **SQL Server**, **Python (pandas)**, and an interactive **3-page dashboard** (plus **Power BI DAX** measures and theme JSON) using the public **Online Retail II** dataset (Dec 2009 – Dec 2011).

> **Disclaimer:** *IKEA Gifting* is a fictional brand created for educational and portfolio purposes using the public UCI Online Retail II dataset. It is not affiliated with IKEA.

## Key Findings
- **5,881 unique customers** across **41 countries** generating **£17,374,804.25** in total revenue (**36,976 orders**, **10,528,705 units**).
- **Champions (21.95% of customers)** generate **68.13% of total revenue** (£11,836,647.74, avg **£9,168.59**/customer) with **0.00% churn**.
- **Overall 90-day churn rate is 50.86%** (2,991 of 5,881 customers inactive > 90 days), highlighting retention as a major opportunity.
- **United Kingdom** accounts for **82.82%** of total revenue (£14,389,234.90).
- **Q4 seasonality (Oct–Dec)** contributes **35.47%** of total revenue, reflecting gifting peaks.

## Segment Breakdown
| Segment | Customers | % Customers | Total Revenue | % Revenue | Avg Value | Churn % |
|---|---:|---:|---:|---:|---:|---:|
| Champions | 1,291 | 21.95% | £11,836,647.74 | 68.13% | £9,168.59 | 0.00% |
| Loyal | 1,416 | 24.08% | £2,701,267.25 | 15.55% | £1,907.67 | 31.50% |
| At Risk | 821 | 13.96% | £1,586,359.12 | 9.13% | £1,932.23 | 100.00% |
| Lost | 1,524 | 25.91% | £653,884.67 | 3.76% | £429.06 | 100.00% |
| New | 442 | 7.52% | £392,021.57 | 2.26% | £886.93 | 0.00% |
| Needs Attention | 387 | 6.58% | £204,623.90 | 1.18% | £528.74 | 51.68% |

## Repository Structure
```text
├── 01_sql/
│   └── SQLQuery1.sql                 # Combine 2009–2011 sheets, mixed date parsing & deduplication
├── 02_python/
│   ├── powerbi_ready_dataset.py      # RFM calculation, 1–5 scoring, 6 segments, 90d churn & exports
│   └── requirements.txt              # pandas & openpyxl
├── 03_dashboard/
│   ├── index.html                    # Interactive 3-page dashboard (Scandi Blue Yellow theme)
│   ├── dax_measures.dax              # Ready-to-use Power BI DAX measures
│   └── IKEA Project Theme.json       # Power BI theme file
├── data/
│   ├── dashboard_summary.csv         # Aggregated monthly/country/segment dataset
│   └── rfm_summary.csv               # Customer-level segment & churn summary
├── .gitignore                        # Excludes >100 MB raw Excel/CSV files
└── README.md
```

## How to Reproduce
1. **Data:** Download the *Online Retail II* dataset from the [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/502/online+retail+ii).
2. **SQL Server:** Import both sheets (`2009-2010` and `2010-2011`) and run `01_sql/SQLQuery1.sql`. Export `dbo.RetailCleaned` as `RetailCleaned.csv` and compress to `RetailCleaned.zip`.
3. **Python:**
   ```bash
   pip install -r 02_python/requirements.txt
   python 02_python/powerbi_ready_dataset.py
   ```
   This generates `EcommerceDashboardData.xlsx`, `dashboard_summary.csv`, and `rfm_summary.csv`.
4. **Dashboard:**
   - Open `03_dashboard/index.html` directly in any browser (or host it with GitHub Pages).
   - For Power BI Desktop, load `EcommerceDashboardData.xlsx`, apply `03_dashboard/IKEA Project Theme.json`, and paste the measures from `03_dashboard/dax_measures.dax`.
