# Mathematical Exercise 09 — Portfolio Stress Testing and Mandate Remediation

## 1. Objective

Evaluate portfolio resilience under hypothetical
and historical market shocks, identify passive
mandate breaches and investigate feasible
remediation strategies.

## 2. Initial Portfolio Holdings

All monetary amounts are expressed in USD millions.

| Asset | Baseline | Allocation 1 |
|−−−|−−−:|−−−:|
| FXE | 19.0 | 20.0 |
| GLD | 15.0 | 15.0 |
| SPY | 10.5 | 12.0 |
| USO | 7.0 | 7.0 |
| Cash | 8.5 | 6.0 |
| NAV | 60.0 | 60.0 |

## 3. Hypothetical Stress Scenarios

| Security | Growth Shock | USD Strengthening | Inflation and Oil Supply Shock |
|−−−|−−−:|−−−:|−−−:|
| FXE | −2% | −5% | −3% |
| GLD | +5% | −3% | +4% |
| SPY | −15% | −8% | −8% |
| USO | −20% | −12% | +15% |
| Cash | 0% | 0% | 0% |

The shocks represent hypothetical research
assumptions rather than market forecasts.

Each scenario is evaluated independently.

## 4. Stress Calculation Methodology

Shock returns are converted from percentages
to decimal values before calculating profit
or loss.

Let Vᵢ represent the initial holding of security i
and rᵢ represent its assumed shock return.

Security profit/loss = Vᵢ × rᵢ

Post-shock holding = Initial holding + Profit/loss

Total portfolio profit/loss = ∑ᵢ₌₁ⁿ (Vᵢ × rᵢ)

Post-shock NAV = Initial NAV + Total profit/loss

Portfolio stress return (%) =
(Total profit/loss ÷ Initial NAV) × 100

Post-shock weight (%) =
(Post-shock holding ÷ Post-shock NAV) × 100

## 5. Hypothetical Stress Results

| Portfolio | Scenario | P÷L (USD m) | NAV (USD m) | Return (%) |
|−−−|−−−|−−−:|−−−:|−−−:|
| Baseline | Growth | −2.605 | 57.395 | −4.3417 |
| Baseline | USD | −3.080 | 56.920 | −5.1333 |
| Baseline | Inflation | 0.240 | 60.240 | 0.4000 |
| Allocation 1 | Growth | −2.850 | 57.150 | −4.7500 |
| Allocation 1 | USD | −3.250 | 56.750 | −5.4167 |
| Allocation 1 | Inflation | 0.090 | 60.090 | 0.1500 |

## 6. Post−Shock Portfolio Weights

All weights are expressed as percentages.

| Portfolio and Scenario | FXE | GLD | SPY | USO | Cash |
|−−−|−−−:|−−−:|−−−:|−−−:|−−−:|
| Baseline — Growth | 32.4419 | 27.4414 | 15.5501 | 9.7569 | 14.8097 |
| Baseline — USD | 31.7112 | 25.5622 | 16.9712 | 10.8222 | 14.9332 |
| Baseline — Inflation | 30.5943 | 25.8964 | 16.0359 | 13.3632 | 14.1102 |
| Allocation 1 — Growth | 34.2957 | 27.5591 | 17.8478 | 9.7988 | 10.4987 |
| Allocation 1 — USD | 33.4802 | 25.6388 | 19.4537 | 10.8546 | 10.5727 |
| Allocation 1 — Inflation | 32.2849 | 25.9611 | 18.3724 | 13.3966 | 9.9850 |

## 7. Passive Mandate Breaches

| Portfolio and Scenario | Breached Restrictions |
|−−−|−−−|
| Baseline — Growth | GLD concentration |
| Baseline — USD | GLD concentration |
| Baseline — Inflation | GLD concentration |
| Allocation 1 — Growth | GLD concentration |
| Allocation 1 — USD | GLD concentration |
| Allocation 1 — Inflation | GLD concentration and minimum cash |

GLD breaches its 25% concentration ceiling
in all six hypothetical stress cases.

Allocation 1 additionally breaches its
10% minimum cash restriction under the
inflation and oil supply shock.

Historical volatility compliance therefore
does not guarantee concentration or
cash compliance under market stress.

## 8. Remediation Case A — Baseline Growth Shock

Post−shock NAV = 57.395

Post−shock GLD holding = 15.750

Maximum permitted GLD holding:

57.395 × 0.25 = 14.34875

Minimum required GLD sale:

15.750 − 14.34875 = 1.40125

Cash following the GLD sale:

8.500 + 1.40125 = 9.90125

Maximum permitted cash:

57.395 × 0.15 = 8.60925

Minimum required cash redeployment:

9.90125 − 8.60925 = 1.29200

An illustrative remediation purchases SPY
using the required redeployment amount.

| Asset | Before | Transaction | After |
|−−−|−−−:|−−−:|−−−:|
| FXE | 18.62000 | 0 | 18.62000 |
| GLD | 15.75000 | −1.40125 | 14.34875 |
| SPY | 8.92500 | 1.29200 | 10.21700 |
| USO | 5.60000 | 0 | 5.60000 |
| Cash | 8.50000 | 0.10925 | 8.60925 |
| NAV | 57.39500 | 0 | 57.39500 |

The resulting portfolio satisfies all cash
and concentration restrictions.

## 9. Remediation Liquidity Assessment

The hypothetical stressed daily trading
capacities are:

| Security | Daily Capacity (USD m) |
|−−−|−−−:|
| FXE | 0.8 |
| GLD | 2.0 |
| SPY | 1.2 |
| USO | 0.8 |

The same participation limits are assumed
to apply to purchases and sales.

The GLD sale requires one trading day.

The SPY purchase requires two trading days.

With overlapping transactions, the specified
remediation can be completed within two
trading days under constant−price assumptions.

This establishes end−of−horizon compliance,
not continuous compliance during execution.

## 10. Remediation Case B — Allocation 1 Inflation Shock

Post−shock NAV = 60.0900

Post−shock GLD holding = 15.6000

Maximum permitted GLD holding:

60.0900 × 0.25 = 15.0225

Minimum GLD sale:

15.6000 − 15.0225 = 0.5775

Minimum permitted cash:

60.0900 × 0.10 = 6.0090

Initial cash shortfall:

6.0090 − 6.0000 = 0.0090

Cash following the GLD sale:

6.0000 + 0.5775 = 6.5775

Corrected GLD weight = 25.0000%

Corrected cash weight = 10.9461%

A single GLD sale restores both cash
and concentration compliance.

No additional security purchase is required.

Execution requires one trading day under
the specified stressed liquidity assumptions.

## 11. Concentration Buffer Sensitivity

| GLD Target | Sale (USD m) | Final Cash (%) | GLD Buffer (pp) | Days |
|−−−|−−−:|−−−:|−−−:|−−−:|
| 25% | 0.5775 | 10.9461 | 0 | 1 |
| 24% | 1.1784 | 11.9461 | 1 | 1 |
| 23% | 1.7793 | 12.9461 | 2 | 1 |

All three alternatives satisfy cash and
concentration requirements.

Larger concentration buffers reduce
immediate exposure to repeated GLD
concentration breaches but require
larger sales and reduce gold exposure.

## 12. Historical Stress Event

Historical return period:

January 3, 2023 to December 31, 2025.

Observations: 752 trading days.

Both evaluated portfolios recorded their
lowest hypothetical fixed−weight daily
return on April 4, 2025.

Historical security returns:

| Security | Daily Return (%) |
|−−−|−−−:|
| FXE | −0.512321 |
| GLD | −2.339226 |
| SPY | −5.854299 |
| USO | −5.993082 |

## 13. Historical Scenario Replay

| Measure | Baseline | Allocation 1 |
|−−−|−−−:|−−−:|
| Profit÷loss (USD m) | −1.482442 | −1.575380 |
| Post−shock NAV (USD m) | 58.517558 | 58.424620 |
| Portfolio return (%) | −2.4707 | −2.6256 |
| FXE weight (%) | 32.3025 | 34.0568 |
| GLD weight (%) | 25.0337 | 25.0735 |
| SPY weight (%) | 16.8929 | 19.3369 |
| USO weight (%) | 11.2453 | 11.2632 |
| Cash weight (%) | 14.5256 | 10.2696 |
| Mandate breach | GLD | GLD |

Both portfolios experience passive GLD
concentration breaches despite negative
gold returns.

GLD depreciates less than the total portfolio,
causing its relative portfolio weight to increase.

Approximate minimum GLD remediation sales:

Baseline: USD 19,727.

Allocation 1: USD 42,961.

Both sales restore cash and concentration
compliance under constant−price and
zero−transaction−cost assumptions.

## 14. Financial Interpretation

The baseline portfolio experiences smaller
losses than Allocation 1 under both adverse
hypothetical scenarios and the identified
historical stress event.

Portfolio weights, relative price movements
and mandate buffers jointly influence
portfolio resilience.

Maximum capital deployment and historical
volatility compliance are insufficient as
standalone investment decision criteria.

## 15. Limitations and Reproducibility

Hypothetical stress returns are not forecasts.

Historical scenario replay does not represent
actual fund performance or maximum future loss.

Remediation calculations exclude transaction
costs, slippage and subsequent price movements.

The analysis does not establish continuous
mandate compliance during execution or
re−estimate post−remediation volatility.

The acceptability of delayed remediation
depends on authorised cure periods.

Historical scenario replay is implemented in:

r÷historical_stress.R
