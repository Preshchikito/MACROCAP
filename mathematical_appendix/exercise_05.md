# Mathematical Exercise 05 — Manual Optimisation and Binding Constraint Analysis

## 1. Objective

Determine the optimal capital deployment allocation
and evaluate binding and non-binding constraints.

## 2. Mathematical Methodology

Liquidity slack = Liquidity capacity - Purchase

Concentration slack = Concentration headroom - Purchase

Minimum cash slack = Remaining cash - Minimum cash

Maximum cash slack = Maximum cash - Remaining cash

A positive slack value indicates unused capacity.

Zero slack identifies a binding constraint.

Negative slack indicates a constraint violation.

## 3. Manual Optimal Solution

The objective function is:

Maximise D = x1 + x2 + x3 + x4

Subject to:

0 ≤ x1 ≤ 3

0 ≤ x2 ≤ 5

0 ≤ x3 ≤ 4.5

0 ≤ x4 ≤ 3

15 ≤ D ≤ 18

All monetary figures are expressed in USD millions.

The optimal solution is:

x1 = 3

x2 = 5

x3 = 4.5

x4 = 3

Maximum deployment = 3 + 5 + 4.5 + 3

Maximum deployment = USD 15.5 million

## 4. Security-Level Constraint Analysis

| Security | Purchase | Liquidity Slack | Concentration Slack |
|---|---:|---:|---:|
| FXE | 3.00 | 0.00 | 5.00 |
| GLD | 5.00 | 2.50 | 0.00 |
| SPY | 4.50 | 0.00 | 1.50 |
| USO | 3.00 | 0.00 | 2.00 |

Binding constraints:

- FXE liquidity.
- GLD concentration.
- SPY liquidity.
- USO liquidity.

## 5. Optimal Portfolio Composition

| Asset | Initial Holding | Purchase | Final Holding | Final Weight |
|---|---:|---:|---:|---:|
| FXE | 16.00 | 3.00 | 19.00 | 31.67% |
| GLD | 10.00 | 5.00 | 15.00 | 25.00% |
| SPY | 6.00 | 4.50 | 10.50 | 17.50% |
| USO | 4.00 | 3.00 | 7.00 | 11.67% |
| Cash | 24.00 | | 8.50 | 14.17% |
| Total | 60.00 | 15.50 | 60.00 | 100.00% |

Individual displayed weights may sum to 100.01%
because of rounding.

## 6. Fund-Level Constraint Verification

Remaining cash = 24 - 15.5 = 8.5

Cash weight = (8.5 / 60) × 100% = 14.17%

Minimum cash slack = 8.5 - 6 = 2.5

Maximum cash slack = 9 - 8.5 = 0.5

Neither cash constraint is binding at the optimal
allocation.

## 7. Uniqueness of the Optimal Solution

Under normal three-day liquidity conditions,
all four securities reach their effective
purchase capacities.

Reducing any individual purchase decreases total
deployment because the other securities cannot
accommodate additional purchases.

The maximum-deployment solution is therefore unique
under these assumptions.

## 8. Multiple Optimal Solutions

Under the stressed five-day execution scenario,
the effective purchase capacities are:

| Security | Effective Capacity |
|---|---:|
| FXE | 4 |
| GLD | 5 |
| SPY | 6 |
| USO | 4 |
| Total | 19 |

However, the cash mandate restricts total deployment
to USD 18 million.

Two alternative optimal allocations are:

| Security | Allocation 1 | Allocation 2 |
|---|---:|---:|
| FXE | 4 | 3 |
| GLD | 5 | 5 |
| SPY | 6 | 6 |
| USO | 3 | 4 |
| Total | 18 | 18 |

Both allocations satisfy the specified constraints
and achieve the same objective function value.

However, they generate different portfolio exposures.

## 9. Constraint Sensitivity

Increasing GLD's liquidity capacity from USD 7.5
million to USD 10 million does not increase maximum
deployment.

GLD remains restricted by its USD 5 million
concentration headroom.

Relaxing a non-binding constraint does not necessarily
improve the objective function.

## 10. Financial Interpretation

The maximum-deployment objective establishes
financial capacity under specified restrictions.

Multiple allocations may achieve the same
objective while producing different risk exposures.

Portfolio risk analysis and security-specific
investment research are therefore necessary to
distinguish between competing optimal allocations.

The manual results provide a verification benchmark
for the subsequent Python implementation.
