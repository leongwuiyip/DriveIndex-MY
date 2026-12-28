The following discovery are done based on the 2025 parquet file

## File Information
**Source-URL**: https://data.gov.my/data-catalogue/registration_transactions_car
**Download-URL**: https://storage.data.gov.my/transportation/cars_2025.parquet
**Download date**: 28-12-2026
**Verification date**: 28-12-2026
**File Name**: cars_2025.parquet
**Row Count**: 870327
**Date Coverage**: 01-01-2025 to 31-12-2025

There are no records with missing values in any fields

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

## Data Discovery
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

## Reproducing the Inspection

With dependencies installed and the virtual environment activated,
run from the repository root:

```bash
python etl/pipeline.py
```

Input: `data/raw/cars_2025.parquet`

These findings describe the downloaded 2025 source file. The script
prints inspection results without modifying the source file.