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

## 5.8 Linear Programming Formulation

The capital deployment problem was formulated as a
linear programming model in which the decision
variables represent additional purchases of FXE,
GLD, SPY and USO.

The objective function is:

Maximise D = x1 + x2 + x3 + x4

Under the baseline USD 20 million subscription
scenario, the individual purchase constraints are:

0 ≤ x1 ≤ 3.00

0 ≤ x2 ≤ 5.00

0 ≤ x3 ≤ 4.50

0 ≤ x4 ≤ 3.00

The aggregate cash constraint is:

15 ≤ x1 + x2 + x3 + x4 ≤ 18

The manual solution establishes maximum feasible
deployment of USD 15.5 million.

The objective measures capital deployment capacity
rather than expected investment performance.

## 5.9 Binding Constraints and Alternative Optimal Solutions

Constraint slack was calculated to identify the
restrictions that limit additional capital deployment.

Under normal three-day execution conditions,
liquidity constraints for FXE, SPY and USO are
binding, while GLD is restricted by its concentration
limit.

All four securities reach their effective purchase
capacities, producing a unique maximum-deployment
allocation.

Under stressed five-day execution conditions,
aggregate effective capacity increases to USD 19
million, while the minimum cash reserve restricts
total purchases to USD 18 million.

Multiple allocations can therefore achieve the same
objective function value while generating different
portfolio exposures.

This finding establishes the need to distinguish
mathematical allocation efficiency from investment
desirability.

## 5.10 Computational Implementation and Verification

The manual mathematical formulation was implemented
in Python using scipy.optimize.linprog.

The implementation calculates security purchase
boundaries, cash constraints, allocation feasibility
and constraint slack.

A reusable function enables evaluation across
alternative subscription amounts, execution horizons
and liquidity conditions.

Six synthetic scenarios were evaluated.

| Subscription | Execution Days | Liquidity Shock | Required Deployment | Deployment Capacity | Shortfall |
|---|---:|---:|---:|---:|---:|
| 20 | 3 | 0% | 15.00 | 15.50 | 0.00 |
| 20 | 3 | 20% | 15.00 | 13.40 | 1.60 |
| 20 | 4 | 20% | 15.00 | 16.20 | 0.00 |
| 20 | 5 | 20% | 15.00 | 18.00 | 0.00 |
| 10 | 3 | 0% | 6.50 | 9.00 | 0.00 |
| 25 | 3 | 0% | 19.25 | 16.75 | 2.50 |

All monetary figures are expressed in USD millions.

The computational results agreed with the mathematical
benchmarks. The solver correctly identified infeasible
allocation problems when deployment capacity was
insufficient to satisfy the cash mandate.

## 5.11 Investor Subscription Sensitivity

The scenario analysis demonstrates that additional
investor subscriptions do not necessarily translate
into proportionate increases in deployable capital.

Under normal three-day liquidity conditions,
increasing the subscription from USD 20 million to
USD 25 million increases minimum required deployment
by USD 4.25 million.

However, effective purchase capacity increases by
only USD 1.25 million.

Consequently, the initial USD 0.50 million capacity
cushion becomes a USD 2.50 million deployment
shortfall.

This illustrates how investor capital growth can
exceed the fund's ability to execute additional
investments within existing restrictions.

Potential management responses include subscription
restrictions, staged capital inflows and permitted
execution-horizon extensions.

These findings are conditional on the synthetic
financial and liquidity assumptions employed in
the analysis.

## 5.12 Transition to Portfolio Risk Analysis

The constrained allocation model establishes
whether proposed purchases are financially and
operationally feasible under specified assumptions.

It does not determine whether the resulting portfolio
has an acceptable volatility profile or whether the
individual securities offer attractive investment
opportunities.

The subsequent analysis therefore introduces
portfolio covariance, correlation, volatility and
stress testing to evaluate mandate resilience.

## Chapter 6 — Portfolio Risk and Mandate Resilience

### 6.1 Introduction

The preceding capital allocation analysis
establishes feasible investment capacity
under liquidity, concentration and cash
restrictions. However, allocations satisfying
these restrictions may exhibit different
levels of aggregate portfolio risk.

This chapter extends the allocation framework
through empirical volatility estimation,
stress testing and mandate remediation.

### 6.2 Historical Data and Sample Construction

Daily adjusted closing prices for FXE, GLD,
SPY and USO were retrieved from Yahoo Finance
on November 25, 2026, using R and quantmod
version 0.4.29.

The historical return period extends from
January 3, 2023 to December 31, 2025.

The dataset contains 753 aligned price
observations and 752 daily returns per security.

The first five daily returns are used to
demonstrate statistical and matrix-based
portfolio risk calculations.

The complete dataset is used for the
primary empirical risk analysis.

Reported validation identified no missing
price or return observations.

### 6.3 Descriptive Statistics and Diversification

| Security | Mean Daily Return (%) | Annualised Volatility (%) |
|---|---:|---:|
| FXE | 0.0197 | 7.2672 |
| GLD | 0.1182 | 16.3262 |
| SPY | 0.0868 | 15.3433 |
| USO | 0.0156 | 29.6124 |

USO exhibits the highest standalone volatility
while FXE exhibits the lowest.

Full-sample correlations indicate relatively
limited linear co-movement between several
securities.

The correlation between GLD and SPY is
0.0806, compared with 0.8768 in the
five-day methodological sample.

The substantial difference demonstrates
the sensitivity of correlation estimates
to the selected observation period.

### 6.4 Portfolio Risk Methodology

Aggregate portfolio variance is calculated
using the quadratic form:

Portfolio variance = wᵀ Σ w

Where w represents portfolio weights and
Σ represents the historical covariance matrix.

Cash is included in total portfolio NAV
but is assigned zero return, variance
and covariance.

The variance calculation is verified against
the sample variance of daily weighted
portfolio returns.

Annualised volatility is obtained by
multiplying daily standard deviation
by the square root of 252.

### 6.5 Empirical Portfolio Risk Results

| Portfolio | Deployment (USD m) | Annualised Volatility (%) |
|---|---:|---:|
| Minimum deployment | 15.0 | 7.4778 |
| Baseline | 15.5 | 7.6187 |
| Allocation 1 | 18.0 | 7.8816 |
| Allocation 2 | 18.0 | 8.1130 |
| Allocation 3 | 18.0 | 7.9816 |

All five portfolios satisfy the illustrative
10% annualised historical volatility ceiling.

The minimum-deployment portfolio exhibits
the lowest estimated volatility.

Allocation 1 exhibits the lowest estimated
volatility among the three evaluated
USD 18 million deployment portfolios.

These results demonstrate that alternative
maximum-deployment allocations can produce
different levels of aggregate portfolio risk.

### 6.6 Hypothetical Macroeconomic Stress Testing

Three hypothetical scenarios examine adverse
growth conditions, US dollar strengthening
and an inflation-related oil supply shock.

| Scenario | Baseline Return (%) | Allocation 1 Return (%) |
|---|---:|---:|
| Growth shock | -4.3417 | -4.7500 |
| USD strengthening | -5.1333 | -5.4167 |
| Inflation and oil supply shock | 0.4000 | 0.1500 |

The baseline exhibits more favourable
outcomes across the specified scenarios.

These results remain conditional on
the assumed security price shocks.

### 6.7 Passive Mandate Breaches

Market-induced changes in portfolio NAV
and individual security values can alter
portfolio concentration weights without
additional transactions.

All six hypothetical stress cases produce
GLD concentration breaches.

Allocation 1 also breaches its minimum
cash restriction under the inflation
and oil supply shock.

Historical volatility compliance therefore
does not guarantee compliance with
other portfolio mandate restrictions.

### 6.8 Mandate Remediation and Liquidity

Correcting one restriction may create
another breach.

Under the baseline growth shock, the
minimum required GLD sale increases cash
above its permitted maximum.

Restoring compliance requires a GLD sale
of USD 1.40125 million and an illustrative
SPY purchase of USD 1.292 million.

The specified remediation requires two
trading days under stressed liquidity
assumptions.

Under Allocation 1's inflation shock,
a single GLD sale of USD 0.5775 million
restores both concentration and cash
compliance within one assumed trading day.

### 6.9 Concentration Buffers

Restoring a security to its maximum
permitted weight provides no immediate
concentration headroom.

The analysis investigates alternative
GLD target weights of 23%, 24% and 25%.

All three evaluated targets remain
feasible under the specified cash and
stressed liquidity constraints.

Larger buffers require larger transactions
and reduce exposure to the affected
security.

Buffer selection therefore involves a
trade-off between investment exposure,
execution requirements and mandate resilience.

### 6.10 Historical Stress Event Analysis

The lowest hypothetical fixed-weight daily
portfolio returns within the historical
sample occur on April 4, 2025.

The baseline portfolio experiences a
loss of 2.4707%, equivalent to approximately
USD 1.4824 million.

Allocation 1 experiences a loss of 2.6256%,
equivalent to approximately USD 1.5754 million.

Both portfolios experience passive GLD
concentration breaches.

Despite declining in absolute value, GLD
increases in relative portfolio weight
because its depreciation is smaller
than the aggregate portfolio decline.

### 6.11 Implications for Portfolio Selection

The findings demonstrate that capital
capacity, portfolio volatility and
mandate resilience represent distinct
dimensions of portfolio suitability.

Maximum deployment does not necessarily
produce the most desirable allocation.

An informed investment recommendation
must additionally consider economic
conditions, expected investment outcomes
and security-specific downside risks.

### 6.12 Research Limitations

Historical observations do not guarantee
future return or volatility behaviour.

The annualisation methodology assumes
serially uncorrelated returns and stable
daily variance.

Fixed-weight calculations do not represent
realised fund performance.

Hypothetical scenarios do not establish
probabilities of occurrence.

Remediation calculations assume constant
prices and exclude transaction costs.

End-of-horizon remediation does not
establish continuous mandate compliance.

The volatility ceiling and liquidity
parameters are illustrative assumptions.

Adjusted-price estimates remain subject
to market data provider limitations.

The subsequent analysis must integrate
macroeconomic research and investment
judgement before establishing a final
portfolio recommendation.

# Chapter 7 — Financial Econometrics and Historical Return Sensitivity

## 7.1 Introduction

The preceding chapters established the fund's capital deployment capacity, liquidity constraints, feasible portfolio allocations and historical risk characteristics.

This chapter extends the analysis by examining historical statistical relationships among the securities considered within the discretionary macro portfolio.

The objective is to determine whether estimated asset return sensitivities provide useful supplementary evidence for portfolio construction, risk management and security-specific investment research.

The econometric analysis is intended to inform discretionary investment decisions rather than generate automated trading signals.

## 7.2 Historical Data and Methodology

The analysis uses 752 aligned daily return observations for FXE, GLD, SPY and USO between January 3, 2023 and December 31, 2025.

Daily returns are derived from adjusted closing prices obtained from Yahoo Finance and expressed in percentage units.

The historical relationship between two asset returns is represented using simple linear regression:

**Yᵢ = α + βXᵢ + εᵢ**

The fitted regression equation is:

**Ŷᵢ = α̂ + β̂Xᵢ**

The ordinary least squares slope and intercept estimators are:

**β̂ = Cov(X,Y) ÷ Var(X)**

**α̂ = Ȳ − β̂X̄**

The coefficient of determination is calculated as:

**R² = 1 − (SSE ÷ SST)**

Four regression specifications are examined:

| Model | Dependent Variable | Explanatory Variable |
|---|---|---|
| A | GLD | FXE |
| B | GLD | SPY |
| C | USO | SPY |
| D | SPY | FXE |

The models examine contemporaneous historical return relationships. They are not designed to establish causality or forecast future asset returns.

## 7.3 Preliminary Mathematical Analysis

The first five aligned historical return observations were used to demonstrate manual regression estimation, residual calculations, hypothesis testing and confidence interval construction.

| Measure | GLD on FXE | GLD on SPY |
|---|---:|---:|
| Estimated slope | 0.495113 | 0.767731 |
| R² | 0.218239 | 0.768760 |
| Slope standard error | 0.541022 | 0.243100 |
| Classical p-value | 0.427598 | 0.050946 |

Neither estimated slope is statistically significant at the individual 5% significance level.

The manual calculations were reconciled with the corresponding R regression outputs.

The five-day sample serves as a mathematical demonstration rather than a sufficient empirical basis for investment decisions.

Detailed workings are presented in Mathematical Exercises 10 and 11.

## 7.4 Full Historical Regression Results

The four regression models were subsequently estimated using all 752 historical observations.

| Model | Intercept | Slope | R² | Classical p-value |
|---|---:|---:|---:|---:|
| GLD on FXE | 0.100335 | 0.905478 | 0.162451 | Below 2 × 10⁻¹⁶ |
| GLD on SPY | 0.110746 | 0.085721 | 0.006490 | 0.027168 |
| USO on SPY | −0.016254 | 0.367005 | 0.036160 | 1.49 × 10⁻⁷ |
| SPY on FXE | 0.084032 | 0.142222 | 0.004538 | 0.064853 |

GLD on FXE exhibits the greatest explanatory power among the examined models.

A one-percentage-point increase in FXE returns is associated with an estimated 0.9055-percentage-point increase in fitted GLD returns.

However, the model explains approximately 16.25% of observed GLD return variation, indicating that its explanatory scope remains limited.

The estimated GLD-on-SPY slope declines from 0.7677 in the five-day sample to 0.0857 in the full historical sample.

Its R² also decreases from approximately 76.88% to 0.65%.

These differences illustrate the limitations of extrapolating investment conclusions from short historical samples.

## 7.5 Regression Diagnostics and Robust Statistical Inference

Regression diagnostics were conducted to assess the suitability of classical statistical inference.

The diagnostic procedures included:

- Breusch–Pagan tests.
- Ljung–Box tests on residuals.
- Ljung–Box tests on squared residuals.
- Shapiro–Wilk normality tests.
- Visual examination of GLD-on-SPY residual diagnostics.
- Cook's distance for influential observation identification.

At the individual 5% significance level, none of the four Breusch–Pagan tests rejected constant variance against their specified alternatives.

The residual Ljung–Box tests also failed to reject the absence of autocorrelation through ten trading-day lags.

However, all four squared-residual Ljung–Box tests indicated statistically significant dependence, consistent with volatility clustering.

The normality tests rejected their null hypotheses across all four models.

Consequently, classical inference was supplemented with Newey–West heteroskedasticity and autocorrelation consistent standard errors.

The estimator uses five trading-day lags, no prewhitening and a finite-sample adjustment. The five-lag specification represents an illustrative trading-week horizon.

The approximate robust confidence interval is:

**CI = β̂ ± 1.96 × SE(β̂)**

| Model | Robust SE | Robust p-value | Robust 95% Slope CI |
|---|---:|---:|---|
| GLD on FXE | 0.094439 | Below 2.2 × 10⁻¹⁶ | [0.7204, 1.0906] |
| GLD on SPY | 0.065314 | 0.189370 | [−0.0423, 0.2137] |
| USO on SPY | 0.127339 | 0.003950 | [0.1174, 0.6166] |
| SPY on FXE | 0.131354 | 0.278920 | [−0.1152, 0.3997] |

The GLD-on-FXE and USO-on-SPY relationships remain statistically significant under the specified robust inference methodology.

The GLD-on-SPY relationship loses statistical significance.

This demonstrates that statistical conclusions can change when alternative estimates of coefficient uncertainty are employed, even when the underlying OLS coefficients remain unchanged.

Statistical insignificance does not establish that the true population coefficient is exactly zero.

## 7.6 Influential Observation Sensitivity

Cook's distance identifies April 9, 2025 as the most influential observation in the GLD-on-SPY regression.

| Measure | Result |
|---|---:|
| Observation number | 569 |
| Cook's distance | 0.751597 |
| SPY return | 10.501950% |
| GLD return | 3.699125% |
| Original regression slope | 0.085721 |
| Reduced-sample slope | Approximately 0.038442 |

Excluding this observation reduces the estimated slope by approximately 55.15%.

The substantial change demonstrates that the estimated relationship is sensitive to individual extreme market observations.

The observation remains in the primary historical dataset because no data error has been established.

The reduced-sample regression is retained exclusively as a sensitivity analysis.

## 7.7 Historical Relationship Stability

The four regression models were estimated separately for 2023, 2024 and 2025.

The annual samples contain 250, 252 and 250 observations respectively.

| Model | 2023 Slope | 2024 Slope | 2025 Slope |
|---|---:|---:|---:|
| GLD on FXE | 0.802304 | 0.907869 | 0.994469 |
| GLD on SPY | 0.001715 | 0.317605 | 0.027623 |
| USO on SPY | 0.399827 | 0.082559 | 0.471246 |
| SPY on FXE | 0.526176 | 0.352361 | −0.328292 |

The GLD-on-FXE relationship remains positive and statistically significant under robust inference in all three calendar years.

The GLD-on-SPY relationship achieves statistical significance only in 2024.

The USO-on-SPY relationship achieves statistical significance in 2023 and 2025, but not in 2024.

The estimated SPY-on-FXE slope changes direction in 2025, although its negative estimate is not statistically significant.

These findings suggest that historical return sensitivities should not automatically be assumed constant across market conditions.

The annual comparisons are exploratory and do not constitute formal structural-break tests.

## 7.8 Regression-Based Portfolio Sensitivity

The estimated GLD-on-SPY and USO-on-SPY coefficients are applied to alternative portfolio allocations.

The hypothetical scenario assumes that SPY returns change from 0% to −2%.

Incremental fitted asset return changes are calculated as:

**Δr̂ = β̂ × ΔX**

The corresponding dollar impact is:

**ΔP̂ = V × (Δr̂ ÷ 100)**

Where V represents the initial dollar value of the asset holding.

The intercept cancels when calculating incremental fitted return changes relative to the zero-SPY-return reference.

The resulting partial portfolio impacts are:

| Measure | Baseline | Allocation 1 | Allocation 2 |
|---|---:|---:|---:|
| GLD impact | −$25,716.30 | −$25,716.30 | −$25,716.30 |
| SPY impact | −$210,000.00 | −$240,000.00 | −$240,000.00 |
| USO impact | −$51,380.70 | −$51,380.70 | −$58,720.80 |
| Combined partial impact | −$287,097.00 | −$317,097.00 | −$324,437.10 |
| Partial NAV impact | −0.4785% | −0.5285% | −0.5407% |
| Historical annualised volatility | 7.6187% | 7.8816% | 8.1130% |

The baseline exhibits the smallest estimated loss under the specified partial equity sensitivity scenario.

Allocation 2 experiences an additional estimated loss of $7,340.10 relative to Allocation 1 because of its additional $1 million USO holding.

However, Allocation 2 also holds $1 million less FXE. Since the scenario excludes FXE exposure, it cannot establish the complete financial consequences of this substitution.

The calculated impacts represent incremental model-implied sensitivities rather than forecasts of actual portfolio losses.

Detailed calculations are presented in Mathematical Exercise 12.

## 7.9 Investment Management Implications

The econometric analysis provides several considerations for the portfolio manager.

First, the persistent positive GLD-on-FXE relationship warrants investigation of potentially overlapping currency-related exposures.

FXE represents euro exposure relative to the US dollar rather than a comprehensive measure of broad US dollar movements.

Second, the weak and uncertain GLD-on-SPY relationship supports further investigation of gold's potential diversification benefits.

It does not establish that gold will consistently protect the portfolio during equity market declines.

Third, the positive USO-on-SPY relationship may reflect common sensitivity to economic growth expectations. Oil-specific supply, demand, inventory and futures-market conditions remain essential to the investment thesis.

Fourth, the annual variation in estimated relationships indicates that historical sensitivities should be interpreted alongside prevailing macroeconomic conditions.

Finally, lower estimated equity sensitivity does not independently establish that a portfolio offers superior expected risk-adjusted performance.

The preferred allocation must integrate the econometric findings with capital capacity, liquidity, portfolio risk, mandate resilience and security-specific investment research.

## 7.10 Limitations

The principal limitations of the econometric analysis are:

- A historical sample covering three calendar years.
- Potentially important omitted explanatory variables.
- Contemporaneous rather than predictive regression relationships.
- Sensitivity to influential market observations.
- Potential instability across market conditions.
- Dependence of robust inference on the selected estimation specification.
- Individual hypothesis tests without multiple-comparison adjustment.
- Exclusion of FXE and independent macroeconomic shocks from the partial equity sensitivity scenario.
- Exclusion of transaction costs and market impact.

The regression coefficients describe estimated historical associations and do not establish causal relationships.

Coefficient confidence intervals quantify estimation uncertainty rather than future asset return uncertainty.

## 7.11 Reproducibility

The econometric calculations are supported by a reproducible R implementation using standard statistical functions and established statistical packages.

Supporting research materials include:

- financial_analysis/financial_econometrics.md
- financial_analysis/phase_05_r_output.txt
- r/historical_regression.R
- mathematical_appendix/exercise_10.md
- mathematical_appendix/exercise_11.md
- mathematical_appendix/exercise_12.md

The implementation reproduces the full historical regressions, numerical diagnostic tests, robust inference, influential observation sensitivity analysis and annual relationship comparisons.

Manual mathematical calculations supplement the computational analysis.

## 7.12 Conclusion

The econometric analysis establishes that selected historical asset return relationships differ substantially in explanatory power, statistical uncertainty and consistency.

GLD on FXE provides the strongest and most consistent estimated relationship among the four examined specifications.

USO on SPY retains statistically significant positive full-sample sensitivity under robust inference.

GLD on SPY exhibits relatively limited explanatory power and sensitivity to both robust standard error estimation and influential observations.

These findings provide supplementary evidence for portfolio construction and risk assessment without independently determining the preferred allocation.

The subsequent chapter investigates the macroeconomic drivers, investment characteristics and security-specific investment theses required to support a discretionary portfolio manager recommendation.


# Chapter 8 — Security Research and Portfolio Selection

## 8.1 Introduction

Financial feasibility alone does not determine whether an investment allocation is desirable.

This chapter combines security-specific investment research with the capital capacity, portfolio risk and mandate resilience findings established in previous chapters.

The objective is to develop a suitable portfolio recommendation following a hypothetical USD 20 million investor subscription.

## 8.2 Investment Research Methodology

The research examines FXE, GLD, SPY and USO over a three-to-six-month investment horizon.

The economic research cut-off is November 26, 2026.

Each security is evaluated using the following components:

- Instrument characteristics.
- Principal economic drivers.
- Macroeconomic outlook.
- Historical risk and diversification.
- Investment thesis.
- Hypothetical return scenarios.
- Preliminary investment recommendation.

Historical quantitative evidence is based on the 752 daily return observations examined in Chapters 6 and 7.

Economic evidence and investment scenarios are considered separately from historical return observations.

## 8.3 Individual Security Research

| Security | Investment Outlook | Principal Considerations |
|---|---|---|
| FXE | Cautiously bearish to neutral | Interest rate differentials, inflation and relative economic growth |
| GLD | Neutral | Real interest rates, central bank demand and diversification |
| SPY | Cautiously bullish | Economic growth, corporate earnings and valuation |
| USO | Cautiously bearish | Oil supply, inventories, futures market conditions and geopolitical risks |

The individual research produces the following preliminary investment preferences.

All monetary values are expressed in millions of US dollars.

| Security | Original Holding | Preferred Holding |
|---|---:|---:|
| FXE | 16 | 16 |
| GLD | 10 | 14 |
| SPY | 6 | 11 |
| USO | 4 | 7 |
| Total | 36 | 48 |

The preferred holdings reflect the individual investment outlooks and historical portfolio risk findings.

They remain subject to the combined portfolio restrictions.

## 8.4 Portfolio Reconciliation

Following the investor subscription, the fund has a NAV of USD 60 million and available cash of USD 24 million before deployment.

The individual recommendations require total purchases of USD 12 million.

Remaining cash = 24 − 12

Remaining cash = USD 12 million

Cash weight = (12 ÷ 60) × 100%

Cash weight = 20%

This exceeds the maximum permitted cash allocation of 15%.

Additional deployment of at least USD 3 million is therefore required.

This demonstrates that individually desirable investment recommendations may require adjustment when considered at the portfolio level.

## 8.5 Candidate Portfolio Comparison

Four candidate portfolios are examined.

All holdings are expressed in millions of US dollars.

| Security | Candidate 1 | Candidate 2 | Candidate 3 | Candidate 1B |
|---|---:|---:|---:|---:|
| FXE | 19 | 17 | 16 | 19 |
| GLD | 14 | 14 | 15 | 14 |
| SPY | 11 | 12 | 12 | 11.5 |
| USO | 7 | 8 | 8 | 7 |
| Cash | 9 | 9 | 9 | 8.5 |
| Total NAV | 60 | 60 | 60 | 60 |
| Capital deployment | 15 | 15 | 15 | 15.5 |
| Annualised volatility | 7.4841% | 7.8046% | 7.9394% | 7.5520% |

All four portfolios satisfy the initial investment restrictions under the five-day stressed-liquidity purchase framework.

Candidate 1 has the lowest estimated historical volatility among the four alternatives.

Candidate 1B increases SPY exposure by USD 500,000 relative to Candidate 1, reducing the initial cash weight from 15% to approximately 14.17%.

## 8.6 Portfolio Stress Resilience

The three hypothetical economic stress scenarios established in Chapter 6 are applied to the candidate portfolios.

| Portfolio | Growth Slowdown P/L (USD m) | Strong Dollar P/L (USD m) | Inflation Shock P/L (USD m) | Allocation Breach Occurrences |
|---|---:|---:|---:|---:|
| Candidate 1 | −2.730 | −3.090 | +0.160 | 3 |
| Candidate 2 | −3.040 | −3.190 | +0.290 | 4 |
| Candidate 3 | −2.970 | −3.170 | +0.360 | 6 |
| Candidate 1B | −2.805 | −3.130 | +0.120 | 1 |

Candidate 1B experiences fewer allocation breaches than the other candidates across the specified scenarios.

However, the additional equity exposure increases estimated volatility and adverse scenario losses relative to Candidate 1.

These findings demonstrate that lower historical volatility does not necessarily imply stronger resilience to allocation breaches.

## 8.7 Final Portfolio Selection

Candidate 1B is selected as the preferred portfolio for recommendation to the portfolio manager.

| Security | Additional Purchase (USD m) | Final Holding (USD m) | Portfolio Weight |
|---|---:|---:|---:|
| FXE | 3.0 | 19.0 | 31.67% |
| GLD | 4.0 | 14.0 | 23.33% |
| SPY | 5.5 | 11.5 | 19.17% |
| USO | 3.0 | 7.0 | 11.67% |
| Cash | −15.5 | 8.5 | 14.17% |

Total portfolio NAV is USD 60 million.

Total capital deployment is USD 15.5 million, representing 77.5% of the new investor subscription.

Estimated annualised portfolio volatility is 7.5520%, below the illustrative maximum of 10%.

The proposed purchases require five trading days under the assumed stressed-liquidity conditions.

The recommendation preserves the preferred GLD and USO holdings while slightly increasing SPY exposure.

Additional FXE exposure remains a necessary compromise under the selected allocation.

## 8.8 Mandate Remediation and Monitoring

Candidate 1B experiences a GLD concentration breach under the hypothetical growth slowdown.

Under unchanged execution prices, the breach can be addressed by selling USD 401,250 of GLD and purchasing USD 322,000 of SPY.

These trades restore the cash and concentration restrictions without changing NAV.

The portfolio manager should continue to monitor security concentration, cash allocation, portfolio volatility, market liquidity and changes in the individual investment outlooks.

## 8.9 Limitations

The investment outlooks depend on the economic information available at the research cut-off.

Historical volatility and correlation estimates do not guarantee future market behaviour.

Liquidity assumptions are synthetic, while stress scenarios represent hypothetical market movements.

Transaction costs, market impact and changes in execution prices are excluded from the simplified analysis.

The selected portfolio is preferred among the alternatives examined rather than established as a globally optimal allocation.

## 8.10 Conclusion

The findings demonstrate the importance of combining capital deployment feasibility with security research, portfolio risk and mandate resilience.

Candidate 1B provides a reasonable compromise between the individual investment preferences and the fund's investment restrictions.

Quantitative analysis supports the discretionary investment decision without replacing portfolio management judgement.

The final recommendation is presented in a separate portfolio manager investment memo, summarising the proposed allocation, investment reasoning, risk considerations and monitoring requirements.
