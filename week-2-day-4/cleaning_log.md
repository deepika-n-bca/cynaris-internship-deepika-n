# Data Cleaning Log – Week 2 Day 4

## Dataset Information

- Dataset: North Sales Dataset
- Original Records: 2
- Columns: 7

## Data Quality Checks

| Check             | Before Cleaning | After Cleaning |
| ----------------- | --------------: | -------------: |
| Missing Values    |               0 |              0 |
| Duplicate Records |               0 |              0 |
| Outliers          |               0 |              0 |
| Records           |               2 |              2 |

## Cleaning Operations

1. Checked missing values using `isnull().sum()`.
2. Checked duplicate records using `duplicated()`.
3. Checked numerical outliers using the IQR method.
4. Standardised text casing and whitespace.
5. Saved the cleaned dataset as `cleaned_dataset.csv`.

## Cleaning Decisions

- No missing values required imputation.
- No duplicate records required removal.
- No outliers were detected.
- Text standardisation was applied.
- No records were removed.

## Conclusion

The dataset was checked and standardised. No missing values, duplicates or outliers were detected. The dataset contains two records after cleaning.
