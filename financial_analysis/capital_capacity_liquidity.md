# Capital Capacity and Liquidity Analysis

## 1. Research Objective

This analysis investigates the effect of market liquidity
and portfolio concentration constraints on the deployment
of additional investor capital.

The analysis extends the financial framework established
in Phase 01 by examining security-level execution capacity,
concentration headroom and sensitivity to deteriorating
market liquidity.

## 2. Financial Assumptions

- Initial fund NAV: USD 40 million.
- Investor subscription: USD 20 million.
- Adjusted NAV: USD 60 million.
- Available cash: USD 24 million.
- Minimum cash weight: 10%.
- Maximum cash weight: 15%.
- Minimum required deployment: USD 15 million.
- Maximum cash-based deployment: USD 18 million.
- Maximum participation rate: 5%.
- Baseline execution horizon: 3 trading days.
- Long-only, unleveraged portfolio.
- Additional securities purchases only.
- Constant security prices and zero transaction costs.
- Cash compliance required by the end of the permitted
  execution horizon.

All liquidity inputs and concentration limits are
synthetic research assumptions.

## 3. Market Liquidity Capacity

Daily liquidity capacity = ADV × Participation rate

Total liquidity capacity = Daily capacity × Trading days

All monetary figures are expressed in USD millions.

| Security | ADV | Daily Capacity | Two-Day Capacity | Three-Day Capacity |
|---|---:|---:|---:|---:|
| FXE | 20 | 1.00 | 2.00 | 3.00 |
| GLD | 50 | 2.50 | 5.00 | 7.50 |
| SPY | 30 | 1.50 | 3.00 | 4.50 |
| USO | 20 | 1.00 | 2.00 | 3.00 |
| Total | 120 | 6.00 | 12.00 | 18.00 |

The two-day execution horizon produces a deployment
shortfall of USD 3 million.

Extending the execution horizon to three trading days
restores aggregate feasibility under the cash and
liquidity constraints alone.

## 4. Security-Level Execution Feasibility

Estimated execution time = Purchase / Daily capacity

Liquidity utilisation = (Purchase / Total capacity) × 100%

Unused capacity = Total capacity - Purchase

The illustrative allocation introduced in Phase 01
is evaluated below.

| Security | Purchase | Three-Day Capacity | Utilisation | Unused Capacity |
|---|---:|---:|---:|---:|
| FXE | 5 | 3.00 | 166.67% | -2.00 |
| GLD | 4 | 7.50 | 53.33% | 3.50 |
| SPY | 4 | 4.50 | 88.89% | 0.50 |
| USO | 2 | 3.00 | 66.67% | 1.00 |

Although total purchases remain within aggregate
liquidity capacity, the proposed FXE purchase violates
its individual liquidity limit by USD 2 million.

This demonstrates that aggregate liquidity capacity
does not guarantee security-level execution feasibility.

## 5. Portfolio Concentration Constraints

Maximum permitted holding = NAV × Maximum weight

Concentration headroom =
Maximum permitted holding - Existing holding

| Security | Existing Holding | Maximum Weight | Maximum Holding | Headroom |
|---|---:|---:|---:|---:|
| FXE | 16 | 40% | 24 | 8 |
| GLD | 10 | 25% | 15 | 5 |
| SPY | 6 | 20% | 12 | 6 |
| USO | 4 | 15% | 9 | 5 |
| Total | 36 | 100% | 60 | 24 |

Investor subscriptions increase concentration headroom
when existing security values and maximum permitted
weights remain unchanged.

A proposed USD 6 million GLD purchase satisfies its
three-day liquidity limit but exceeds its concentration
headroom by USD 1 million.

The resulting GLD portfolio weight of 26.67% exceeds
its maximum permitted weight by 1.67 percentage points.

## 6. Combined Capital Capacity

Effective purchase capacity =
min(Liquidity capacity, Concentration headroom)

| Security | Liquidity Capacity | Concentration Headroom | Effective Capacity | Restrictive Constraint |
|---|---:|---:|---:|---|
| FXE | 3.00 | 8.00 | 3.00 | Liquidity |
| GLD | 7.50 | 5.00 | 5.00 | Concentration |
| SPY | 4.50 | 6.00 | 4.50 | Liquidity |
| USO | 3.00 | 5.00 | 3.00 | Liquidity |
| Total | 18.00 | 24.00 | 15.50 | |

Maximum feasible deployment = min(15.50, 18.00)

Maximum feasible deployment = USD 15.50 million

Feasible deployment region (USD millions):

15.00 ≤ D ≤ 15.50

Deployment flexibility = 15.50 - 15.00

Deployment flexibility = USD 0.50 million

The combined constraints reduce the maximum deployable
amount from USD 18 million to USD 15.5 million.

## 7. Feasible Portfolio Allocation

| Asset | Initial Holding | Purchase | Final Holding | Final Weight |
|---|---:|---:|---:|---:|
| FXE | 16 | 3.00 | 19.00 | 31.67% |
| GLD | 10 | 5.00 | 15.00 | 25.00% |
| SPY | 6 | 4.50 | 10.50 | 17.50% |
| USO | 4 | 2.50 | 6.50 | 10.83% |
| Cash | 24 | | 9.00 | 15.00% |
| Total | 60 | 15.00 | 60.00 | 100.00% |

The proposed allocation satisfies all specified cash,
liquidity and concentration constraints.

Binding constraints at this allocation include:

- FXE liquidity.
- GLD concentration.
- SPY liquidity.
- Maximum permitted cash weight.

The allocation establishes financial feasibility but
does not constitute an investment recommendation.

## 8. Liquidity Stress Analysis

A hypothetical 20% decline in average daily dollar
trading volume is applied across all four securities.

Stressed ADV = Original ADV × 0.80

| Security | Original ADV | Stressed ADV | Three-Day Liquidity | Effective Capacity |
|---|---:|---:|---:|---:|
| FXE | 20 | 16 | 2.40 | 2.40 |
| GLD | 50 | 40 | 6.00 | 5.00 |
| SPY | 30 | 24 | 3.60 | 3.60 |
| USO | 20 | 16 | 2.40 | 2.40 |
| Total | 120 | 96 | 14.40 | 13.40 |

Maximum deployable amount = USD 13.40 million

Minimum required deployment = USD 15.00 million

Deployment shortfall = 15.00 - 13.40

Deployment shortfall = USD 1.60 million

Remaining cash = 24.00 - 13.40 = 10.60

Cash weight = (10.60 / 60.00) × 100% = 17.67%

Under stressed three-day conditions, the fund cannot
satisfy its maximum cash weight without violating
another specified constraint.

## 9. Execution Horizon Sensitivity

### 9.1 Security-Level Effective Capacity

| Security | Normal 3 Days | Stressed 3 Days | Stressed 4 Days | Stressed 5 Days |
|---|---:|---:|---:|---:|
| FXE | 3.00 | 2.40 | 3.20 | 4.00 |
| GLD | 5.00 | 5.00 | 5.00 | 5.00 |
| SPY | 4.50 | 3.60 | 4.80 | 6.00 |
| USO | 3.00 | 2.40 | 3.20 | 4.00 |
| Total | 15.50 | 13.40 | 16.20 | 19.00 |

### 9.2 Aggregate Feasibility

| Scenario | Effective Capacity | Maximum Deployment | Shortfall | Status |
|---|---:|---:|---:|---|
| Normal - 3 days | 15.50 | 15.50 | 0.00 | Feasible |
| Stressed - 3 days | 13.40 | 13.40 | 1.60 | Infeasible |
| Stressed - 4 days | 16.20 | 16.20 | 0.00 | Feasible |
| Stressed - 5 days | 19.00 | 18.00 | 0.00 | Feasible |

Four trading days represent the shortest whole-day
execution horizon that restores feasibility under
the stressed assumptions.

The five-day scenario generates effective purchase
capacity of USD 19 million. However, the minimum
cash requirement limits actual deployment to
USD 18 million.

Extending the execution horizon is therefore subject
to both concentration and cash-based capacity ceilings.

## 10. Investment Management Implications

Higher participation rates may increase market impact
and execution costs.

Longer execution horizons may reduce the daily trading
footprint but increase exposure to adverse price
movements and timing risk.

Changes to execution horizons or participation limits
must be permitted by the applicable mandate and
execution framework.

A longer execution horizon does not increase effective
purchase capacity once concentration becomes the
restrictive constraint.

## 11. Model Limitations

The analysis uses synthetic liquidity inputs and
simplified concentration restrictions.

Actual execution capacity may be affected by:

- Changes in daily trading volume.
- Bid-ask spreads and transaction costs.
- Market impact.
- Security price movements.
- Settlement delays.
- Liquidity available through ETF primary markets.

Portfolio risk constraints have not yet been incorporated.

The analysis evaluates deployment capacity conditional
on an existing investor subscription rather than the
maximum total capital the fund could accept.

## 12. Conclusion

The normal three-day scenario supports a feasible
capital deployment range of USD 15 million to
USD 15.5 million.

A hypothetical 20% liquidity deterioration renders
the three-day deployment problem infeasible, producing
a shortfall of USD 1.6 million.

Extending the execution horizon to four trading days
restores feasibility under the specified assumptions.

These results provide a mathematical foundation
and manual verification benchmark for the constrained
capital allocation model developed in Phase 03.
