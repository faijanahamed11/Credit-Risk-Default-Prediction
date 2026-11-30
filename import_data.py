import pandas as pd
from sqlalchemy import create_engine

# Read CSV
df = pd.read_csv("UCI_Credit_Card.csv", header = 1)

# SQL Server connection
connection_string = (
    "mssql+pyodbc://sa:abc123@localhost:1433/"
    "CreditRiskAnalysis?driver=ODBC+Driver+17+for+SQL+Server"
)

engine = create_engine(connection_string)

# Import data into existing table
df.to_sql(
    name="credit_card_customers",
    con=engine,
    if_exists="append",
    index=False,
    chunksize=1000
)

print("Data imported successfully!")
