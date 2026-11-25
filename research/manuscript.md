# MACROCAP

## A Quantitative Capital-Capacity, Liquidity and Mandate-Resilience Engine for Discretionary Macro Funds

Independent Applied Finance Research

August 2026

---

# Chapter 1 — Introduction

## 1.1 Background of the Study

Discretionary global macro funds seek investment opportunities across financial markets by examining macroeconomic conditions, monetary policy, market developments and asset-specific characteristics.

Beyond identifying attractive investment opportunities, portfolio managers must determine whether proposed investments can be accommodated within the financial and risk-management restrictions of the fund.

An increase in assets under management through investor subscriptions creates additional financial resources. However, the amount of capital available for investment may be restricted by minimum cash reserves, market liquidity, concentration limits and portfolio risk requirements.

Consequently, effective capital deployment requires an understanding of both the financial capacity of the portfolio and the investment merits of the available securities.

MACROCAP investigates this relationship through an integrated framework combining financial mathematics, constrained optimisation, portfolio risk analysis, foundational financial econometrics and security-specific investment research.

## 1.2 Statement of the Research Problem

The receipt of additional investor capital does not necessarily imply that the entire amount can be invested immediately or efficiently.

A fund may possess sufficient cash to purchase additional securities while remaining restricted by market liquidity, maximum portfolio weights or acceptable levels of portfolio risk.

Furthermore, an allocation that satisfies all quantitative constraints may not necessarily represent the most desirable investment decision.

The research problem therefore concerns the determination of feasible capital deployment and the translation of quantitative financial findings into justified discretionary investment recommendations.

## 1.3 Aim of the Study

The aim of this study is to develop and evaluate a quantitative framework for assessing capital deployment capacity, liquidity constraints and mandate resilience within a hypothetical discretionary global macro fund.

## 1.4 Research Objectives

The specific objectives are to:

1. Examine the effects of investor subscriptions and redemptions on portfolio NAV and available cash.

2. Quantify capital deployment capacity under liquidity and concentration restrictions.

3. Formulate and solve constrained capital allocation problems.

4. Evaluate portfolio risk using descriptive statistics, covariance, correlation and volatility analysis.

5. Assess portfolio resilience under adverse market scenarios.

6. Examine historical asset relationships using foundational financial econometrics.

7. Evaluate investment opportunities through security-specific and macroeconomic research.

8. Develop evidence-based portfolio allocation recommendations that combine quantitative feasibility with discretionary investment judgment.

## 1.5 Research Questions

1. How do investor capital flows affect portfolio NAV, available cash and deployment requirements?

2. How much additional capital can be deployed while satisfying the specified financial and portfolio constraints?

3. Which constraints become binding under alternative capital inflow and market conditions?

4. How does additional capital deployment affect portfolio risk and mandate resilience?

5. What insights can historical statistical and econometric analysis provide for portfolio allocation decisions?

6. How can quantitative findings and security-specific investment research be combined to support discretionary portfolio recommendations?

## 1.6 Scope of the Study

The study uses a hypothetical long-only, unleveraged discretionary global macro fund with an initial net asset value of USD 40 million.

The investment universe comprises:

| Asset | Market Exposure |
|---|---|
| FXE | Euro currency |
| GLD | Gold |
| SPY | US large-cap equities |
| USO | Crude oil futures-based exposure |
| Cash | Liquidity reserves |

The research adopts a mathematics-first methodology supported by beginner-to-intermediate Python and R applications where computational analysis is necessary.

Synthetic portfolio assumptions are used to establish controlled financial scenarios. Historical market data will be used separately for empirical statistical and econometric analysis.

The study does not involve live capital management, automated trading decisions, fund-level leverage or short selling.

## 1.7 Significance of the Study

This study seeks to demonstrate how financial mathematics, quantitative analysis and investment research can be integrated within a discretionary portfolio management framework.

A central distinction is made between capital deployment capacity and investment desirability.

Capital deployment capacity concerns the financial feasibility of proposed allocations. Investment desirability concerns whether those allocations are justified by the available economic, statistical and security-specific evidence.

The distinction provides the foundation for the portfolio recommendations developed in the later stages of the research.

---

# Chapter 4 — Investor Capital and Fund Accounting

## 4.1 Initial Portfolio Structure

The hypothetical discretionary global macro fund
commences with a net asset value of USD 40 million.

| Asset | Market Value (USD m) | Portfolio Weight |
|---|---:|---:|
| FXE | 16 | 40% |
| GLD | 10 | 25% |
| SPY | 6 | 15% |
| USO | 4 | 10% |
| Cash | 4 | 10% |
| Total | 40 | 100% |

The fund operates under a long-only, unleveraged
portfolio framework with a minimum cash weight of
10% and a maximum cash weight of 15%.

## 4.2 Investor Capital Flow Modelling

Investor subscriptions and redemptions are examined
across five independent synthetic financial scenarios.

Net capital flow = Subscriptions - Redemptions

Adjusted NAV = Initial NAV + Net capital flow

Implied cash = Initial cash + Net capital flow

The analysis assumes immediate settlement, constant
security prices during investor capital flows and
zero transaction costs.

| Scenario | Subscription | Redemption | Adjusted NAV | Implied Cash | Cash Weight |
|---|---:|---:|---:|---:|---:|
| A | 6 | 1 | 45 | 9 | 20.00% |
| B | 20 | 0 | 60 | 24 | 40.00% |
| C | 1 | 3 | 38 | 2 | 5.26% |
| D | 0 | 6 | 34 | -2 | -5.88% |
| E | 5 | 5 | 40 | 4 | 10.00% |

All monetary figures are expressed in USD millions.

Scenario D produces a funding shortfall of USD 2
million. However, settling the redemption alone
would leave the fund with no cash reserves.

Restoring the minimum cash requirement necessitates
total securities liquidation of USD 5.4 million.

## 4.3 Mathematical Formulation of the Cash Mandate

Let V represent adjusted portfolio NAV, C represent
implied cash and D represent net capital deployment.

Positive D indicates net securities purchases,
while negative D indicates net securities sales.

Final cash = C - D

Cash mandate constraint:

0.10 × V ≤ C - D ≤ 0.15 × V

Rearranging:

C - 0.15 × V ≤ D ≤ C - 0.10 × V

The resulting inequality defines the feasible
deployment region under the cash mandate alone.

| Scenario | Lower Boundary (USD m) | Upper Boundary (USD m) |
|---|---:|---:|
| A | 2.25 | 4.50 |
| B | 15.00 | 18.00 |
| C | -3.70 | -1.80 |
| D | -7.10 | -5.40 |
| E | -2.00 | 0.00 |

The results demonstrate that investor capital flows
can generate mandatory securities purchases,
mandatory liquidation or no required portfolio
adjustment.

## 4.4 Market-Induced Portfolio Weight Drift

A hypothetical market shock is applied to Scenario B
following an illustrative USD 15 million deployment.

| Financial Measure | Before Shock | After Shock | After Correction |
|---|---:|---:|---:|
| Securities value (USD m) | 51.00 | 47.40 | 47.94 |
| Cash (USD m) | 9.00 | 9.00 | 8.46 |
| NAV (USD m) | 60.00 | 56.40 | 56.40 |
| Cash weight | 15.00% | 15.96% | 15.00% |

The simulated market movements generate a portfolio
loss of USD 3.6 million, equivalent to a portfolio
return of -6%.

Although the cash balance remains unchanged, the
decline in NAV increases the cash weight beyond
the maximum permitted threshold.

The revised feasible deployment region is:

0.54 ≤ D ≤ 3.36

A minimum securities purchase of USD 540,000 restores
cash mandate compliance.

The transaction does not reverse the existing
investment loss.

## 4.5 Discussion of Findings

The findings distinguish three separate financial
management objectives:

- Settlement of investor capital flows.
- Maintenance of portfolio mandate compliance.
- Generation of investment returns.

Satisfying one objective does not necessarily
satisfy the others.

Cash mandate compliance establishes a necessary
financial condition for capital deployment but does
not determine whether a proposed security allocation
is desirable or feasible under additional constraints.

## 4.6 Model Limitations

The analysis uses synthetic capital flows,
hypothetical security returns and a simplified
fund structure.

Transaction costs, settlement delays, market impact,
investment income and other operational liabilities
are excluded.

The illustrative securities allocation is not an
investment recommendation.

Subsequent chapters incorporate additional
constraints to evaluate capital deployment capacity
and portfolio resilience more comprehensively.

# Chapter 5 — Capital Capacity and Constrained Allocation

## 5.1 Market Liquidity Framework

The deployment of additional investor capital is
restricted by the fund's ability to execute securities
transactions within an acceptable trading horizon.

Market liquidity capacity is estimated using average
daily dollar trading volume, maximum participation
rates and the permitted execution horizon.

Liquidity capacity = ADV × Participation rate × Trading days

The study adopts synthetic liquidity assumptions
and a maximum participation rate of 5%.

| Security | ADV (USD m) | Daily Capacity (USD m) | Three-Day Capacity (USD m) |
|---|---:|---:|---:|
| FXE | 20 | 1.00 | 3.00 |
| GLD | 50 | 2.50 | 7.50 |
| SPY | 30 | 1.50 | 4.50 |
| USO | 20 | 1.00 | 3.00 |
| Total | 120 | 6.00 | 18.00 |

The fund requires minimum capital deployment of
USD 15 million following a USD 20 million subscription.

A two-day execution horizon supports aggregate
liquidity capacity of USD 12 million, resulting
in a deployment shortfall of USD 3 million.

A three-day execution horizon restores aggregate
feasibility under the cash and liquidity constraints.

## 5.2 Security-Level Execution Constraints

Aggregate liquidity capacity does not guarantee
the feasibility of individual security allocations.

The illustrative allocation introduced in Chapter 4
includes a USD 5 million FXE purchase.

Given its estimated daily liquidity capacity of
USD 1 million, this purchase requires five trading
days under the specified participation limit.

The proposed purchase therefore exceeds the
three-day liquidity restriction by USD 2 million.

This finding illustrates the importance of
incorporating individual security constraints
rather than relying exclusively on aggregate capacity.

## 5.3 Portfolio Concentration Framework

The concentration mandate restricts the maximum
permitted exposure to each individual security.

Concentration headroom =
(NAV × Maximum permitted weight) - Existing holding

| Security | Maximum Weight | Headroom (USD m) |
|---|---:|---:|
| FXE | 40% | 8 |
| GLD | 25% | 5 |
| SPY | 20% | 6 |
| USO | 15% | 5 |

The investor subscription increases concentration
headroom through an increase in portfolio NAV,
assuming existing security values remain unchanged.

However, security allocations satisfying market
liquidity constraints may still violate the
specified concentration restrictions.

## 5.4 Combined Capital Deployment Capacity

Effective security-level purchase capacity is
determined by the more restrictive of the liquidity
and concentration constraints.

Effective capacity =
min(Liquidity capacity, Concentration headroom)

| Security | Liquidity Capacity | Concentration Headroom | Effective Capacity |
|---|---:|---:|---:|
| FXE | 3.00 | 8.00 | 3.00 |
| GLD | 7.50 | 5.00 | 5.00 |
| SPY | 4.50 | 6.00 | 4.50 |
| USO | 3.00 | 5.00 | 3.00 |
| Total | 18.00 | 24.00 | 15.50 |

All monetary figures are expressed in USD millions.

The combined effective capacity is USD 15.5 million.

Incorporating the minimum and maximum cash requirements
produces the following feasible deployment region:

15.00 ≤ D ≤ 15.50

The fund retains aggregate deployment flexibility
of only USD 500,000.

## 5.5 Illustrative Feasible Allocation

| Asset | Additional Purchase (USD m) | Final Holding (USD m) | Final Weight |
|---|---:|---:|---:|
| FXE | 3.00 | 19.00 | 31.67% |
| GLD | 5.00 | 15.00 | 25.00% |
| SPY | 4.50 | 10.50 | 17.50% |
| USO | 2.50 | 6.50 | 10.83% |
| Cash | | 9.00 | 15.00% |
| Total | 15.00 | 60.00 | 100.00% |

The allocation satisfies the specified cash, liquidity
and concentration constraints.

However, the allocation has not been evaluated
against portfolio risk restrictions or the
investment merits of the underlying securities.

It therefore represents a feasible allocation
rather than an investment recommendation.

## 5.6 Liquidity Sensitivity Analysis

A hypothetical 20% reduction in average daily
dollar trading volume is applied across all
four securities.

Under the original three-day execution horizon,
combined effective purchase capacity declines
from USD 15.5 million to USD 13.4 million.

This produces a deployment shortfall of
USD 1.6 million.

| Scenario | Maximum Deployment (USD m) | Shortfall (USD m) | Status |
|---|---:|---:|---|
| Normal - 3 days | 15.50 | 0.00 | Feasible |
| Stressed - 3 days | 13.40 | 1.60 | Infeasible |
| Stressed - 4 days | 16.20 | 0.00 | Feasible |
| Stressed - 5 days | 18.00 | 0.00 | Feasible |

Extending the execution horizon to four trading
days restores feasibility, assuming the extension
is permitted under the fund's mandate.

Under a five-day execution horizon, effective
purchase capacity reaches USD 19 million.
However, the minimum cash requirement limits
capital deployment to USD 18 million.

## 5.7 Financial Implications

The findings demonstrate that capital deployment
capacity is jointly determined by available cash,
market liquidity and portfolio concentration.

Deteriorating market liquidity may threaten
mandate compliance even when NAV and available
cash remain unchanged.

Extending execution horizons may restore
feasibility but introduces additional exposure
to market price movements.

The analysis provides a manual mathematical
benchmark for the subsequent constrained
optimisation model.

All results remain conditional on synthetic
inputs, constant security prices, zero transaction
costs and the simplified purchase-only framework.
