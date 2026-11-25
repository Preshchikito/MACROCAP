# Mathematical Exercise 06 — Historical Security Statistics, Covariance and Correlation

## 1. Objective

Calculate individual security return statistics and
evaluate inter-security relationships using actual
historical market observations.

The resulting covariance matrix provides the
mathematical foundation for portfolio risk analysis.

## 2. Data Source and Sample Selection

Data provider: Yahoo Finance.

Retrieval date: November 25, 2026.

Retrieval methodology: R, quantmod version 0.4.29.

Price field: Adjusted closing prices.

Full historical return period:
January 3, 2023 to December 31, 2025.

Full historical sample: 752 daily observations
per security.

The manual exercise uses the first five consecutive
trading-day returns from the historical dataset.

This predetermined selection avoids deliberately
selecting observations based on favourable
statistical relationships.

## 3. Historical Daily Returns

All returns are expressed as percentage-point values.

| Date | FXE | GLD | SPY | USO |
|---|---:|---:|---:|---:|
| 2023-01-03 | -1.40916596 | 0.83706565 | -0.42097584 | -3.52303694 |
| 2023-01-04 | 0.43125843 | 0.94119060 | 0.77201321 | -4.93790119 |
| 2023-01-05 | -0.71568312 | -1.24514619 | -1.14135285 | 0.74649410 |
| 2023-01-06 | 1.17396223 | 1.87074968 | 2.29322199 | 0.07718903 |
| 2023-01-09 | 0.82441885 | 0.22451176 | -0.05670569 | 1.61961344 |

Daily return:

r = [(Current price / Previous price) - 1] × 100

## 4. Descriptive Statistical Methodology

Arithmetic mean:

Mean = Sum of returns / Number of observations

Deviation:

Deviation = Observed return - Mean return

Sample variance:

Variance = Sum of squared deviations / (n - 1)

Standard deviation:

Standard deviation = Square root of variance

The sample contains five observations. Therefore,
the denominator for sample variance is four.

## 5. Individual Security Statistics

| Measure | FXE | GLD | SPY | USO |
|---|---:|---:|---:|---:|
| Mean return (%) | 0.0610 | 0.5257 | 0.2892 | -1.2035 |
| Sum of deviations | 0.0000 | 0.0000 | 0.0000 | 0.0000 |
| Sum of squared deviations | 4.7232 | 5.3054 | 6.9197 | 32.7386 |
| Sample variance | 1.1808 | 1.3263 | 1.7299 | 8.1847 |
| Standard deviation (%) | 1.0866 | 1.1517 | 1.3153 | 2.8609 |

USO exhibits the highest standalone volatility
within the observed sample.

FXE exhibits the lowest standalone volatility.

These results describe the selected historical
observations rather than permanent security
risk characteristics.

## 6. Deviations from the Mean

| Date | FXE | GLD | SPY | USO |
|---|---:|---:|---:|---:|
| 2023-01-03 | -1.47012405 | 0.31139135 | -0.71021600 | -2.31950863 |
| 2023-01-04 | 0.37030034 | 0.41551629 | 0.48277305 | -3.73437288 |
| 2023-01-05 | -0.77664121 | -1.77082049 | -1.43059302 | 1.95002241 |
| 2023-01-06 | 1.11300415 | 1.34507538 | 2.00398183 | 1.28071734 |
| 2023-01-09 | 0.76346077 | -0.30116254 | -0.34594586 | 2.82314175 |

Displayed values are rounded for presentation.

## 7. Covariance Methodology

Sample covariance measures joint return dispersion.

Covariance(X,Y) =
Sum of corresponding deviation products / (n - 1)

For FXE and GLD:

Sum of deviation products = 2.33852277

Covariance = 2.33852277 / 4

Covariance = 0.58463069

## 8. Correlation Methodology

Pearson correlation standardises covariance
using the standard deviations of both securities.

Correlation(X,Y) =
Covariance(X,Y) / [SD(X) × SD(Y)]

For FXE and GLD:

Correlation =
0.58463069 / [sqrt(1.18080230) × sqrt(1.32633756)]

Correlation = 0.46716036

## 9. Pairwise Statistical Results

| Security Pair | Sum of Products | Covariance | Correlation |
|---|---:|---:|---:|
| FXE–GLD | 2.3385 | 0.5846 | 0.4672 |
| FXE–SPY | 4.3003 | 1.0751 | 0.7522 |
| FXE–USO | 4.0935 | 1.0234 | 0.3292 |
| GLD–SPY | 5.3125 | 1.3281 | 0.8768 |
| GLD–USO | -4.8547 | -1.2137 | -0.3684 |
| SPY–USO | -1.3553 | -0.3388 | -0.0900 |

## 10. Sample Covariance Matrix

All covariance values are expressed in squared
percentage-point units.

| Asset | FXE | GLD | SPY | USO |
|---|---:|---:|---:|---:|
| FXE | 1.18080230 | 0.58463069 | 1.07506453 | 1.02336494 |
| GLD | 0.58463069 | 1.32633756 | 1.32811523 | -1.21366763 |
| SPY | 1.07506453 | 1.32811523 | 1.72992367 | -0.33882770 |
| USO | 1.02336494 | -1.21366763 | -0.33882770 | 8.18465369 |

The matrix is symmetric.

Its diagonal contains individual security variances.

## 11. Pearson Correlation Matrix

| Asset | FXE | GLD | SPY | USO |
|---|---:|---:|---:|---:|
| FXE | 1.0000 | 0.4672 | 0.7522 | 0.3292 |
| GLD | 0.4672 | 1.0000 | 0.8768 | -0.3684 |
| SPY | 0.7522 | 0.8768 | 1.0000 | -0.0900 |
| USO | 0.3292 | -0.3684 | -0.0900 | 1.0000 |

## 12. Financial Interpretation

GLD and SPY exhibit the strongest positive
correlation within the observed sample.

Their relatively strong positive relationship
limits the diversification benefit available
between these securities.

GLD and USO exhibit the strongest negative
correlation within the sample.

Despite its high standalone volatility, USO
may provide offsetting covariance effects
relative to GLD and SPY.

However, negative correlation does not
automatically establish that increasing a
security's portfolio weight reduces total risk.

Portfolio volatility depends jointly on:

- Individual security variances.
- Pairwise covariances.
- Portfolio allocation weights.

## 13. Research Limitations

The five-day historical sample is intended
to demonstrate and verify mathematical methodology.

It is insufficient for reliable long-term risk
estimation or security selection.

Historical correlations may change across
economic conditions and market regimes.

The subsequent empirical analysis uses the full
752-day historical return dataset.

Adjusted price accuracy remains subject to the
limitations of the market data provider.

## 14. Reproducibility

Historical data retrieval and return calculations
are implemented in:

r/historical_data.R

The full downloaded price and return datasets
are retained locally pending redistribution review.

Data source:

https://finance.yahoo.com/
