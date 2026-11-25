# MACROCAP

### A Quantitative Capital-Capacity, Liquidity and Mandate-Resilience Engine for Discretionary Macro Funds

## Research Overview

MACROCAP is an independent applied finance research
project investigating how discretionary global macro
funds can accommodate and deploy additional investor
capital while satisfying financial, liquidity and
portfolio risk constraints.

The research integrates financial mathematics,
portfolio management, statistical analysis, financial
econometrics and security-specific investment research
to support discretionary portfolio allocation decisions.

## Research Problem

An increase in assets under management does not
necessarily translate into an equivalent increase in
deployable investment capital.

Portfolio managers must consider cash reserve
requirements, market liquidity, concentration limits
and portfolio risk when determining how much additional
capital can be invested.

Furthermore, a financially feasible allocation may not
necessarily represent a desirable investment decision.

MACROCAP examines these challenges through an integrated
quantitative and investment research framework.

## Research Objectives

- Evaluate the impact of investor capital flows on
  fund NAV and available cash.
- Estimate capital deployment capacity.
- Identify binding financial and portfolio constraints.
- Formulate constrained capital allocation problems.
- Assess portfolio risk and mandate resilience.
- Examine historical asset relationships through
  foundational financial econometrics.
- Conduct security-specific investment research.
- Develop evidence-based portfolio recommendations.

## Research Methodology

The research adopts a mathematics-first approach,
supported by Python and R where computational analysis
provides meaningful analytical value.

| Methodology | Application |
|---|---|
| Financial mathematics | Fund accounting and capital capacity |
| Linear programming | Constrained capital allocation |
| Descriptive statistics | Historical return and risk analysis |
| Matrix algebra | Covariance and portfolio variance |
| Scenario analysis | Portfolio stress testing |
| Financial econometrics | OLS regression and statistical inference |
| Fundamental research | Security selection and macroeconomic analysis |

## Portfolio Framework

The research uses a hypothetical USD 40 million
long-only, unleveraged discretionary global macro fund.

| Security | Market Exposure |
|---|---|
| FXE | Euro currency |
| GLD | Gold |
| SPY | US large-cap equities |
| USO | Crude oil futures-based exposure |
| Cash | Liquidity reserves |

Synthetic portfolio assumptions are distinguished
from historical market observations.

## Research Structure

| Phase | Research Component |
|---|---|
| 01 | Investor Capital and Fund Accounting |
| 02 | Capital Capacity and Liquidity |
| 03 | Constrained Capital Allocation |
| 04 | Portfolio Risk and Mandate Resilience |
| 05 | Foundational Financial Econometrics |
| 06 | Security-Specific Investment Research |
| 07 | Research and Reporting Technology |
| 08 | Investment Research and PM Recommendations |

## Key Research Findings

### Phase 01 — Investor Capital and Fund Accounting

Five synthetic investor capital flow scenarios
were evaluated under a 10%–15% cash mandate.

| Scenario | Adjusted NAV | Feasible Net Deployment |
|---|---:|---:|
| Moderate inflow | USD 45m | USD 2.25m to USD 4.50m |
| Large inflow | USD 60m | USD 15.00m to USD 18.00m |
| Net outflow | USD 38m | -USD 3.70m to -USD 1.80m |
| Redemption pressure | USD 34m | -USD 7.10m to -USD 5.40m |
| Balanced flows | USD 40m | -USD 2.00m to USD 0.00m |

Negative net deployment represents securities
liquidation.

A separate hypothetical market shock generated
a portfolio return of -6%, increasing the cash
weight from 15.00% to 15.96%.

A minimum corrective securities purchase of
USD 540,000 restored cash mandate compliance.

These findings establish financial feasibility
under the cash mandate alone. Additional market
liquidity, concentration and risk constraints
will be incorporated in subsequent phases.

### Phase 02 — Capital Capacity and Liquidity

The introduction of market liquidity and portfolio
concentration constraints reduces maximum feasible
deployment from USD 18 million to USD 15.5 million.

The resulting feasible deployment range is
USD 15 million to USD 15.5 million.

| Execution Scenario | Maximum Deployment | Feasibility |
|---|---:|---|
| Normal - 3 days | USD 15.50m | Feasible |
| Stressed - 3 days | USD 13.40m | Infeasible |
| Stressed - 4 days | USD 16.20m | Feasible |
| Stressed - 5 days | USD 18.00m | Feasible |

A hypothetical 20% decline in market trading volume
creates a deployment shortfall of USD 1.6 million
under the baseline three-day execution horizon.

Extending the execution horizon to four trading days
restores feasibility under the specified assumptions.

The results demonstrate the importance of evaluating
cash availability, security-level liquidity and
concentration restrictions simultaneously.

### Phase 03 — Constrained Capital Allocation

- Formulated the capital deployment problem using
  linear programming.
- Established a unique baseline maximum-deployment
  allocation of USD 15.5 million.
- Identified binding liquidity, concentration and
  cash constraints.
- Implemented a reusable Python optimisation model
  using SciPy.
- Verified six synthetic financial scenarios.
- Demonstrated the existence of alternative optimal
  allocations with different portfolio exposures.
- Established that increasing investor subscriptions
  from USD 20 million to USD 25 million creates a
  USD 2.5 million deployment shortfall under normal
  three-day liquidity conditions.

The optimisation model evaluates deployment capacity,
rather than expected returns or risk-adjusted
investment performance.

### Supporting Analysis

- [Investor Capital and Fund Accounting](financial_analysis/fund_accounting.md)

- [Academic Research Manuscript](research/manuscript.md)

- [Capital Capacity and Liquidity Analysis](financial_analysis/capital_capacity_liquidity.md)

## Research Documentation

- [Research Baseline](PROJECT_BASELINE.md)

- [Mathematical Exercise 01](mathematical_appendix/exercise_01.md)

- [Mathematical Exercise 02](mathematical_appendix/exercise_02.md)

- [Mathematical Exercise 03](mathematical_appendix/exercise_03.md)

- [Constrained Capital Allocation](financial_analysis/constrained_capital_allocation.md)

- [Exercise 04 — Linear Programming Formulation](mathematical_appendix/exercise_04.md)

- [Exercise 05 — Manual Optimisation](mathematical_appendix/exercise_05.md)

- [Python Capital Allocation Model](python/capital_allocation.py)

- [Computational Scenario Results](financial_analysis/phase_03_solver_output.txt)

Additional research documents will be incorporated
as the study progresses.

## Investment Decision Framework

MACROCAP distinguishes between two fundamental
investment management questions:

1. How much capital can the fund deploy?
2. How much capital should the fund deploy?

Quantitative analysis establishes financial
feasibility, while security-specific research and
discretionary investment judgment determine the
desirability of proposed allocations.

## Research Status

Phase 01 — Investor Capital and Fund Accounting:
Completed.

Phase 02 — Capital Capacity and Liquidity:
Analysis completed.

Phase 03 — Constrained Capital Allocation:
Pending.

## Research Disclaimer

MACROCAP is an independent educational and applied
financial research project based on a hypothetical
fund structure. It does not represent an operating
investment fund or constitute investment advice.
