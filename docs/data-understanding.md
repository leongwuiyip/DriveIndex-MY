# Records Information

### Columns and datatypes
| Column | Datatype |
| --- | --- |
| date_reg | datetime64[us] |
| type | object|
| maker | object |
| model | object |
| colour | object |
| fuel | object |
| state | object |

## Cross-Year Comparison

| Category | Only observed in 2024 | Only observed in 2025 |
| --- | --- | --- |
| Fuel | diesel_ng | other |
| State/channel | W.P. Labuan, W.P. Putrajaya | None |
| Vehicle type | None | None |

## 2025

### File Information
**Source-URL**: https://data.gov.my/data-catalogue/registration_transactions_car

**Download-URL**: https://storage.data.gov.my/transportation/cars_2025.parquet

**Download date**: 28-12-2026

**Verification date**: 28-12-2026

**File Name**: cars_2025.parquet

**Row Count**: 870327

**Date Coverage**: 01-01-2025 to 31-12-2025

There are no records with missing values in any fields



### Data Discovery
What are the earliest and latest registration dates in this dataset?
01-01-2025 is the earlise, and 31-12-2025 is the latest

Are all records within 2025 in this record?
Yes

Which columns contain missing values, and how many?
There are no records with missing values

What distinct values appear in type, fuel and state?

type: ['motokar' 'window_van' 'jip' 'pick_up' 'motokar_pelbagai_utiliti']

fuel: ['electric' 'greendiesel' 'petrol' 'hybrid_petrol' 'diesel' 'hybrid_diesel' 'petrol_ng' 'other']

state:  ['Rakan Niaga' 'Johor' 'Kedah' 'Kelantan' 'Terengganu' 'W.P. Kuala Lumpur' 'Melaka' 'Sabah' 'Negeri Sembilan' 'Pulau Pinang' 'Sarawak' 'Perak' 'Selangor' 'Perlis' 'Pahang']

How are maker and model names capitalised?
Toyota has two model spellings differing only by case: "GranAce" and "Granace".
Honda's "E Advance " contains trailing whitespace

Which five maker-model pairs have the most registrations?
1. Perodua Bezza: 100488
2. Perodua Axia: 84291
3. Perodua Myvi: 72724
4. Proton Saga: 70903
5. Perodua Alza: 45534

## 2024

### File Information
**Source-URL**: https://data.gov.my/data-catalogue/registration_transactions_car

**Download-URL**: https://storage.data.gov.my/transportation/cars_2024.parquet

**Download date**: 28-12-2026

**Verification date**: 29-12-2026

**File Name**: cars_2024.parquet

**Row Count**: 856292

**Date Coverage**: 01-01-2024 to 31-12-2024

There are no records with missing values in any fields



### Data Discovery
What are the earliest and latest registration dates in this dataset?
01-01-2024 is the earliest, and 31-12-2024 is the latest

Are all records within 2024 in this record?
Yes

Which columns contain missing values, and how many?
There are no records with missing values

What distinct values appear in type, fuel and state?

type: ['motokar' 'window_van' 'jip' 'pick_up' 'motokar_pelbagai_utiliti']

fuel: ['electric' 'greendiesel' 'petrol' 'hybrid_petrol' 'diesel' 'hybrid_diesel' 'petrol_ng' 'diesel_ng']

state:  ['Rakan Niaga' 'Johor' 'Kedah' 'Kelantan' 'W.P. Kuala Lumpur' 'Sabah' 'Pulau Pinang' 'Sarawak' 'Melaka' 'Perak' 'Terengganu' 'Selangor' 'W.P. Labuan' 'Pahang' 'Negeri Sembilan' 'Perlis' 'W.P. Putrajaya']

How are maker and model names capitalised?
Toyota has two model spellings differing only by case: "GranAce" and "Granace".
Honda's "E Advance " contains trailing whitespace

Which five maker-model pairs have the most registrations?
1. Perodua Bezza: 100814
2. Perodua Axia: 88137
3. Perodua Myvi: 72214
4. Proton Saga: 69863
5. Perodua Alza: 44374

## Reproducing the Inspection

With dependencies installed and the virtual environment activated,
run from the repository root:

```bash
python etl/inspect_data.py --year 2024
python etl/inspect_data.py --year 2025
```

Input: data/raw/cars_2024.parquet and data/raw/cars_2025.parquet.

These findings describe the downloaded 2024 and 2025 source files. The script prints inspection results without modifying the source files.