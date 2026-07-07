import pandas as pd

# Read the Excel file
df = pd.read_excel("Dataset for Data Analytics.xlsx")

# Save as CSV
df.to_csv("Dataset.csv", index=False)

print("CSV file created successfully!")