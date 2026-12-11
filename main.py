import pandas as pd
import numpy as np
from sqlalchemy import create_engine


df=pd.read_csv(r"D:\Real Project\Sample.csv")


user="root"
passw="123456"
port="3306"
host="localhost"
database="uber"

# print(df.head())
# print(df.describe(include="all")
# df=df.drop_duplicates()
# print(df.isnull().sum())

df=df.drop(columns=["Cancelled Rides by Customer"])  # Replace "Column_Name" with the actual column
df=df.drop(columns=["Cancelled Rides by Driver"])
df=df.drop(columns=["Incomplete Rides"])

df.columns=df.columns.str.lower().str.replace(" ", "_")
print(df.info())

#remove "" from customerid and driverid
df['customer_id'] = df['customer_id'].str.replace('"', '')
df['booking_id'] = df['booking_id'].str.replace('"', '')

engine=create_engine(f"mysql+pymysql://{user}:{passw}@{host}:{port}/{database}")

tab="Sam"
df.to_sql(tab,con=engine,if_exists="replace",index=False)

pd.read_sql(f"select * from {tab}",con=engine)


df.to_csv(r"D:\Real Project\Cleaned.csv", index=False)


