
# Mathematical Exercise 02 — Market Liquidity and Execution Capacity

## 1. Objective

Estimate security−level liquidity capacity, identify
execution constraints and construct a feasible
capital deployment allocation.

## 2. Financial Assumptions

− Adjusted portfolio NAV: USD 60 million.
− Available cash: USD 24 million.
− Minimum required deployment: USD 15 million.
− Maximum cash−based deployment: USD 18 million.
− Maximum participation rate: 5%.
− Execution horizon: 3 trading days.
− Constant average daily dollar trading volume (ADV)
− Synthetic liquidity inputs.

## 3. Mathematical Methodology

Daily liquidity capacity = ADV × Participation rate

Total liquidity capacity = Daily capacity × Trading days

Estimated execution time = Purchase ÷ Daily capacity

Liquidity utilisation = (Purchase ÷ Total capacity) × 100%

Unused liquidity capacity = Total capacity − Purchase

## 4. Security−Level Liquidity Calculations

All monetary figures are expressed in USD millions.

| Security | ADV | Daily Capacity | Two−Day Capacity | Three−Day Capacity |
|−−−|−−−:|−−−:|−−−:|−−−:|
| FXE | 20 | 1.00 | 2.00 | 3.00 |
| GLD | 50 | 2.50 | 5.00 | 7.50 |
| SPY | 30 | 1.50 | 3.00 | 4.50 |
| USO | 20 | 1.00 | 2.00 | 3.00 |
| Total | 120 | 6.00 | 12.00 | 18.00 |

### 4.1 Worked Example — FXE

Daily capacity = 20 × 0.05 = 1

Three−day capacity = 1 × 3 = 3

Proposed purchase = 5

Estimated execution time = 5 ÷ 1 = 5 days

Liquidity utilisation = (5 ÷ 3) × 100% = 166.67%

Unused capacity = 3 − 5 = −2

The proposed FXE purchase exceeds its permitted
three−day liquidity capacity by USD 2 million.

## 5. Aggregate Deployment Feasibility

Two−day deployment shortfall = 15 − 12

Two−day deployment shortfall = USD 3 million

The two−day execution horizon is infeasible under
the combined cash and liquidity constraints.

Extending the horizon to three trading days
increases estimated liquidity capacity to
USD 18 million.

Feasible net deployment region (USD millions):

15 ≤ D ≤ 18

This assumes that cash compliance may be restored
by the end of the execution horizon.

## 6. Evaluation of Original Allocation

| Security | Purchase | Execution Days | Whole Days | Utilisation | Unused Capacity |
|−−−|−−−:|−−−:|−−−:|−−−:|−−−:|
| FXE | 5 | 5.00 | 5 | 166.67% | −2.00 |
| GLD | 4 | 1.60 | 2 | 53.33% | 3.50 |
| SPY | 4 | 2.67 | 3 | 88.89% | 0.50 |
| USO | 2 | 2.00 | 2 | 66.67% | 1.00 |

The original allocation is infeasible within the
three−day execution horizon because FXE exceeds
its individual liquidity constraint.

## 7. Revised Feasible Allocation

| Security | Purchase | Maximum Capacity | Utilisation | Remaining Capacity |
|−−−|−−−:|−−−:|−−−:|−−−:|
| FXE | 3 | 3.00 | 100.00% | 0.00 |
| GLD | 6 | 7.50 | 80.00% | 1.50 |
| SPY | 4 | 4.50 | 88.89% | 0.50 |
| USO | 2 | 3.00 | 66.67% | 1.00 |
| Total | 15 | 18.00 | | 3.00 |

Total purchases = 3 + 6 + 4 + 2 = 15

Remaining cash = 24 − 15 = 9

Final cash weight = (9 ÷ 60) × 100% = 15%

The revised allocation satisfies the cash and
individual liquidity constraints.

The FXE liquidity constraint is binding because
its purchase equals its maximum permitted capacity.

## 8. Financial Interpretation

Aggregate liquidity capacity does not guarantee
the feasibility of individual security allocations.

Increasing participation rates may increase market
impact, while extending execution horizons may
increase exposure to adverse price movements.

The revised allocation establishes financial
feasibility under the specified cash and liquidity
constraints but does not establish investment
desirability.

## 9. Limitations

Liquidity capacity is estimated using synthetic
average daily dollar volume and constant
participation assumptions.

Actual execution capacity may differ because of
changes in trading volume, market conditions,
transaction costs and market impact.

Concentration and portfolio risk constraints
have not yet been incorporated.
