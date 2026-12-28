"""
This script is used to explore the dataset's record and structure
"""

#Importing pandas libraries
import pandas as pd
pd.set_option('display.max_rows', 5)

DATA = "data/raw/cars_2025.parquet"

df = pd.read_parquet(DATA)
print("---Number of records in this dataset---")
print(len(df))

#Reading the first five records of the dataset
print("---First five record of the dataset---")
print(df.head())

#Reading the datatypes of the fields
print("---Datatypes of fields in the dataset---")
df.info()

#Reading the earliest and latest records in the 2025 records
print("---Records outside of 2025---")
print(df[(df['date_reg'] < '2025-01-01') | (df['date_reg'] > '2025-12-31')])

#Check for missing value in all fields
print("---Records with missing types---")
pd.set_option('display.max_rows', 7)
print(df.isna().sum())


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

# Checking for Capitalisation Errors
maker_model = df[['maker', 'model']]
maker_model = maker_model.drop_duplicates()

maker_model['model_norm'] = maker_model.model.str.casefold()
maker_model = maker_model.groupby(['maker', 'model_norm'])

conflicting_rows = maker_model.filter(lambda g: g['model'].nunique() > 1).sort_values(['maker', 'model_norm'])
print("---Models with different spellings---")
print(conflicting_rows)

#Checking for whitespace in entries

maker_model = df[['maker', 'model']].drop_duplicates()
has_whitespace = maker_model['model'].ne(maker_model["model"].str.strip())

conflicting_rows = maker_model.loc[has_whitespace].sort_values(['maker', 'model'])

print("---Models with leading or trailing whitespace---")
print(conflicting_rows)