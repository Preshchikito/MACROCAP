# MACROCAP

### A Quantitative Capital-Capacity, Liquidity and Mandate-Resilience Engine for Discretionary Macro Funds

**Author:** Chijioke Precious Chukwuebuka
**Year:** 2026
**Research Type:** Independent Applied Finance Research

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
- Assess historical portfolio risk and diversification.
- Evaluate portfolio resilience under hypothetical
  and historical market stress.
- Investigate feasible mandate remediation strategies.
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
| Sensitivity analysis | Capital capacity and mandate buffers |
| Financial econometrics | OLS regression and statistical inference |
| Fundamental research | Security selection and macroeconomic analysis |

The methodologies are introduced progressively
according to their relevance to the research problem.

## Portfolio Framework

The research uses a hypothetical initial USD 40 million
long-only, unleveraged discretionary global macro fund.

| Security | Market Exposure |
|---|---|
| FXE | Euro currency |
| GLD | Gold |
| SPY | US large-cap equities |
| USO | Crude oil futures-based exposure |
| Cash | Liquidity reserves |

### Portfolio Mandate

| Restriction | Requirement |
|---|---|
| Portfolio direction | Long-only |
| Fund-level leverage | None |
| Cash allocation | 10%–15% of NAV |
| FXE concentration | Maximum 40% of NAV |
| GLD concentration | Maximum 25% of NAV |
| SPY concentration | Maximum 20% of NAV |
| USO concentration | Maximum 15% of NAV |
| Daily market participation | Maximum 5% of assumed ADV |
| Annualised portfolio volatility | Illustrative maximum of 10% |

The fund holdings, investor capital flows, liquidity
parameters and mandate restrictions are hypothetical
research assumptions.

Synthetic portfolio assumptions are distinguished
from historical market observations.

## Historical Market Data

Historical adjusted closing prices for FXE, GLD,
SPY and USO were retrieved from Yahoo Finance using
R and quantmod.

| Parameter | Specification |
|---|---|
| Data provider | Yahoo Finance |
| Retrieval date | November 25, 2026 |
| R package | quantmod 0.4.29 |
| Price field | Adjusted closing price |
| Price period | December 30, 2022 – December 31, 2025 |
| Return period | January 3, 2023 – December 31, 2025 |
| Price observations per security | 753 |
| Return observations per security | 752 |
| Total individual security returns | 3,008 |
| Return methodology | Simple daily returns |
| Missing observations reported | None |

The first five daily returns are used for manual
mathematical demonstrations.

The complete historical dataset is used for the
primary empirical portfolio risk analysis.

Historical market data are retained locally pending
redistribution review.

## Research Structure

| Phase | Research Component |
|---|---|
| 01 | Investor Capital and Fund Accounting |
| 02 | Capital Capacity and Liquidity |
| 03 | Constrained Capital Allocation |
| 04 | Portfolio Risk and Mandate Resilience |
| 05 | Foundational Financial Econometrics |
| 06 | Security-Specific Investment Research |
| 07 | Portfolio Manager Recommendation |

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

Negative net deployment represents net securities
liquidation.

A separate hypothetical market shock generated
a portfolio return of -6%, increasing the cash
weight from 15.00% to 15.96%.

A minimum corrective securities purchase of
USD 540,000 restored cash mandate compliance.

These findings establish financial feasibility
under the cash mandate alone.

Market liquidity, concentration and portfolio risk
constraints are incorporated in subsequent phases.

### Phase 02 — Capital Capacity and Liquidity

The introduction of market liquidity and portfolio
concentration constraints reduces maximum feasible
deployment from USD 18 million to USD 15.5 million.

The resulting feasible deployment range is
USD 15 million to USD 15.5 million.

| Execution Scenario | Maximum Deployment Capacity | Feasibility |
|---|---:|---|
| Normal — 3 days | USD 15.50m | Feasible |
| Stressed — 3 days | USD 13.40m | Infeasible |
| Stressed — 4 days | USD 16.20m | Feasible |
| Stressed — 5 days | USD 18.00m | Feasible |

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
  cash constraints across evaluated scenarios.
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

### Phase 04 — Portfolio Risk and Mandate Resilience

Phase 04 extends the capital allocation framework
through historical portfolio risk estimation,
macroeconomic stress testing and passive mandate
breach remediation.

#### Historical Security Risk

| Security | Mean Daily Return (%) | Annualised Volatility (%) |
|---|---:|---:|
| FXE | 0.0197 | 7.2672 |
| GLD | 0.1182 | 16.3262 |
| SPY | 0.0868 | 15.3433 |
| USO | 0.0156 | 29.6124 |

USO exhibits the highest standalone volatility,
while FXE exhibits the lowest over the historical
observation period.

#### Historical Diversification

The historical correlation between GLD and SPY
is 0.0806 across the full 752-day dataset,
compared with 0.8768 in the five-day sample.

GLD-USO correlation changes from -0.3684 in
the five-day sample to 0.1348 across the full
historical dataset.

These differences demonstrate the sensitivity
of correlation estimates to sample selection
and observation period.

#### Empirical Portfolio Volatility

| Portfolio | Deployment (USD m) | Annualised Volatility (%) | Risk Headroom (pp) |
|---|---:|---:|---:|
| Minimum deployment | 15.0 | 7.4778 | 2.5222 |
| Baseline | 15.5 | 7.6187 | 2.3813 |
| Allocation 1 | 18.0 | 7.8816 | 2.1184 |
| Allocation 2 | 18.0 | 8.1130 | 1.8870 |
| Allocation 3 | 18.0 | 7.9816 | 2.0184 |

All five evaluated portfolios satisfy the
illustrative 10% annualised volatility ceiling
based on historical estimates.

The minimum-deployment portfolio exhibits the
lowest estimated volatility.

Allocation 1 exhibits the lowest estimated
volatility among the three evaluated USD 18
million deployment alternatives.

The analysis does not establish a globally
minimum-volatility allocation.

Deploying the additional USD 0.5 million
into USO under the baseline execution scenario
increases estimated annualised volatility
by 0.1409 percentage points.

#### Hypothetical Macroeconomic Stress Testing

| Scenario | Baseline Return (%) | Allocation 1 Return (%) |
|---|---:|---:|
| Growth shock | -4.3417 | -4.7500 |
| USD strengthening | -5.1333 | -5.4167 |
| Inflation and oil supply shock | 0.4000 | 0.1500 |

The baseline portfolio produces more favourable
financial outcomes across the three specified
hypothetical scenarios.

All six portfolio-scenario combinations
produce GLD concentration breaches.

Allocation 1 additionally breaches its
minimum cash restriction under the inflation
and oil supply shock.

These results demonstrate that historical
volatility compliance does not guarantee
mandate resilience under market stress.

#### Historical Stress Event Analysis

The lowest hypothetical fixed-weight daily
return for both evaluated portfolios within
the historical dataset occurs on April 4, 2025.

| Measure | Baseline | Allocation 1 |
|---|---:|---:|
| Portfolio return (%) | -2.4707 | -2.6256 |
| Portfolio loss (USD m) | 1.482442 | 1.575380 |
| GLD concentration (%) | 25.0337 | 25.0735 |
| Mandate breach | GLD | GLD |

Both portfolios experience passive GLD
concentration breaches despite a decline
in the absolute value of GLD.

This occurs because GLD depreciates less
than the aggregate portfolio, increasing
its relative portfolio weight.

#### Mandate Remediation

Under the baseline growth shock, restoring
cash and concentration compliance requires
a GLD sale of USD 1.40125 million and an
illustrative SPY purchase of USD 1.292 million.

The specified remediation requires two trading
days under stressed liquidity assumptions.

Under Allocation 1's inflation shock, a single
GLD sale of USD 0.5775 million restores both
cash and concentration compliance within one
assumed trading day.

Alternative GLD target weights of 23%, 24%
and 25% demonstrate the trade-off between
transaction size, investment exposure and
concentration resilience.

The analysis establishes end-of-horizon cash
and concentration compliance under simplified
execution assumptions, rather than continuous
compliance during remediation.

### Phase 05 — Financial Econometrics and Historical Return Sensitivity

This phase investigates historical asset return relationships and their implications for discretionary macro portfolio management.

The analysis uses 752 aligned daily return observations covering January 2023 to December 2025.

Key analytical components include:

- Manual ordinary least squares regression calculations.
- Residual analysis and coefficient of determination.
- Hypothesis testing and confidence intervals.
- Full historical regression estimation in R.
- Regression diagnostics and Newey–West robust inference.
- Influential observation sensitivity analysis.
- Annual relationship stability assessment.
- Regression-based portfolio sensitivity calculations.

#### Principal Findings

| Model | Estimated Slope | R² | Robust Significance at 5% |
|---|---:|---:|---|
| GLD on FXE | 0.905478 | 0.162451 | Yes |
| GLD on SPY | 0.085721 | 0.006490 | No |
| USO on SPY | 0.367005 | 0.036160 | Yes |
| SPY on FXE | 0.142222 | 0.004538 | No |

The GLD-on-FXE relationship remains positive and statistically significant across all three calendar years.

The GLD-on-SPY relationship loses statistical significance after applying robust standard errors. Its estimated slope also decreases by approximately 55.15% when the most influential observation is excluded.

Under a hypothetical two-percentage-point decline in SPY returns, the candidate portfolios exhibit the following partial equity sensitivity impacts:

| Portfolio | Estimated Partial Impact | Partial NAV Impact |
|---|---:|---:|
| Baseline | −$287,097.00 | −0.4785% |
| Allocation 1 | −$317,097.00 | −0.5285% |
| Allocation 2 | −$324,437.10 | −0.5407% |

These findings supplement the capital capacity, liquidity and portfolio risk assessments. They do not independently determine the preferred portfolio allocation or represent forecasts of future investment performance.

### Phase 06 — Security-Specific Investment Research

Security-specific research was conducted for FXE, GLD, SPY and USO using macroeconomic evidence, historical quantitative analysis and hypothetical investment scenarios.

| Security | Investment Outlook | Individual Preferred Holding |
|---|---|---:|
| FXE | Cautiously bearish to neutral | USD 16m |
| GLD | Neutral | USD 14m |
| SPY | Cautiously bullish | USD 11m |
| USO | Cautiously bearish | USD 7m |

The combined individual recommendations require USD 12 million of deployment, below the minimum required deployment of USD 15 million.

Four candidate portfolios were subsequently evaluated.

### Phase 07 — Portfolio Manager Recommendation

Following the integrated portfolio analysis, Candidate 1B
was selected as the preferred allocation based on financial
feasibility, historical risk, security-specific research
and mandate resilience.

#### Recommended Portfolio — Candidate 1B

| Security | Final Holding | Portfolio Weight |
|---|---:|---:|
| FXE | USD 19m | 31.67% |
| GLD | USD 14m | 23.33% |
| SPY | USD 11.5m | 19.17% |
| USO | USD 7m | 11.67% |
| Cash | USD 8.5m | 14.17% |
| Total NAV | USD 60m | 100% |

| Measure | Result |
|---|---:|
| Capital deployment | USD 15.5m |
| Percentage of new capital deployed | 77.5% |
| Annualised volatility | 7.5520% |
| Stressed execution period | 5 trading days |
| Post-deployment cash and concentration compliance | Satisfied |
| Historical volatility ceiling compliance | Satisfied |

Individual displayed portfolio weights may sum to
100.01% because of rounding.

#### Stress Testing Findings

| Scenario | Portfolio P/L | Portfolio Return |
|---|---:|---:|
| Growth slowdown | −USD 2.805m | −4.6750% |
| Strong US dollar | −USD 3.130m | −5.2167% |
| Inflation shock | +USD 0.120m | +0.2000% |

Candidate 1B reduces allocation breach occurrences from three to one relative to Candidate 1 across the specified stress scenarios.

The improvement is achieved by reducing the initial cash allocation below its maximum permitted weight.

The recommendation accepts slightly higher estimated volatility in exchange for improved cash allocation resilience.

The preferred allocation remains conditional on the hypothetical mandate, historical risk estimates and synthetic liquidity assumptions.

## Research Documentation

### Research Foundation

- [Research Baseline](PROJECT_BASELINE.md)

- [Academic Research Manuscript](research/manuscript.md)

- [Academic Research Manuscript (PDF)](research/MACROCAP_Academic_Manuscript.pdf)

### Financial Analysis

- [Investor Capital and Fund Accounting](financial_analysis/fund_accounting.md)

- [Capital Capacity and Liquidity Analysis](financial_analysis/capital_capacity_liquidity.md)

- [Constrained Capital Allocation](financial_analysis/constrained_capital_allocation.md)

- [Portfolio Risk and Mandate Resilience](financial_analysis/portfolio_risk_mandate_resilience.md)

- [Financial Econometrics and Historical Return Sensitivity](financial_analysis/financial_econometrics.md)

### Mathematical Appendix

| Exercise | Research Component |
|---|---|
| [Exercise 01](mathematical_appendix/exercise_01.md) | Investor capital and fund accounting |
| [Exercise 02](mathematical_appendix/exercise_02.md) | Liquidity-constrained capital capacity |
| [Exercise 03](mathematical_appendix/exercise_03.md) | Concentration constraints and liquidity stress |
| [Exercise 04](mathematical_appendix/exercise_04.md) | Linear programming formulation |
| [Exercise 05](mathematical_appendix/exercise_05.md) | Manual optimisation and constraint analysis |
| [Exercise 06](mathematical_appendix/exercise_06.md) | Historical security statistics, covariance and correlation |
| [Exercise 07](mathematical_appendix/exercise_07.md) | Portfolio variance and volatility |
| [Exercise 08](mathematical_appendix/exercise_08.md) | Empirical portfolio volatility and mandate compliance |
| [Exercise 09](mathematical_appendix/exercise_09.md) | Portfolio stress testing and mandate remediation |
| [Exercise 10](mathematical_appendix/exercise_10.md) | Ordinary least squares and residual analysis |
| [Exercise 11](mathematical_appendix/exercise_11.md) | Statistical inference and confidence intervals |
| [Exercise 12](mathematical_appendix/exercise_12.md) | Regression-based portfolio sensitivity |

### Security Research and Portfolio Recommendations

- [Investment Research Framework](investment_research/research_framework.md)

- [FXE Investment Research](investment_research/fxe_research.md)

- [GLD Investment Research](investment_research/gld_research.md)

- [SPY Investment Research](investment_research/spy_research.md)

- [USO Investment Research](investment_research/uso_research.md)

- [Integrated Portfolio Analysis](investment_research/integrated_portfolio_analysis.md)

- [Portfolio Manager Investment Recommendation](investment_research/pm_recommendation.md)

### Computational Implementation

| Script | Application |
|---|---|
| [capital_allocation.py](python/capital_allocation.py) | Constrained capital allocation and scenario analysis |
| [historical_data.R](r/historical_data.R) | Historical price retrieval, validation and return calculation |
| [portfolio_risk.R](r/portfolio_risk.R) | Historical statistics, covariance and portfolio volatility |
| [historical_stress.R](r/historical_stress.R) | Historical stress-event identification and scenario replay |
| [historical_regression.R](r/historical_regression.R) | Historical regression, statistical inference and relationship stability |

### Computational Evidence

- [Phase 03 Optimisation Results](financial_analysis/phase_03_solver_output.txt)
- [Phase 04 Historical Risk and Stress Results](financial_analysis/phase_04_r_output.txt)
- [Phase 05 Historical Regression Results](financial_analysis/phase_05_r_output.txt)

## Computational Reproduction

### Python Environment

The constrained capital allocation model requires
Python and the dependencies specified in
requirements.txt.

Install the required dependencies from the
project root:

```bash
python -m pip install -r requirements.txt
```

Execute the capital allocation model:

```bash
python python/capital_allocation.py
```

### R Environment

The historical data retrieval and financial econometrics
implementations require the following R packages:

- quantmod
- lmtest
- sandwich

Install the required packages within the R console:

```r
install.packages(
    c("quantmod", "lmtest", "sandwich"),
    repos = "https://cloud.r-project.org"
)
```

Set the R working directory to the project root.

Create the local historical data directory
if it does not already exist:

```r
dir.create("data/historical", recursive = TRUE, showWarnings = FALSE)
```

The data retrieval script should be executed when
reconstructing the historical dataset in a fresh
research environment.

Where the original downloaded dataset is available,
retain it and execute only the subsequent risk,
stress and regression scripts.

Re-running the retrieval script may overwrite the
original dataset with revised provider observations.

Execute the historical analysis scripts in
the following order:

```r
source("r/historical_data.R")
source("r/portfolio_risk.R")
source("r/historical_stress.R")
source("r/historical_regression.R")
```

Historical data retrieval requires an internet
connection and continued access to the market
data provider.

The subsequent risk, stress and regression scripts
operate on the locally saved historical return dataset
at `data/historical/daily_returns.csv`.

The historical regression implementation reproduces
OLS estimation, statistical inference, numerical
diagnostics, Newey–West robust inference, influential
observation analysis and annual relationship comparisons.

Downloaded historical data are excluded from
the repository pending redistribution review.

Historical data provider revisions may affect
subsequent reproduction results.

## Investment Decision Framework

MACROCAP distinguishes between two fundamental
investment management questions:

1. How much capital can the fund deploy?
2. How much capital should the fund deploy?

The first question concerns financial feasibility,
capital capacity and mandate constraints.

The second question requires consideration of
expected investment outcomes, portfolio risk,
stress resilience and discretionary investment
judgement.

The integrated investment decision framework
considers:

- Investor capital flows and available cash.
- Market liquidity and execution capacity.
- Security concentration restrictions.
- Constrained portfolio allocation.
- Historical portfolio volatility.
- Diversification and asset relationships.
- Hypothetical and historical stress losses.
- Passive mandate breach vulnerability.
- Remediation capacity and concentration buffers.
- Macroeconomic conditions and investment theses.
- Security-specific expected benefits and risks.

Quantitative analysis supports investment
decisions without replacing discretionary
portfolio management judgement.

## Research Limitations

The portfolio holdings, investor flows, mandate
restrictions and liquidity parameters are
hypothetical research assumptions.

Historical adjusted-price returns are subject
to market data provider limitations.

Historical volatility and correlation estimates
do not guarantee future market behaviour.

Fixed-weight portfolio calculations do not
represent realised fund performance.

Square-root-of-time volatility annualisation
assumes serially uncorrelated returns and
stable daily variance.

Hypothetical stress scenarios are not forecasts
or estimates of event probability.

Historical stress observations do not establish
maximum possible future losses.

Remediation calculations assume constant
execution prices and exclude transaction costs,
slippage and market impact.

The research distinguishes financial feasibility
from investment desirability.

Security-specific investment outlooks are conditional on the economic information available at the November 26, 2026 research cut-off.

The recommended portfolio is preferred among the alternatives examined and does not represent a globally optimal allocation.

The reduction in allocation breach occurrences applies only to the specified hypothetical stress scenarios.

## Research Status

| Phase | Research Component | Status |
|---|---|---|
| 01 | Investor Capital and Fund Accounting | Completed |
| 02 | Capital Capacity and Liquidity | Completed |
| 03 | Constrained Capital Allocation | Completed |
| 04 | Portfolio Risk and Mandate Resilience | Completed |
| 05 | Foundational Financial Econometrics | Completed |
| 06 | Security-Specific Investment Research | Completed |
| 07 | Portfolio Manager Recommendation | Completed |

## Suggested Citation

Chijioke, P. C. (2026). *MACROCAP: A Quantitative Capital-Capacity, Liquidity and Mandate-Resilience Engine for Discretionary Macro Funds*. Independent research manuscript.

https://github.com/Preshchikito/MACROCAP

## Research Disclaimer

MACROCAP is an independent educational and applied
financial research project based on a hypothetical
fund structure.

It does not represent an operating investment
fund, actual fund performance or an offer to
manage investor capital.

The research does not constitute investment advice.
