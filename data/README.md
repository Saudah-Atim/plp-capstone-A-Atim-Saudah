# Data Documentation

## Dataset Source

- **Dataset name:** Online Retail II
- **Source:** UCI Machine Learning Repository
- **Source link:** https://archive.ics.uci.edu/dataset/502/online+retail+ii
- **Licence:** Creative Commons Attribution 4.0 International (CC BY 4.0)
- **Date accessed:** 8 December 2026
- **Period analysed:** 1 December 2009 to 9 December 2010

## Dataset Description

The Online Retail II dataset contains transaction records from a UK-based online retailer. It includes invoice numbers, product codes, descriptions, quantities, invoice dates, prices, customer IDs and countries.

The project analyses the first worksheet of the dataset.

## Raw Data Access

The original Excel dataset is larger than 50 MB and is not included in this repository.

Download it from the [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/502/online+retail+ii).

After downloading, place `online_retail_II.xlsx` in the project data folder before running the cleaning notebook.

## Ethics and Privacy Statement

The original dataset contains customer identification numbers, which are personal or potentially identifying information.

- Customer IDs were used for customer-level analysis where available.
- Customer IDs were not included in published dashboard outputs or stakeholder summaries.
- Missing customer identification values were handled during customer segmentation.
- Published findings use aggregated sales, country, product and customer-segment information.
- No individual customer names, contact details or direct identifiers are published.

The project uses the dataset for educational and analytical purposes. Care has been taken to avoid exposing individual customer information in published outputs.
