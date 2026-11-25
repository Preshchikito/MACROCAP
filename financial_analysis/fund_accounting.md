# Investor Capital and Fund Accounting Analysis

## 1. Initial Portfolio

The hypothetical fund has an initial NAV of USD 40 million,
comprising USD 36 million in securities and USD 4 million
in cash.

## 2. Model Assumptions

- Long-only portfolio.
- No fund-level leverage.
- Constant security prices during capital flows.
- No transaction costs.
- Immediate settlement of subscriptions and redemptions.
- Minimum cash weight of 10%.
- Maximum cash weight of 15%.

## 3. Investor Capital Flow Methodology

Net capital flow = Subscriptions - Redemptions

Adjusted NAV = Initial NAV + Net capital flow

Implied cash = Initial cash + Net capital flow

Implied cash weight = (Implied cash / Adjusted NAV) × 100%

## 4. Scenario Analysis Results

All monetary figures are expressed in USD millions.

| Scenario | Subscription | Redemption | Net Flow | NAV | Implied Cash | Cash Weight |
|---|---:|---:|---:|---:|---:|---:|
| A | 6 | 1 | 5 | 45 | 9 | 20.00% |
| B | 20 | 0 | 20 | 60 | 24 | 40.00% |
| C | 1 | 3 | -2 | 38 | 2 | 5.26% |
| D | 0 | 6 | -6 | 34 | -2 | -5.88% |
| E | 5 | 5 | 0 | 40 | 4 | 10.00% |

Each scenario begins independently from the initial portfolio.

## 5. Redemption Settlement and Liquidity Restoration

Scenario D produces an implied cash shortfall of USD 2 million.

Minimum required cash = 34 × 10% = USD 3.4 million

Required securities liquidation = 2 + 3.4

Required securities liquidation = USD 5.4 million

Final securities value = 36 - 5.4 = USD 30.6 million

Final cash balance = USD 3.4 million

Final NAV = 30.6 + 3.4 = USD 34 million

Final cash weight = (3.4 / 34) × 100% = 10%

## 6. Financial Interpretation

Investor redemptions may require securities liquidation
for two distinct purposes:

- Settlement of outstanding redemption obligations.
- Restoration of minimum cash reserves.

Selling sufficient securities to eliminate a cash shortfall
does not necessarily restore compliance with the fund's
cash mandate.

Negative implied cash represents a funding shortfall
requiring corrective action rather than a permissible
final portfolio position.

The selection of securities for liquidation requires
further consideration of liquidity, concentration,
portfolio risk and investment desirability.

## 7. Cash Mandate and Feasible Capital Deployment

The fund maintains a minimum cash weight of 10% and
a maximum cash weight of 15%.

Let:

V = Adjusted portfolio NAV

C = Implied cash following investor capital flows

D = Net capital deployment

Positive D represents net securities purchases.

Negative D represents net securities liquidation.

Final cash = C - D

Minimum cash = 0.10 × V

Maximum cash = 0.15 × V

For cash mandate compliance:

0.10 × V ≤ C - D ≤ 0.15 × V

Rearranging the inequality:

C - 0.15 × V ≤ D ≤ C - 0.10 × V

This establishes the feasible net capital deployment
region under the cash mandate.

### 7.1 Scenario Results

All monetary figures are expressed in USD millions.

| Scenario | NAV | Implied Cash | Minimum Cash | Maximum Cash | Lower Boundary | Upper Boundary |
|---|---:|---:|---:|---:|---:|---:|
| A | 45 | 9 | 4.50 | 6.75 | 2.25 | 4.50 |
| B | 60 | 24 | 6.00 | 9.00 | 15.00 | 18.00 |
| C | 38 | 2 | 3.80 | 5.70 | -3.70 | -1.80 |
| D | 34 | -2 | 3.40 | 5.10 | -7.10 | -5.40 |
| E | 40 | 4 | 4.00 | 6.00 | -2.00 | 0.00 |

### 7.2 Required Portfolio Adjustments

| Scenario | Permissible Portfolio Adjustment |
|---|---|
| A | Purchase USD 2.25m to USD 4.50m |
| B | Purchase USD 15.00m to USD 18.00m |
| C | Liquidate USD 1.80m to USD 3.70m |
| D | Liquidate USD 5.40m to USD 7.10m |
| E | No adjustment required; liquidation of up to USD 2.00m permitted |

## 8. Financial Implications

### 8.1 Capital Inflows and Deployment Requirements

Investor subscriptions increase the fund's available
cash and may create a requirement to deploy capital
when the maximum permitted cash weight is exceeded.

Scenario B demonstrates that a USD 20 million investor
inflow generates a minimum deployment requirement of
USD 15 million and a maximum cash-based deployment
capacity of USD 18 million.

### 8.2 Capital Outflows and Liquidation Requirements

Investor redemptions may require securities liquidation
even when the fund initially possesses sufficient cash
to settle the redemption.

Scenario C illustrates this distinction. Although the
fund can settle its redemption obligation, additional
liquidation is required to restore its minimum cash
reserve.

Scenario D represents a more severe liquidity condition,
requiring securities liquidation to both settle
redemptions and restore cash mandate compliance.

### 8.3 Financial Feasibility and Investment Desirability

The feasible deployment region establishes the range
of portfolio adjustments permitted under the cash
mandate alone.

It does not determine which securities should be
purchased or liquidated.

Additional liquidity, concentration and portfolio risk
constraints may narrow or eliminate this feasible region.

Investment decisions must therefore consider both
financial feasibility and the economic justification
for proposed portfolio adjustments.

## 9. Market-Induced Cash Mandate Violations

### 9.1 Scenario Construction

Following a USD 20 million investor subscription,
the fund's NAV increases to USD 60 million, with
USD 24 million available in cash.

An illustrative deployment of USD 15 million is
allocated across the four securities.

All monetary figures are expressed in USD millions.

| Security | Initial Holding | Purchase | Adjusted Holding |
|---|---:|---:|---:|
| FXE | 16 | 5 | 21 |
| GLD | 10 | 4 | 14 |
| SPY | 6 | 4 | 10 |
| USO | 4 | 2 | 6 |
| Total | 36 | 15 | 51 |

Remaining cash = 24 - 15 = USD 9 million

Cash weight = (9 / 60) × 100% = 15%

The resulting portfolio satisfies the cash mandate.
The allocation is illustrative and has not been
validated against other portfolio constraints.

### 9.2 Hypothetical Market Movements

| Security | Holding | Return | Profit/Loss | New Value |
|---|---:|---:|---:|---:|
| FXE | 21.00 | -10% | -2.10 | 18.90 |
| GLD | 14.00 | +5% | +0.70 | 14.70 |
| SPY | 10.00 | -10% | -1.00 | 9.00 |
| USO | 6.00 | -20% | -1.20 | 4.80 |
| Total | 51.00 | | -3.60 | 47.40 |

New portfolio NAV = 47.40 + 9.00

New portfolio NAV = USD 56.40 million

Portfolio return = ((56.40 - 60.00) / 60.00) × 100%

Portfolio return = -6.00%

New cash weight = (9.00 / 56.40) × 100%

New cash weight = 15.96%

The decline in securities values results in a breach
of the maximum permitted cash weight despite the
absence of investor capital flows.

### 9.3 Revised Capital Deployment Boundaries

Minimum cash = 56.40 × 0.10 = USD 5.64 million

Maximum cash = 56.40 × 0.15 = USD 8.46 million

Lower deployment boundary = 9.00 - 8.46

Lower deployment boundary = USD 0.54 million

Upper deployment boundary = 9.00 - 5.64

Upper deployment boundary = USD 3.36 million

Feasible deployment region (USD millions):

0.54 ≤ D ≤ 3.36

### 9.4 Minimum Corrective Transaction

Minimum securities purchase = USD 0.54 million

Final securities value = 47.40 + 0.54 = 47.94

Final cash = 9.00 - 0.54 = 8.46

Final NAV = 47.94 + 8.46 = 56.40

Final cash weight = (8.46 / 56.40) × 100% = 15%

The corrective transaction restores cash mandate
compliance without reversing the existing investment
loss.

### 9.5 Verification

| Verification Measure | Result |
|---|---|
| Initial NAV reconciliation | 51 + 9 = 60 |
| Portfolio loss reconciliation | -2.10 + 0.70 - 1.00 - 1.20 = -3.60 |
| Post-shock NAV reconciliation | 47.40 + 9.00 = 56.40 |
| Post-correction NAV reconciliation | 47.94 + 8.46 = 56.40 |
| Final cash mandate compliance | 15.00% |
| Final cash balance non-negative | Satisfied |

## 10. Conclusion

Investor subscriptions, redemptions and market price
movements can independently affect the fund's
capital deployment requirements.

The analysis establishes three principal findings:

1. Additional investor capital does not necessarily
   translate into an equivalent amount of deployable
   investment capital.

2. Securities liquidation may be necessary to restore
   minimum cash reserves even when investor redemptions
   can be settled using existing cash.

3. Market price movements can produce cash mandate
   violations without investor capital flows or
   securities transactions.

The cash-based feasible deployment region provides
an initial financial boundary for portfolio adjustments.

Subsequent analysis will incorporate market liquidity,
concentration and portfolio risk constraints to establish
a more comprehensive capital allocation framework.
