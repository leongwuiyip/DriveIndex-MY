"""
This script is used to explore the dataset's record and structure
"""

#Importing pandas libraries
import pandas as pd
import argparse, pathlib

pd.set_option('display.max_rows', 5)

parser = argparse.ArgumentParser(description="This script is used to explore and validate the dataset's record and structure")

parser.add_argument("--year", type=int, default=2025, help="the year of the record to be inspected")
args = parser.parse_args()
year = args.year

DATA = (f"data/raw/cars_{year}.parquet")

if pathlib.Path(DATA).is_file():
    print(f"Inspecting record from {year}\n")
    df = pd.read_parquet(DATA)
else:
    print(f"No source file found for {year}")
    print(f"Expected: {DATA}")
    files = sorted(pathlib.Path("data/raw").glob("cars_*.parquet"))
    available_years = [file.stem.removeprefix("cars_") for file in files]
    print(f"Locally available years: {', '.join(available_years) or 'none'}")
    parser.error("The requested source file is not available locally.")

print("---Number of records in this dataset---")
print(len(df))
print()

#Reading the first five records of the dataset
print("---First five record of the dataset---")
print(df.head())
print()


#Reading the datatypes of the fields
print("---Datatypes of fields in the dataset---")
df.info()
print()


#Reading the earliest and latest records in the 2025 records
print(f"---Records outside of {year}---")
print(df[(df['date_reg'] < f'{year}-01-01') | (df['date_reg'] > f'{year}-12-31')])
print()

#Check for missing value in all fields
print("---Missing-value counts across all columns---")
pd.set_option('display.max_rows', 7)
print(df.isna().sum())
print()


# Reading all distinct values of the type field, fuel field and state field
print("---All distinct types recorded---")
print(df.type.unique())
print()

print("---All distinct fuel type recorded---")
print(df.fuel.unique())
print()

print("---All distinct registration states/channels recorded---")
print(df.state.unique())
print()

# Find the most registered Maker Model pair
most = df.groupby(['maker', 'model']).size().reset_index(name='registration').sort_values(by='registration', ascending=False)
print("---Top 5 most registered Maker Model pair---")
print(most.head())
print()

# Checking for Capitalisation Errors
maker_model = df[['maker', 'model']]
maker_model = maker_model.drop_duplicates()

maker_model['model_norm'] = maker_model.model.str.casefold()
maker_model = maker_model.groupby(['maker', 'model_norm'])

conflicting_rows = maker_model.filter(lambda g: g['model'].nunique() > 1).sort_values(['maker', 'model_norm'])
print("---Models with different spellings---")
print(conflicting_rows)
print()

#Checking for whitespace in entries

maker_model = df[['maker', 'model']].drop_duplicates()
has_whitespace = maker_model['model'].ne(maker_model["model"].str.strip())

conflicting_rows = maker_model.loc[has_whitespace].sort_values(['maker', 'model'])

print("---Models with leading or trailing whitespace---")
print(conflicting_rows)
print()