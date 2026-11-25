# Mathematical Exercise 04 — Linear Programming Formulation

## 1. Objective

Formulate the capital deployment problem as a linear
programming model subject to cash, market liquidity
and portfolio concentration constraints.

## 2. Financial Inputs

- Adjusted portfolio NAV: USD 60 million.
- Available cash: USD 24 million.
- Minimum cash weight: 10%.
- Maximum cash weight: 15%.
- Execution horizon: 3 trading days.
- Maximum participation rate: 5%.
- Long-only, unleveraged portfolio.
- Additional securities purchases only.
- Constant security prices and zero transaction costs.

All monetary figures are expressed in USD millions.

## 3. Decision Variables

x1 = Additional purchase of FXE

x2 = Additional purchase of GLD

x3 = Additional purchase of SPY

x4 = Additional purchase of USO

D = Total capital deployment

## 4. Objective Function

Maximise:

D = x1 + x2 + x3 + x4

The objective is to maximise capital deployment,
rather than expected portfolio returns.

## 5. Liquidity Constraints

x1 ≤ 3.00

x2 ≤ 7.50

x3 ≤ 4.50

x4 ≤ 3.00

## 6. Concentration Constraints

FXE:

16 + x1 ≤ 24

Therefore, x1 ≤ 8

GLD:

10 + x2 ≤ 15

Therefore, x2 ≤ 5

SPY:

6 + x3 ≤ 12

Therefore, x3 ≤ 6

USO:

4 + x4 ≤ 9

Therefore, x4 ≤ 5

## 7. Combined Individual Purchase Constraints

Combining liquidity, concentration and non-negativity:

0 ≤ x1 ≤ 3.00

0 ≤ x2 ≤ 5.00

0 ≤ x3 ≤ 4.50

0 ≤ x4 ≤ 3.00

Non-negative decision variables reflect the
purchase-only scope of the model.

## 8. Cash Mandate Constraint

Minimum cash = 60 × 0.10 = 6

Maximum cash = 60 × 0.15 = 9

Final cash = 24 - (x1 + x2 + x3 + x4)

Therefore:

6 ≤ 24 - (x1 + x2 + x3 + x4) ≤ 9

Rearranging:

15 ≤ x1 + x2 + x3 + x4 ≤ 18

## 9. Complete Linear Programming Formulation

Maximise:

D = x1 + x2 + x3 + x4

Subject to:

0 ≤ x1 ≤ 3.00

0 ≤ x2 ≤ 5.00

0 ≤ x3 ≤ 4.50

0 ≤ x4 ≤ 3.00

15 ≤ x1 + x2 + x3 + x4 ≤ 18

## 10. Preliminary Mathematical Verification

Combined effective purchase capacity:

3 + 5 + 4.5 + 3 = 15.5

Maximum feasible deployment:

min(15.5, 18) = 15.5

Since maximum feasible deployment exceeds the
minimum required deployment, a feasible solution
exists.

## 11. Financial Interpretation

The linear programming formulation translates
financial restrictions into mathematical constraints.

The model determines the maximum feasible deployment
under the specified assumptions.

It does not establish the investment desirability
of the resulting allocation because expected returns,
portfolio risk and security-specific investment
considerations are not included in the objective.

These considerations are examined in subsequent
research phases.
