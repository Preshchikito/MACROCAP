# Constrained Capital Allocation and Sensitivity Analysis

## 1. Research Objective

This analysis investigates the maximum amount of
investor capital that can be deployed while satisfying
portfolio liquidity, concentration and cash constraints.

The methodology combines manual mathematical
formulation with computational linear programming
and scenario analysis.

## 2. Financial Assumptions

All monetary values are expressed in USD millions.

Initial portfolio NAV: 40

Initial cash: 4

Minimum cash weight: 10%

Maximum cash weight: 15%

Maximum market participation rate: 5%

| Security | Initial Holding | Synthetic ADV | Maximum Weight |
|---|---:|---:|---:|
| FXE | 16 | 20 | 40% |
| GLD | 10 | 50 | 25% |
| SPY | 6 | 30 | 20% |
| USO | 4 | 20 | 15% |

The model assumes a long-only, unleveraged portfolio,
additional purchases only, constant security prices,
zero transaction costs and cash compliance at the end
of the permitted execution horizon.

## 3. Mathematical Methodology

Adjusted NAV = Initial NAV + Subscription

Available cash = Initial cash + Subscription

Liquidity capacity =
ADV × (1 - Liquidity shock) × Participation rate × Execution days

Concentration headroom =
Adjusted NAV × Maximum security weight - Existing holding

Effective purchase capacity =
min(Liquidity capacity, Concentration headroom)

Minimum required deployment =
max(0, Available cash - Maximum permitted cash)

Maximum cash-based deployment =
Available cash - Minimum required cash

The objective function maximises total purchases:

D = x1 + x2 + x3 + x4

Subject to individual purchase boundaries,
non-negativity and aggregate cash constraints.

## 4. Computational Implementation

The mathematical formulation is implemented using
SciPy's linear programming solver in Python.

Because scipy.optimize.linprog minimises its objective
function, total deployment is maximised by minimising
the negative sum of security purchases.

A reusable function calculates financial constraints,
evaluates allocation feasibility and reports optimal
purchases and constraint slack.

A scenario loop enables consistent evaluation under
different subscription amounts, execution horizons
and liquidity conditions.

The computational methodology is documented in:

python/capital_allocation.py

## 5. Scenario Design

| Scenario | Subscription | Execution Days | Liquidity Shock |
|---|---:|---:|---:|
| A | 20 | 3 | 0% |
| B | 20 | 3 | 20% |
| C | 20 | 4 | 20% |
| D | 20 | 5 | 20% |
| E | 10 | 3 | 0% |
| F | 25 | 3 | 0% |

## 6. Computational Results

| Scenario | NAV | Required Deployment | Combined Capacity | Deployment Capacity | Shortfall | Status |
|---|---:|---:|---:|---:|---:|---|
| A | 60 | 15.00 | 15.50 | 15.50 | 0.00 | Feasible |
| B | 60 | 15.00 | 13.40 | 13.40 | 1.60 | Infeasible |
| C | 60 | 15.00 | 16.20 | 16.20 | 0.00 | Feasible |
| D | 60 | 15.00 | 19.00 | 18.00 | 0.00 | Feasible |
| E | 50 | 6.50 | 12.50 | 9.00 | 0.00 | Feasible |
| F | 65 | 19.25 | 16.75 | 16.75 | 2.50 | Infeasible |

For infeasible scenarios, deployment capacity is a
diagnostic measure obtained without requiring the
minimum deployment constraint to be satisfied.

It does not represent a fully compliant allocation.

## 7. Optimal Purchase Allocations

| Scenario | FXE | GLD | SPY | USO | Total Purchases | Remaining Cash | Cash Weight |
|---|---:|---:|---:|---:|---:|---:|---:|
| A | 3.00 | 5.00 | 4.50 | 3.00 | 15.50 | 8.50 | 14.17% |
| C | 3.20 | 5.00 | 4.80 | 3.20 | 16.20 | 7.80 | 13.00% |
| D | 4.00 | 4.00 | 6.00 | 4.00 | 18.00 | 6.00 | 10.00% |
| E | 0.00 | 2.00 | 4.00 | 3.00 | 9.00 | 5.00 | 10.00% |

Scenarios B and F have no feasible optimal allocation.

Scenarios D and E permit multiple optimal solutions.
The reported purchases represent particular solutions
returned by the computational solver.

## 8. Binding Constraint Analysis

### Scenario A

Binding constraints:

- FXE liquidity.
- GLD concentration.
- SPY liquidity.
- USO liquidity.

Neither cash constraint is binding.

### Scenario C

Binding constraints:

- FXE liquidity.
- GLD concentration.
- SPY liquidity.
- USO liquidity.

### Scenario D

Binding constraints at the reported allocation:

- FXE liquidity.
- SPY liquidity and concentration.
- USO liquidity.
- Minimum cash reserve.

### Scenario E

Binding constraints at the reported allocation:

- FXE non-negativity.
- SPY concentration.
- USO liquidity.
- Minimum cash reserve.

Binding security constraints may differ between
alternative optimal allocations.

## 9. Subscription Sensitivity Analysis

Under normal three-day liquidity conditions,
increasing the investor subscription from USD 20
million to USD 25 million produces:

Increase in minimum required deployment:

19.25 - 15.00 = 4.25

Increase in effective purchase capacity:

16.75 - 15.50 = 1.25

Initial capacity cushion:

15.50 - 15.00 = 0.50

Subsequent capacity cushion:

16.75 - 19.25 = -2.50

Deterioration in capacity cushion:

0.50 - (-2.50) = 3.00

The additional investor capital increases required
deployment faster than market liquidity and
concentration constraints permit additional purchases.

## 10. Investment Management Implications

Before accepting additional investor subscriptions,
a portfolio manager should assess the relationship
between available cash, required deployment and
market execution capacity.

Potential responses include:

- Restricting subscription size.
- Staging investor subscriptions.
- Extending the permitted execution horizon.
- Reviewing the permitted investment universe.

Any changes to investment restrictions or execution
deadlines must follow the applicable mandate and
approval procedures.

## 11. Computational Verification

The baseline and stressed liquidity calculations
were compared against manually derived benchmarks.

Six synthetic scenarios were evaluated, including
four feasible scenarios and two infeasible scenarios.

The reported computational results agreed with the
specified mathematical benchmarks.

Alternative optimal allocations were also examined
to establish that maximum capital deployment does
not necessarily produce a unique portfolio.

## 12. Limitations

The model evaluates conditional capital deployment
capacity rather than directly optimising the maximum
acceptable investor subscription.

The analysis excludes:

- Portfolio volatility and covariance.
- Expected security returns.
- Transaction costs and market impact.
- Redemptions requiring securities liquidation.
- Existing concentration breaches.
- Changing market prices during execution.

Liquidity assumptions are synthetic and do not
represent estimates of actual ETF trading capacity.

Maximum capital deployment is not equivalent to
maximum risk-adjusted investment performance.

Subsequent research phases incorporate portfolio
risk, econometric analysis and security-specific
investment research to support discretionary
portfolio management decisions.
