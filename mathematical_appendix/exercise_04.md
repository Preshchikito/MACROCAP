# Mathematical Exercise 04 — Linear Programming Formulation

## 1. Objective

Formulate the capital deployment problem as a linear
programming model subject to cash, market liquidity
and portfolio concentration constraints.

## 2. Financial Inputs

− Adjusted portfolio NAV: USD 60 million.
− Available cash: USD 24 million.
− Minimum cash weight: 10%.
− Maximum cash weight: 15%.
− Execution horizon: 3 trading days.
− Maximum participation rate: 5%.
− Long−only, unleveraged portfolio.
− Additional securities purchases only.
− Constant security prices and zero transaction costs.

All monetary figures are expressed in USD millions.

## 3. Decision Variables

x₁ = Additional purchase of FXE

x₂ = Additional purchase of GLD

x₃ = Additional purchase of SPY

x₄ = Additional purchase of USO

D = Total capital deployment

## 4. Objective Function

Maximise:

D = x₁ + x₂ + x₃ + x₄

The objective is to maximise capital deployment,
rather than expected portfolio returns.

## 5. Liquidity Constraints

x₁ ≤ 3.00

x₂ ≤ 7.50

x₃ ≤ 4.50

x₄ ≤ 3.00

## 6. Concentration Constraints

FXE:

16 + x₁ ≤ 24

Therefore, x₁ ≤ 8

GLD:

10 + x₂ ≤ 15

Therefore, x₂ ≤ 5

SPY:

6 + x₃ ≤ 12

Therefore, x₃ ≤ 6

USO:

4 + x₄ ≤ 9

Therefore, x₄ ≤ 5

## 7. Combined Individual Purchase Constraints

Combining liquidity, concentration and non−negativity:

0 ≤ x₁ ≤ 3.00

0 ≤ x₂ ≤ 5.00

0 ≤ x₃ ≤ 4.50

0 ≤ x₄ ≤ 3.00

Non−negative decision variables reflect the
purchase−only scope of the model.

## 8. Cash Mandate Constraint

Minimum cash = 60 × 0.10 = 6

Maximum cash = 60 × 0.15 = 9

Final cash = 24 − (x₁ + x₂ + x₃ + x₄)

Therefore:

6 ≤ 24 − (x₁ + x₂ + x₃ + x₄) ≤ 9

Rearranging:

15 ≤ x₁ + x₂ + x₃ + x₄ ≤ 18

## 9. Complete Linear Programming Formulation

Maximise:

D = x₁ + x₂ + x₃ + x₄

Subject to:

0 ≤ x₁ ≤ 3.00

0 ≤ x₂ ≤ 5.00

0 ≤ x₃ ≤ 4.50

0 ≤ x₄ ≤ 3.00

15 ≤ x₁ + x₂ + x₃ + x₄ ≤ 18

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
portfolio risk and security−specific investment
considerations are not included in the objective.

These considerations are examined in subsequent
research phases.
