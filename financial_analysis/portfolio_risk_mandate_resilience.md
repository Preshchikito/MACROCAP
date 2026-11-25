# Portfolio Risk and Mandate Resilience

## 1. Research Purpose

Extend the capital capacity and constrained
allocation framework by incorporating historical
portfolio risk, stress testing and passive
mandate breach remediation.

## 2. Empirical Methodology

Historical adjusted closing prices for FXE,
GLD, SPY and USO were retrieved from Yahoo
Finance using R and quantmod.

The dataset contains 752 aligned daily returns
per security between January 3, 2023 and
December 31, 2025.

Portfolio risk is estimated using sample
covariance matrices and fixed portfolio weights.

## 3. Historical Volatility Compliance

| Portfolio | Deployment (USD m) | Annual Volatility (%) | Headroom (pp) |
|---|---:|---:|---:|
| Minimum deployment | 15.0 | 7.4778 | 2.5222 |
| Baseline | 15.5 | 7.6187 | 2.3813 |
| Allocation 1 | 18.0 | 7.8816 | 2.1184 |
| Allocation 2 | 18.0 | 8.1130 | 1.8870 |
| Allocation 3 | 18.0 | 7.9816 | 2.0184 |

All evaluated portfolios satisfy the illustrative
10% annualised historical volatility criterion.

This does not guarantee prospective compliance.

## 4. Capital Deployment Versus Portfolio Risk

Deploying an additional USD 0.5 million into USO
increases estimated annualised volatility from
7.4778% to 7.6187%.

Allocation 1 exhibits the lowest volatility
among the three evaluated USD 18 million
deployment alternatives.

The analysis does not establish global
minimum-volatility optimality.

## 5. Mandate Resilience

The six hypothetical stress cases all produce
GLD concentration breaches.

One case additionally produces a minimum
cash breach.

Historical scenario replay identifies passive
GLD breaches in both portfolios on April 4, 2025.

These findings demonstrate that market-driven
changes in relative security values can create
mandate breaches without additional purchases.

## 6. Remediation Capacity

The baseline growth shock requires a GLD sale
of USD 1.40125 million and an illustrative SPY
purchase of USD 1.292 million.

The specified transactions require two trading
days under stressed liquidity assumptions.

Allocation 1's inflation shock requires
a minimum GLD sale of USD 0.5775 million,
which resolves both identified breaches.

Alternative GLD target weights of 23%, 24%
and 25% demonstrate the trade-off between
transaction size and concentration resilience.

## 7. Implications for Portfolio Recommendations

The allocation decision should consider:

- Capital deployment feasibility.
- Liquidity and concentration restrictions.
- Estimated historical portfolio volatility.
- Hypothetical and historical stress losses.
- Passive mandate breach vulnerability.
- Remediation requirements.
- Security-specific investment desirability.

Historical risk estimates are necessary but
insufficient for selecting an investment portfolio.

Subsequent macroeconomic and security-specific
research will inform the final recommendation.

## 8. Supporting Research

- Mathematical Exercise 06: Security statistics.
- Mathematical Exercise 07: Portfolio variance.
- Mathematical Exercise 08: Empirical volatility.
- Mathematical Exercise 09: Stress and remediation.

Computational implementation:

- r/historical_data.R
- r/portfolio_risk.R
- r/historical_stress.R
