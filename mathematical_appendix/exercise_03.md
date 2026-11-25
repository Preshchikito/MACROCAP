# Mathematical Exercise 03 — Portfolio Concentration and Combined Capital Capacity

## 1. Objective

Determine feasible capital deployment under simultaneous
cash, liquidity and concentration constraints.

## 2. Financial Assumptions

- Initial portfolio NAV: USD 40 million.
- Investor subscription: USD 20 million.
- Adjusted NAV: USD 60 million.
- Available cash: USD 24 million.
- Minimum cash weight: 10%.
- Maximum cash weight: 15%.
- Execution horizon: 3 trading days.
- Maximum participation rate: 5%.
- Long-only and unleveraged portfolio.
- Purchases only.
- Constant security prices and zero transaction costs.
- Cash compliance required by the end of the execution horizon.

All monetary figures are expressed in USD millions.

## 3. Concentration Methodology

Maximum permitted holding = NAV × Maximum weight

Concentration headroom =
Maximum permitted holding - Existing holding

Post-purchase holding = Existing holding + Purchase

Portfolio weight = (Post-purchase holding / NAV) × 100%

## 4. Concentration Headroom

| Security | Existing Holding | Maximum Weight | Maximum Holding | Headroom |
|---|---:|---:|---:|---:|
| FXE | 16 | 40% | 24 | 8 |
| GLD | 10 | 25% | 15 | 5 |
| SPY | 6 | 20% | 12 | 6 |
| USO | 4 | 15% | 9 | 5 |

### 4.1 Worked Example — GLD

Maximum permitted holding = 60 × 0.25 = 15

Concentration headroom = 15 - 10 = 5

A proposed purchase of USD 6 million produces:

Post-purchase holding = 10 + 6 = 16

Portfolio weight = (16 / 60) × 100% = 26.67%

Monetary violation = 16 - 15 = 1

Weight violation = 26.67% - 25% = 1.67 percentage points

The proposed purchase satisfies the liquidity limit
but violates the concentration constraint.

## 5. Combined Capital Capacity

Effective purchase capacity =
min(Liquidity capacity, Concentration headroom)

| Security | Liquidity Capacity | Concentration Headroom | Effective Capacity | Restrictive Constraint |
|---|---:|---:|---:|---|
| FXE | 3.00 | 8.00 | 3.00 | Liquidity |
| GLD | 7.50 | 5.00 | 5.00 | Concentration |
| SPY | 4.50 | 6.00 | 4.50 | Liquidity |
| USO | 3.00 | 5.00 | 3.00 | Liquidity |
| Total | 18.00 | 24.00 | 15.50 | |

Combined effective capacity = 3 + 5 + 4.5 + 3

Combined effective capacity = USD 15.5 million

Maximum feasible deployment = min(15.5, 18)

Maximum feasible deployment = USD 15.5 million

Minimum required deployment = USD 15 million

Feasible deployment region:

15 ≤ D ≤ 15.5

Deployment flexibility = 15.5 - 15

Deployment flexibility = USD 0.5 million

## 6. Feasible Allocation

| Asset | Initial Holding | Purchase | Final Holding | Portfolio Weight |
|---|---:|---:|---:|---:|
| FXE | 16 | 3.00 | 19.00 | 31.67% |
| GLD | 10 | 5.00 | 15.00 | 25.00% |
| SPY | 6 | 4.50 | 10.50 | 17.50% |
| USO | 4 | 2.50 | 6.50 | 10.83% |
| Cash | 24 | | 9.00 | 15.00% |
| Total | 60 | 15.00 | 60.00 | 100.00% |

## 7. Constraint Verification

| Constraint | Verification | Result |
|---|---|---|
| Minimum deployment | 15 ≥ 15 | Satisfied |
| Maximum cash-based deployment | 15 ≤ 18 | Satisfied |
| FXE liquidity | 3 ≤ 3 | Satisfied |
| GLD liquidity | 5 ≤ 7.5 | Satisfied |
| SPY liquidity | 4.5 ≤ 4.5 | Satisfied |
| USO liquidity | 2.5 ≤ 3 | Satisfied |
| FXE concentration | 19 ≤ 24 | Satisfied |
| GLD concentration | 15 ≤ 15 | Satisfied |
| SPY concentration | 10.5 ≤ 12 | Satisfied |
| USO concentration | 6.5 ≤ 9 | Satisfied |
| Cash mandate | 10% ≤ 15% ≤ 15% | Satisfied |
| NAV reconciliation | 19 + 15 + 10.5 + 6.5 + 9 = 60 | Satisfied |

The FXE and SPY liquidity constraints, GLD
concentration constraint and maximum cash weight
constraint are binding at this allocation.

## 8. Financial Interpretation

Investor subscriptions can increase concentration
headroom without requiring securities liquidation.

However, aggregate market liquidity does not
necessarily translate into equivalent investment
capacity because individual concentration limits
may impose additional restrictions.

The combined constraints reduce maximum feasible
deployment from USD 18 million to USD 15.5 million.

The resulting feasible region is narrow, leaving
only USD 500,000 of aggregate deployment flexibility.

## 9. Conclusion

The proposed allocation satisfies the specified
cash, liquidity and concentration constraints.

However, financial feasibility does not establish
investment desirability.

Portfolio risk, historical statistical relationships
and security-specific investment research must be
considered before developing a portfolio manager
recommendation.
