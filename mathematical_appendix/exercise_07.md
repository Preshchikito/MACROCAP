# Mathematical Exercise 07 — Portfolio Variance and Volatility

## 1. Objective

Evaluate the aggregate volatility of alternative
capital allocation portfolios using historical
security variances, covariances and portfolio weights.

## 2. Research Assumptions

- Portfolio NAV: USD 60 million.
- Long-only and unleveraged portfolio.
- Fixed portfolio weights.
- Cash generates a constant zero return.
- Cash has zero variance and covariance.
- Historical sample: January 3–9, 2023.
- Five daily return observations per security.

## 3. Portfolio Composition

All monetary amounts are expressed in USD millions.

| Asset | Baseline | Allocation 1 | Allocation 2 | Allocation 3 |
|---|---:|---:|---:|---:|
| FXE | 19.0 | 20.0 | 19.0 | 20.0 |
| GLD | 15.0 | 15.0 | 15.0 | 14.0 |
| SPY | 10.5 | 12.0 | 12.0 | 12.0 |
| USO | 7.0 | 7.0 | 8.0 | 8.0 |
| Cash | 8.5 | 6.0 | 6.0 | 6.0 |
| NAV | 60.0 | 60.0 | 60.0 | 60.0 |

The baseline represents maximum deployment under
normal three-day execution conditions.

Allocations 1–3 represent alternative optimal
portfolios under stressed five-day execution
conditions.

## 4. Portfolio Weight Methodology

Portfolio weight = Security holding / Total NAV

Baseline security weights:

FXE = 19 / 60

GLD = 15 / 60

SPY = 10.5 / 60

USO = 7 / 60

Cash = 8.5 / 60

Cash is included in total NAV but excluded from
the covariance matrix because its variance and
covariance are assumed to be zero.

## 5. Historical Covariance Matrix

Covariances are expressed in squared percentage
points.

| Asset | FXE | GLD | SPY | USO |
|---|---:|---:|---:|---:|
| FXE | 1.18080230 | 0.58463069 | 1.07506453 | 1.02336494 |
| GLD | 0.58463069 | 1.32633756 | 1.32811523 | -1.21366763 |
| SPY | 1.07506453 | 1.32811523 | 1.72992367 | -0.33882770 |
| USO | 1.02336494 | -1.21366763 | -0.33882770 | 8.18465369 |

The derivation of this matrix is documented in
Mathematical Exercise 06.

## 6. Matrix-Based Portfolio Variance

Portfolio variance = wᵀ Σ w

Where:

w = Column vector of portfolio weights.

wᵀ = Transposed portfolio weight vector.

Σ = Historical covariance matrix.

The calculation is performed in two stages:

Stage 1:

q = Σw

Stage 2:

Portfolio variance = wᵀq

Portfolio volatility = Square root of portfolio variance

## 7. Baseline Worked Calculation

First matrix row:

q1 = 1.18080230 × (19/60)
   + 0.58463069 × (15/60)
   + 1.07506453 × (10.5/60)
   + 1.02336494 × (7/60)

q1 = 0.82760727

The complete intermediate vector is:

| Component | Value |
|---|---:|
| q1 | 0.82760727 |
| q2 | 0.60754305 |
| q3 | 0.93567265 |
| q4 | 0.91623007 |

Portfolio variance:

= (19/60) × q1
+ (15/60) × q2
+ (10.5/60) × q3
+ (7/60) × q4

Portfolio variance = 0.68459762

Daily portfolio volatility:

= sqrt(0.68459762)

= 0.82740415%

## 8. Comparative Portfolio Results

| Portfolio | Deployment | Variance | Daily Volatility |
|---|---:|---:|---:|
| Baseline | 15.5 | 0.6846 | 0.8274% |
| Allocation 1 | 18.0 | 0.7613 | 0.8725% |
| Allocation 2 | 18.0 | 0.7650 | 0.8746% |
| Allocation 3 | 18.0 | 0.7737 | 0.8796% |

## 9. Financial Interpretation

The baseline portfolio exhibits the lowest volatility
among the four evaluated portfolios.

Its relatively higher cash allocation and different
security exposures contribute to this result.

Among the three maximum-deployment alternatives,
Allocation 1 exhibits the lowest sample volatility.

The results demonstrate that alternative optimal
capital deployment allocations can generate
different levels of aggregate portfolio risk.

Maximum capital deployment is therefore insufficient
as a standalone portfolio selection criterion.

## 10. Limitations

The calculations are based on five historical daily
return observations and fixed portfolio weights.

They demonstrate the mathematical methodology
rather than provide reliable long-term volatility
estimates.

The analysis does not establish future portfolio
performance or investment desirability.

A larger historical dataset, security-specific
investment research and stress analysis are required
before developing a portfolio recommendation.
