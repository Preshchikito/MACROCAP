# Mathematical Exercise 01 — Investor Capital Flows and Cash Mandate Analysis

## 1. Objective

To determine the impact of investor subscriptions and redemptions on portfolio net asset value (NAV), available cash and permissible capital deployment under a specified fund mandate.

## 2. Initial Portfolio

| Asset | Asset Class | Market Value (USD) |
|---|---|---:|
| FXE | Currency | 16,000,000 |
| GLD | Precious Metal | 10,000,000 |
| SPY | Equity | 6,000,000 |
| USO | Commodity | 4,000,000 |
| Cash | Cash | 4,000,000 |

## 3. Model Assumptions

| Parameter | Value |
|---|---:|
| Investor subscription | $6,000,000 |
| Investor redemption | $1,000,000 |
| Minimum cash weight | 10% |
| Maximum cash weight | 15% |

The model assumes a long-only, unleveraged portfolio with immediate cash settlement, no outstanding liabilities, no transaction costs and no market price movements.

All portfolio inputs are synthetic.

## 4. Mathematical Workings

All monetary figures in the calculations below are expressed in millions of US dollars.

### 4.1 Initial Portfolio NAV

**Formula:** NAV = Total investment holdings + Cash

**Calculation:**

NAV = 16 + 10 + 6 + 4 + 4

**NAV = $40 million**

### 4.2 Initial Cash Weight

**Formula:** Cash weight = (Cash ÷ NAV) × 100%

**Calculation:**

Cash weight = (4 ÷ 40) × 100%

**Cash weight = 10%**

### 4.3 Net Investor Capital Flow

**Formula:** Net capital flow = Subscription − Redemption

**Calculation:**

Net capital flow = 6 − 1

**Net capital flow = $5 million**

### 4.4 Adjusted Portfolio NAV

**Formula:** Adjusted NAV = Initial NAV + Net capital flow

**Calculation:**

Adjusted NAV = 40 + 5

**Adjusted NAV = $45 million**

### 4.5 Adjusted Cash Balance

**Formula:** Adjusted cash = Initial cash + Net capital flow

**Calculation:**

Adjusted cash = 4 + 5

**Adjusted cash = $9 million**

### 4.6 Adjusted Cash Weight

**Formula:** Cash weight = (Adjusted cash ÷ Adjusted NAV) × 100%

**Calculation:**

Cash weight = (9 ÷ 45) × 100%

**Cash weight = 20%**

The adjusted cash weight exceeds the maximum permitted cash weight of 15%.

### 4.7 Minimum Permitted Cash Holding

**Formula:** Minimum cash holding = Adjusted NAV × Minimum cash weight

**Calculation:**

Minimum cash holding = 45 × 0.10

**Minimum cash holding = $4.50 million**

### 4.8 Maximum Permitted Cash Holding

**Formula:** Maximum cash holding = Adjusted NAV × Maximum cash weight

**Calculation:**

Maximum cash holding = 45 × 0.15

**Maximum cash holding = $6.75 million**

### 4.9 Minimum Required Capital Deployment

**Formula:** Minimum deployment = Maximum of (0, Available cash − Maximum cash holding)

**Calculation:**

Minimum deployment = 9 − 6.75

**Minimum deployment = $2.25 million**

The fund must invest at least this amount to reduce its cash balance to the maximum permitted level.

### 4.10 Maximum Permitted Capital Deployment

**Formula:** Maximum deployment = Available cash − Minimum cash holding

**Calculation:**

Maximum deployment = 9 − 4.50

**Maximum deployment = $4.50 million**

Investing more than this amount would violate the minimum cash reserve requirement.

## 5. Feasible Deployment Region

Let D represent additional capital deployment in millions of US dollars.

The remaining cash balance must satisfy the following inequality:

**4.50 ≤ 9 − D ≤ 6.75**

Rearranging:

**2.25 ≤ D ≤ 4.50**

Therefore, under the cash mandate alone, the fund must deploy between $2.25 million and $4.50 million.

Additional liquidity, concentration and portfolio risk constraints may further restrict this feasible region.

## 6. Illustrative Capital Deployment Scenario

Assume the fund purchases $3 million worth of GLD using available cash.

| Financial Measure | Calculation | Result |
|---|---|---:|
| Remaining cash | 9 − 3 | $6.00m |
| Investment holdings | 36 + 3 | $39.00m |
| Portfolio NAV | 39 + 6 | $45.00m |
| Cash weight | (6 ÷ 45) × 100% | 13.33% |

The resulting cash weight of 13.33% satisfies the fund's cash mandate of 10% to 15%.

The purchase represents an asset swap: cash is exchanged for GLD shares of equal market value. Consequently, total portfolio NAV remains unchanged in the absence of transaction costs and market price movements.

## 7. Summary of Financial Results

| Financial Measure | Result |
|---|---:|
| Initial NAV | $40.00m |
| Initial cash weight | 10.00% |
| Net investor capital inflow | $5.00m |
| Adjusted NAV | $45.00m |
| Adjusted cash balance | $9.00m |
| Adjusted cash weight | 20.00% |
| Minimum permitted cash holding | $4.50m |
| Maximum permitted cash holding | $6.75m |
| Minimum required deployment | $2.25m |
| Maximum permitted deployment | $4.50m |

## 8. Financial Interpretation

Maintaining an adequate cash reserve serves three important purposes:

- **Investor liquidity:** Enables the fund to meet investor redemptions without unnecessarily liquidating existing positions.
- **Operational and settlement buffer:** Provides liquidity for fund expenses and settlement obligations.
- **Investment flexibility:** Preserves capital for attractive investment opportunities.

Investing the entire available cash balance would reduce the cash weight to zero, violating the minimum cash reserve requirement.

## 9. Conclusion

The net investor inflow increases total fund NAV from $40 million to $45 million and available cash from $4 million to $9 million.

However, available cash does not represent unrestricted deployable capital.

Under the specified cash mandate, permissible capital deployment ranges from $2.25 million to $4.50 million.

The actual feasible allocation remains subject to additional liquidity, concentration and portfolio risk constraints examined in subsequent stages of MACROCAP.
