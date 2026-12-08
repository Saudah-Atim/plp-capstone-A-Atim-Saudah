# Customer Value, Sales Performance & Retention Analysis

## 1. Business Problem

Businesses need to understand their sales performance, customer value and purchasing patterns to make informed decisions.

This project analyses the Online Retail II dataset to identify revenue trends, high-performing products, important markets and customer spending patterns. The goal is to provide insights and recommendations that can support better business decisions.

## 2. Key Findings

- Total revenue from valid sales was **£10,271,762.66**.
- The analysis covered **20,951 orders** and **4,312 identified customers**.
- A total of **5,812,947 items** were sold.
- The United Kingdom generated the highest revenue, approximately **£8.81 million**.
- The product named Manual recorded the highest product revenue at approximately **£262,589.86**.
- The Spearman correlation between quantity and sales amount was **0.681**, indicating a strong positive relationship. This does not establish causation.

## 3. Tools and Technologies

- Python
- Google Colab
- Pandas
- NumPy
- Matplotlib
- Seaborn
- SQLite
- SQL
- Looker Studio
- Microsoft Excel
- GitHub

## 4. Repository Structure

```text
plp-capstone-A-Atim-Saudah/
│
├── data/
│   └── README.md
│
├── src/
│   └── cleaning.py
│
├── notebooks/
│   ├── 01_cleaning.ipynb
│   ├── 02_eda.ipynb
│   └── 03_analysis.ipynb
│
├── sql/
│   └── queries.sql
│
├── reports/
│   ├── executive_summary.pdf
│   ├── slides.pdf
│   ├── stakeholder_summary.xlsx
│   ├── dashboard_1.png
│   └── dashboard_2.png
│
├── requirements.txt
└── README.md
```

## 5. How to Run the Project

1. Clone or download this GitHub repository.
2. Download the Online Retail II dataset from the [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/502/online+retail+ii).
3. Place the downloaded Excel file in the project data folder.
4. Open the notebooks using Google Colab.
5. Run the notebooks in order:
   - `01_cleaning.ipynb`
   - `02_eda.ipynb`
   - `03_analysis.ipynb`
6. Follow the notebook instructions to upload the dataset or SQLite database when prompted.

## 6. Live Dashboard

**Looker Studio Dashboard:** https://datastudio.google.com/reporting/25eb843b-b33c-4080-914f-a8190b79b752/page/Py4EG/edit

The dashboard presents key performance indicators, monthly sales trends, revenue by country and top-performing products.

## 7. Reports

The `reports/` folder contains:

- Executive summary PDF
- Eight-slide presentation PDF
- Stakeholder summary Excel workbook
- Dashboard screenshots

## 8. Author

**Atim Saudah**
