# Week 3 Day 2 – DAX Basics

## 1. CALCULATE() – Apply Filters

```dax
North Region Sales =
CALCULATE(
    SUM(Sales[Amount]),
    Sales[Region] = "North"
)
```

Explanation: CALCULATE evaluates the sales amount after applying the filter for the North region. It modifies the filter context.

## 2. YTD Sales Using DATESYTD()

```dax
YTD Sales =
CALCULATE(
    SUM(Sales[Amount]),
    DATESYTD('Date'[Date])
)
```

Explanation: This measure calculates cumulative sales from the beginning of the year up to the selected date. A related Date table is required.

## 3. Running Total Using EARLIER()

```dax
Running Total =
CALCULATE(
    SUM(Sales[Amount]),
    FILTER(
        Sales,
        Sales[Sale_Date] <= EARLIER(Sales[Sale_Date])
    )
)
```

Explanation: This calculated column calculates cumulative sales up to each row's sale date. EARLIER retrieves the current row's date from the outer row context.

## 4. Calculated Column – Profit Margin %

```dax
Profit Margin % =
DIVIDE(
    Sales[Profit],
    Sales[Amount],
    0
) * 100
```

Explanation: This calculated column calculates profit margin as a percentage of sales. It uses DIVIDE() to safely handle division by zero.

Note: The Sales table must contain a Profit column for this expression.

## 5. Context Transition – Row Context to Filter Context

```dax
Product Sales =
SUMX(
    VALUES(Sales[Product]),
    CALCULATE(
        SUM(Sales[Amount])
    )
)
```

Explanation: SUMX creates row context while iterating through products. CALCULATE performs context transition, converting the current row context into filter context so that sales are calculated for the current product.

## Conclusion

Practised DAX expressions using CALCULATE(), DATESYTD(), EARLIER(), DIVIDE(), and SUMX(). Learned how calculated columns, measures, row context, filter context, and context transition support dynamic business reporting.
