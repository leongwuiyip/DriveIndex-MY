#Importing pandas libraries
import pandas as pd
pd.set_option('display.max_rows', 5)

DATA = "../DriveIndex-MY/data/raw/cars_2025.parquet"

df = pd.read_parquet(DATA)
print("---Number of records in this dataset---")
print(len(df))

#Reading the first five records of the dataset
print("---First five record of hte dataset---")
print(df.head())

#Reading the datatypes of the fields
print("---Datatypes of fields in the dataset---")
print(df.info())

#Reading the earlies and latest records in the 2025 records
print("---First five record sorted by date---")
date_as_index = df.set_index(['date_reg'])
date_as_index.sort_index()
print(date_as_index.head())

print("---Last five record sorted by date---")
print(date_as_index.tail())

#Check for missing value in all fields
missing_value = df[pd.isnull(df.type)]
print("---Records with missing types---")
print(missing_value.head())

missing_value = df[pd.isnull(df.date_reg)]
print("---Records with missing dates---")
print(missing_value.head())

missing_value = df[pd.isnull(df.maker)]
print("---Records with missing maker---")
print(missing_value.head())

missing_value = df[pd.isnull(df.model)]
print("---Records with missing model---")
print(missing_value.head())

missing_value = df[pd.isnull(df.colour)]
print("---Records with missing colour---")
print(missing_value.head())

missing_value = df[pd.isnull(df.fuel)]
print("---Records with missing fuel type---")
print(missing_value.head())

missing_value = df[pd.isnull(df.state)]
print("---Records with missing state---")
print(missing_value.head())

# Reading all distinct values of the type field, fuel field and state field
print("---All distinct types recorded---")
print(df.type.unique())

print("---All distinct fuel type recorded---")
print(df.fuel.unique())

print("---All distinct fuel type recorded---")
print(df.state.unique())

# Find the most registered Maker Model pair
most = df.groupby(['maker', 'model']).size().reset_index(name='registration').sort_values(by='registration', ascending=False)
print(most.head())

