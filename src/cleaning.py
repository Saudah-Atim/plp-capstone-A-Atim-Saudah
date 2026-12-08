import pandas as pd


def clean_retail_data(df):

    clean_df = df.copy()

    cleaning_log = []

    # Remove duplicate records
    duplicate_count = clean_df.duplicated().sum()
    clean_df = clean_df.drop_duplicates()

    cleaning_log.append({
        "Issue": "Duplicate records",
        "Action": "Removed duplicate rows",
        "Rows affected": duplicate_count
    })

    # Clean product descriptions
    space_count = clean_df["Description"].str.strip().ne(
        clean_df["Description"]
    ).sum()

    clean_df["Description"] = clean_df["Description"].str.strip()

    cleaning_log.append({
        "Issue": "Extra spaces in descriptions",
        "Action": "Removed extra spaces",
        "Rows affected": space_count
    })

    # Convert invoice numbers to text
    clean_df["Invoice"] = clean_df["Invoice"].astype(str)

    cleaning_log.append({
        "Issue": "Invoice data types",
        "Action": "Converted invoice numbers to text",
        "Rows affected": len(clean_df)
    })

    # Identify cancelled invoices
    clean_df["IsCancellation"] = clean_df["Invoice"].str.startswith("C")

    cleaning_log.append({
        "Issue": "Cancellation invoices",
        "Action": "Identified cancellation records",
        "Rows affected": clean_df["IsCancellation"].sum()
    })

    # Calculate transaction value
    clean_df["TotalAmount"] = (
        clean_df["Quantity"] * clean_df["Price"]
    )

    cleaning_log.append({
        "Issue": "Transaction value",
        "Action": "Calculated quantity multiplied by price",
        "Rows affected": len(clean_df)
    })

    cleaning_log = pd.DataFrame(cleaning_log)

    return clean_df, cleaning_log
