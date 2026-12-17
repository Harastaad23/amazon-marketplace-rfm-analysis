# Amazon Marketplace | Customer segmentation and profitability

Which customers contribute the most profit, and who might respond to a reminder to come back? This project uses Python and SQLite to explore 4,352 orders and group customers by recency, frequency and monetary value (RFM).

**Champion Loyalists account for 29.55% of purchasing customers and 46.44% of net profit.** Rising Stars bought most recently, averaging just under 10 days since their last order. Those two groups suggest different opportunities for retention.

[Explore the segmentation notebook](notebooks/clustering_rfm.ipynb) · [View the exploratory analysis](notebooks/eda.ipynb) · [Browse the SQL queries](sql/)

## Customer segments

The dataset contains 800 customer records and 20 products. The model includes the 785 customers who appear in the cleaned orders. All averages below are per customer over the observed period.

| Segment | Customers | Avg. days since last order | Avg. orders | Avg. net profit | Action to test |
|---|---:|---:|---:|---:|---|
| Champion Loyalist | 232 | 65.53 | 7.98 | £226.25 | Offer early access to new products |
| Rising Stars | 169 | 9.83 | 6.88 | £179.60 | Recommend complementary products after purchase |
| At-Risk Core | 283 | 88.46 | 4.12 | £95.52 | Test a reminder based on previous purchases |
| Low-Value Dormant | 101 | 137.79 | 1.70 | £31.21 | Try a low-cost email before offering discounts |

The segment names describe past behaviour. To measure whether a campaign works, compare net profit per customer against a randomly selected holdout group within the same segment.

## How the model works

The [segmentation notebook](notebooks/clustering_rfm.ipynb) groups orders by customer and calculates three features.

- **Recency** counts days since the last order as of 1 November 2026, one day after the latest order in the dataset.
- **Frequency** counts order IDs for each customer.
- **Monetary value** sums net profit in GBP. The notebook's `turnover_pct` column therefore measures share of net profit, even where a chart refers to revenue.

The notebook applies `log1p` and standardises the features before fitting K-means. It compares two through eight clusters using inertia and silhouette scores, then fits four clusters with a random seed of 37. Principal component analysis (PCA) projects the result into two dimensions for visualisation.

## SQL analysis

The [Prime membership query](sql/01_prime_vs_non-prime.sql) shows that Prime members placed 2,658 orders compared with 1,694 for non-members. Average order values were similar at £46.97 and £47.46 respectively. These totals alone cannot establish whether membership changes individual buying behaviour.

The other queries examine [revenue and margins by discount status](sql/02_revenue-margin.sql) and [return rates by product category](sql/03_return-rates.sql). Run them against the included [SQLite database](database/amazon.db).

## Reproduce the analysis

Use Python 3.12 from the repository root. These commands create a virtual environment and launch JupyterLab on macOS or Linux.

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install jupyterlab ipykernel pandas==2.2.3 numpy==2.3.5 matplotlib==3.11.2 seaborn==0.13.2 scikit-learn==1.8.0
python -m jupyterlab
```

On Windows PowerShell, use `py -3.12 -m venv .venv` and `.\.venv\Scripts\Activate.ps1` for the first two commands. The clustering notebook uses Matplotlib's `pie_label` method, which requires version 3.11 or later.

Open each notebook in JupyterLab and select **Run All Cells**.

1. [Cleaning](notebooks/cleaning.ipynb) inspects the [raw CSVs](data/raw/) and [data dictionary](data/data_dictionary.csv). The CSV export is commented out. The [cleaned files](data/clean/) are already included.
2. [Exploratory analysis](notebooks/eda.ipynb) loads the cleaned customers, orders and products.
3. [RFM clustering](notebooks/clustering_rfm.ipynb) builds the segments and compares their purchasing patterns by category and region.

The SQL queries run independently. With the SQLite command-line tool installed, try the following from the repository root.

```bash
sqlite3 -header -column database/amazon.db < sql/01_prime_vs_non-prime.sql
```
