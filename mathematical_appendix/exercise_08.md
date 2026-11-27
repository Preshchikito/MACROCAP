# Mathematical Exercise 08 — Empirical Portfolio Volatility and Mandate Compliance

## 1. Objective

Estimate portfolio volatility using a multi−year
historical return dataset and evaluate compliance
with an illustrative annualised volatility ceiling.

## 2. Historical Dataset

Data source: Yahoo Finance.

Historical period:
January 3, 2023 to December 31, 2025.

Observations: 752 daily returns per security.

Total individual security returns: 3,008.

Price methodology: Adjusted closing prices.

Return methodology: Simple daily returns.

Computational environment: R.

## 3. Research Assumptions

− Fixed portfolio allocation weights.
− Constant zero return on cash.
− Long−only, unleveraged portfolio.
− Annualisation factor of 252 trading days.
− Illustrative annualised volatility ceiling of 10%.

The volatility ceiling is a hypothetical research
parameter rather than an externally imposed
institutional requirement.

## 4. Individual Security Statistics

| Security | Mean Daily Return (%) | Daily Volatility (%) | Annualised Volatility (%) |
|−−−|−−−:|−−−:|−−−:|
| FXE | 0.0197 | 0.4578 | 7.2672 |
| GLD | 0.1182 | 1.0285 | 16.3262 |
| SPY | 0.0868 | 0.9665 | 15.3433 |
| USO | 0.0156 | 1.8654 | 29.6124 |

USO exhibits the highest standalone volatility
over the historical period.

FXE exhibits the lowest standalone volatility.

## 5. Historical Covariance Matrix

The following daily covariance matrix uses
decimal−based return units.

| Asset | FXE | GLD | SPY | USO |
|−−−|−−−:|−−−:|−−−:|−−−:|
| FXE | 2.0957259 × 10⁻⁵ | 1.8976342 × 10⁻⁵ | 2.9805863 × 10⁻⁶ | −2.9686050 × 10⁻⁶ |
| GLD | 1.8976342 × 10⁻⁵ | 1.0577138 × 10⁻⁴ | 8.0079807 × 10⁻⁶ | 2.5851981 × 10⁻⁵ |
| SPY | 2.9805863 × 10⁻⁶ | 8.0079807 × 10⁻⁶ | 9.3419193 × 10⁻⁵ | 3.4285332 × 10⁻⁵ |
| USO | −2.9686050 × 10⁻⁶ | 2.5851981 × 10⁻⁵ | 3.4285332 × 10⁻⁵ | 3.4797481 × 10⁻⁴ |

## 6. Historical Correlation Matrix

| Asset | FXE | GLD | SPY | USO |
|−−−|−−−:|−−−:|−−−:|−−−:|
| FXE | 1.0000 | 0.4031 | 0.0674 | −0.0348 |
| GLD | 0.4031 | 1.0000 | 0.0806 | 0.1348 |
| SPY | 0.0674 | 0.0806 | 1.0000 | 0.1902 |
| USO | −0.0348 | 0.1348 | 0.1902 | 1.0000 |

Several correlation coefficients differ materially
from those obtained using the five−day sample.

In particular, GLD−SPY correlation decreases
from 0.8768 to 0.0806.

GLD−USO correlation changes from −0.3684
to 0.1348.

These differences demonstrate the sensitivity
of correlation estimates to sample selection
and observation period.

## 7. Portfolio Risk Methodology

Sample daily portfolio variance:

sₚ² = wᵀ Σ w

Daily portfolio volatility:

sₚ = √(sₚ²)

Annualised portfolio volatility:

sₐ = sₚ × √252

Percentage-based annualised volatility:

Annualised volatility (%) = sₐ × 100

Volatility headroom (percentage points):

Headroom = 10 − Annualised volatility (%)

Portfolio variance is independently verified
against the sample variance of daily weighted
portfolio returns.

## 8. Empirical Portfolio Results

| Portfolio | Deployment (USD m) | Daily Volatility (%) | Annualised Volatility (%) | Headroom (pp) |
|−−−|−−−:|−−−:|−−−:|−−−:|
| Minimum deployment | 15.0 | 0.4711 | 7.4778 | 2.5222 |
| Baseline | 15.5 | 0.4799 | 7.6187 | 2.3813 |
| Allocation 1 | 18.0 | 0.4965 | 7.8816 | 2.1184 |
| Allocation 2 | 18.0 | 0.5111 | 8.1130 | 1.8870 |
| Allocation 3 | 18.0 | 0.5028 | 7.9816 | 2.0184 |

All five portfolios satisfy the illustrative
10% annualised volatility criterion based
on the historical estimates.

## 9. Minimum Versus Maximum Deployment

The minimum−deployment portfolio holds
USD 6.5 million in USO.

The baseline maximum−deployment portfolio
holds USD 7 million in USO.

Additional deployment = USD 0.5 million.

Change in estimated annualised volatility:

7.6187% − 7.4778% = 0.1409 percentage points.

The additional deployment remains within
the illustrative historical volatility ceiling.

However, investment desirability depends on
the expected benefits and risks of the
additional crude oil exposure.

## 10. Portfolio Ranking

The minimum−deployment portfolio exhibits
the lowest estimated historical volatility.

Allocation 1 exhibits the lowest estimated
volatility among the three evaluated
USD 18 million deployment portfolios.

The ranking of Allocations 2 and 3 reverses
when moving from the five−day sample to
the complete historical sample.

The analysis does not establish a globally
minimum−volatility allocation.

## 11. Computational Verification

The matrix−based variance calculations agree
with variance calculated directly from weighted
daily portfolio returns.

The computational five−day volatility estimates
also reproduce the manual calculations.

The methodology is implemented in:

r/portfolio_risk.R

## 12. Limitations

Historical volatility does not guarantee
future volatility or mandate compliance.

Square−root−of−time annualisation assumes
serially uncorrelated returns and constant
daily variance.

Fixed portfolio weights represent hypothetical
constant−weight exposures rather than actual
fund performance.

Volatility is not a maximum loss measure.

Stress testing and security−specific investment
research are necessary to complement the
historical risk estimates.
