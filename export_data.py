import pandas as pd
from sqlalchemy import create_engine

# Connect to SQL Server
connection_string = (
    "mssql+pyodbc://sa:abc123@localhost:1433/"
    "CreditRiskAnalysis?driver=ODBC+Driver+17+for+SQL+Server"
)
engine = create_engine(connection_string)

# Fetch complete table
df = pd.read_sql(
    "SELECT * FROM credit_card_customers",
    engine
)

# Export to CSV
df.to_csv("credit_card_customers.csv", index=False)

print("CSV exported successfully!")
print("Dataset shape:", df.shape)