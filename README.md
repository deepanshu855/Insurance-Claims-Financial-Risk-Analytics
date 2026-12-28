# Insurance Claims & Financial Risk Analytics (Insurelytics)

A descriptive analytics project on insurance contracts, claims and vehicles.

**Status:** data cleaning and Excel analysis complete. SQL, Python and Power BI are planned.

## Dataset

[Insurance Dataset for Data Engineering Practice](https://www.kaggle.com/datasets/kpoviesistphane/insurance-dataset-for-data-engineering-practice) (Kaggle, Apache 2.0). The data appears to be synthetic.

| Table | Rows | One row is |
|---|---|---|
| contracts | 15,000 | one insurance contract |
| claims | 155 | one claim |
| vehicles | 5,390 | one vehicle |

Tables are linked by `contract_id`.

## Business questions

1. Which claim type happens most often, and which causes the most damage?
2. Which product has the most contracts and the highest listed premium?
3. How do contracts and claims differ across cities and risk zones? *(pending)*

## Work completed

- Cleaned all three tables with Power Query (dates, currency text, categories, units, missing values)
- Validated unique IDs and table relationships; no rows removed
- Built a data dictionary, cleaning log and data quality report
- Summarised claims and premiums with PivotTables

## Key findings

- Theft is 15.5% of claims (24 of 155) but 43.2% of total damage value.
- Glass damage is the most frequent claim type (23.9%) but only 2.2% of damage value.
- Life is 17.1% of contracts but 33.0% of listed annual premium.

## Limitations

- Only 155 claims, so small groups should not be compared.
- 66 claims (42.6%) are declared before the incident date, so reporting delay is not reliable.
- Some fields have large gaps, e.g. `indemnified_amount` is blank for 41.9% of claims.
- All amounts are assumed to be in EUR; ambiguous dates are read day first.
- Listed premium includes cancelled, expired and suspended contracts, so it is not revenue.

## Structure

```
data/processed/   cleaned CSV files
excel/            insurance_analysis.xlsx
docs/             project notes
```

## Roadmap

- [x] Data cleaning and Excel analysis
- [ ] MySQL schema and analytical queries
- [ ] Python (Pandas) exploratory analysis
- [ ] Power BI dashboard
