# Data Quality Scorecard

## Week 2 – Day 6: Data Governance

**Dataset:** sales_data.csv  
**Total Records:** 2  
**Total Columns:** 7  
**Validation Tool:** Great Expectations 1.25.0

## 1. Six Data Quality Dimensions

| Dimension    |        Score | Assessment                                       |
| ------------ | -----------: | ------------------------------------------------ |
| Completeness |         100% | No missing values in original dataset            |
| Uniqueness   |         100% | All IDs are unique                               |
| Validity     |         100% | Values satisfy defined validation rules          |
| Consistency  |         100% | Column formats and data types are consistent     |
| Accuracy     | Not verified | Requires comparison with an authoritative source |
| Timeliness   | Not verified | Requires an agreed update schedule               |

## 2. Great Expectations Results

### Original Dataset

- Total expectations: 8
- Passed: 8
- Failed: 0
- Success rate: 100%

### Test Dataset with Injected Errors

- Total expectations: 8
- Passed: 5
- Failed: 3
- Success rate: 62.5%

Three errors were successfully detected:

1. Missing ID.
2. Negative sales amount.
3. Discount greater than 1.

## 3. PII Classification

No direct personal information was identified in the seven dataset columns.

The ID field should be treated as internal information and protected if it can be linked to an individual.

## 4. Improvement Recommendations

1. Reject records with missing IDs.
2. Prevent negative sales amounts.
3. Restrict discounts to values between 0 and 1.
4. Maintain unique record IDs.
5. Validate dates before dashboard loading.
6. Establish regular data refresh schedules.
7. Review access to internal identifiers.

## 5. Conclusion

The original sales dataset passed all eight Great Expectations checks. A separate test dataset containing three intentional errors failed three checks, demonstrating that the validation process detects the injected data quality issues.

Accuracy and timeliness require further verification using source records and an agreed refresh schedule.
