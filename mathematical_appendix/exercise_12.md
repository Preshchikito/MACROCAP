# Mathematical Exercise 12 — Regression-Based Portfolio Sensitivity Analysis

## 1. Objective

Translate estimated historical asset return sensitivities into incremental dollar impacts for alternative MACROCAP portfolio allocations.

The analysis examines the financial implications of a hypothetical change in US equity returns using the regression coefficients estimated in Phase 05.

It also evaluates the limitations of applying individual regression coefficient estimates and confidence intervals to portfolio management decisions.

## 2. Portfolio Inputs

All position values are expressed in millions of US dollars.

| Asset | Baseline | Allocation 1 | Allocation 2 |
|---|---:|---:|---:|
| FXE | 19 | 20 | 19 |
| GLD | 15 | 15 | 15 |
| SPY | 10.5 | 12 | 12 |
| USO | 7 | 7 | 8 |
| Cash | 8.5 | 6 | 6 |
| NAV | 60 | 60 | 60 |

All three portfolios satisfy the illustrative 10% annualised volatility limit established in Phase 04.

## 3. Econometric Inputs

The regression coefficients are estimated using 752 aligned daily return observations covering January 2023 to December 2025.

| Measure | GLD on SPY | USO on SPY |
|---|---:|---:|
| Estimated slope (β̂) | 0.085721 | 0.367005 |
| Newey–West slope standard error | 0.065314 | 0.127339 |
| Robust p-value | 0.189370 | 0.003950 |
| Significant at 5% | No | Yes |

Newey–West heteroskedasticity and autocorrelation consistent standard errors use five lags, no prewhitening and a finite-sample adjustment.

The coefficient estimates remain unchanged from the original OLS regressions.

## 4. Scenario Definition

The hypothetical scenario assumes that SPY returns change from 0% to −2%.

Therefore:

**Δr(SPY) = −2 percentage points**

The analysis measures incremental fitted changes relative to the zero-SPY-return reference scenario.

The regression intercept cancels when calculating this incremental change.

The following assumptions apply:

- Initial position values remain fixed.
- The estimated regression coefficients remain unchanged.
- Transaction costs and market impact are excluded.
- FXE exposure is excluded from the partial sensitivity calculation.
- Cash is assumed to have no incremental sensitivity to the specified equity shock.
- Regression residuals and independent shocks to other explanatory variables are excluded.

This is a hypothetical model-implied sensitivity scenario rather than a forecast of actual future portfolio performance.

## 5. Calculation Methodology

### 5.1 Incremental Fitted Return

**Δr̂ = β̂ × ΔX**

Where:

- Δr̂ = incremental fitted asset return in percentage points.
- β̂ = estimated regression slope.
- ΔX = hypothetical change in the explanatory variable's return.

### 5.2 Incremental Dollar Impact

**ΔP̂ = V × (Δr̂ ÷ 100)**

Where V represents the initial dollar value of the asset holding.

### 5.3 Direct Equity Impact

For the SPY holding:

**ΔP(SPY) = V(SPY) × (Δr(SPY) ÷ 100)**

### 5.4 Combined Partial Portfolio Impact

**ΔP̂(partial) = ΔP̂(GLD) + ΔP(SPY) + ΔP̂(USO)**

### 5.5 Partial NAV Impact

**Partial NAV impact = [ΔP̂(partial) ÷ NAV] × 100%**

## 6. Estimated Asset Return Sensitivities

### 6.1 GLD

Δr̂(GLD) = 0.085721 × (−2)

**Δr̂(GLD) = −0.171442 percentage points**

### 6.2 USO

Δr̂(USO) = 0.367005 × (−2)

**Δr̂(USO) = −0.734010 percentage points**

### 6.3 SPY

**Δr(SPY) = −2.000000 percentage points**

| Asset | Incremental Return Change |
|---|---:|
| GLD | −0.171442 pp |
| SPY | −2.000000 pp |
| USO | −0.734010 pp |

## 7. Baseline Portfolio

### 7.1 GLD Exposure

ΔP̂(GLD) = 15,000,000 × (−0.171442 ÷ 100)

**ΔP̂(GLD) = −$25,716.30**

### 7.2 SPY Exposure

ΔP(SPY) = 10,500,000 × (−2 ÷ 100)

**ΔP(SPY) = −$210,000.00**

### 7.3 USO Exposure

ΔP̂(USO) = 7,000,000 × (−0.734010 ÷ 100)

**ΔP̂(USO) = −$51,380.70**

### 7.4 Combined Partial Portfolio Impact

ΔP̂(partial) = −25,716.30 − 210,000.00 − 51,380.70

**ΔP̂(partial) = −$287,097.00**

### 7.5 Partial NAV Impact

Partial NAV impact = (−287,097 ÷ 60,000,000) × 100%

**Partial NAV impact ≈ −0.4785%**

## 8. Allocation 1

### 8.1 GLD Exposure

ΔP̂(GLD) = 15,000,000 × (−0.171442 ÷ 100)

**ΔP̂(GLD) = −$25,716.30**

### 8.2 SPY Exposure

ΔP(SPY) = 12,000,000 × (−2 ÷ 100)

**ΔP(SPY) = −$240,000.00**

### 8.3 USO Exposure

ΔP̂(USO) = 7,000,000 × (−0.734010 ÷ 100)

**ΔP̂(USO) = −$51,380.70**

### 8.4 Combined Partial Portfolio Impact

ΔP̂(partial) = −25,716.30 − 240,000.00 − 51,380.70

**ΔP̂(partial) = −$317,097.00**

### 8.5 Partial NAV Impact

Partial NAV impact = (−317,097 ÷ 60,000,000) × 100%

**Partial NAV impact ≈ −0.5285%**

## 9. Allocation 2

### 9.1 GLD Exposure

ΔP̂(GLD) = 15,000,000 × (−0.171442 ÷ 100)

**ΔP̂(GLD) = −$25,716.30**

### 9.2 SPY Exposure

ΔP(SPY) = 12,000,000 × (−2 ÷ 100)

**ΔP(SPY) = −$240,000.00**

### 9.3 USO Exposure

ΔP̂(USO) = 8,000,000 × (−0.734010 ÷ 100)

**ΔP̂(USO) = −$58,720.80**

### 9.4 Combined Partial Portfolio Impact

ΔP̂(partial) = −25,716.30 − 240,000.00 − 58,720.80

**ΔP̂(partial) = −$324,437.10**

### 9.5 Partial NAV Impact

Partial NAV impact = (−324,437.10 ÷ 60,000,000) × 100%

**Partial NAV impact ≈ −0.5407%**

## 10. Comparative Portfolio Results

| Measure | Baseline | Allocation 1 | Allocation 2 |
|---|---:|---:|---:|
| GLD impact | −$25,716.30 | −$25,716.30 | −$25,716.30 |
| SPY impact | −$210,000.00 | −$240,000.00 | −$240,000.00 |
| USO impact | −$51,380.70 | −$51,380.70 | −$58,720.80 |
| Combined partial impact | −$287,097.00 | −$317,097.00 | −$324,437.10 |
| Partial NAV impact | −0.4785% | −0.5285% | −0.5407% |
| Historical annualised volatility | 7.6187% | 7.8816% | 8.1130% |

### 10.1 Allocation 1 Relative to Baseline

The additional direct SPY exposure is:

12,000,000 − 10,500,000 = 1,500,000

The additional estimated loss magnitude is:

1,500,000 × (2 ÷ 100)

**Additional loss = $30,000.00**

### 10.2 Allocation 2 Relative to Allocation 1

The additional USO exposure is:

8,000,000 − 7,000,000 = 1,000,000

The additional estimated loss magnitude is:

1,000,000 × (0.734010 ÷ 100)

**Additional loss = $7,340.10**

Independent reconciliation:

324,437.10 − 317,097.00 = 7,340.10

### 10.3 Allocation 2 Relative to Baseline

Additional estimated loss = 324,437.10 − 287,097.00

**Additional estimated loss = $37,340.10**

Independent reconciliation:

30,000.00 + 7,340.10 = 37,340.10

The baseline has the smallest estimated loss under the specified partial equity sensitivity scenario.

## 11. Estimation Uncertainty

### 11.1 Robust Confidence Interval Formula

The approximate asymptotic normal 95% confidence interval is:

**CI = β̂ ± 1.96 × SE(β̂)**

### 11.2 GLD-on-SPY Confidence Interval

β̂ = 0.085721

SE(β̂) = 0.065314

Margin of error:

ME = 1.96 × 0.065314

ME ≈ 0.12801544

Lower boundary:

L = 0.085721 − 0.12801544

L ≈ −0.04229444

Upper boundary:

U = 0.085721 + 0.12801544

U ≈ 0.21373644

**95% CI ≈ [−0.0423, 0.2137]**

The interval contains zero.

### 11.3 USO-on-SPY Confidence Interval

β̂ = 0.367005

SE(β̂) = 0.127339

Margin of error:

ME = 1.96 × 0.127339

ME = 0.24958444

Lower boundary:

L = 0.367005 − 0.24958444

L = 0.11742056

Upper boundary:

U = 0.367005 + 0.24958444

U = 0.61658944

**95% CI ≈ [0.1174, 0.6166]**

The interval excludes zero.

### 11.4 Comparative Uncertainty

| Model | Estimated Slope | Robust 95% CI | Contains Zero |
|---|---:|---|---|
| GLD on SPY | 0.0857 | [−0.0423, 0.2137] | Yes |
| USO on SPY | 0.3670 | [0.1174, 0.6166] | No |

The USO-on-SPY regression provides stronger statistical evidence of positive equity sensitivity under the specified robust inference methodology.

The insignificant GLD-on-SPY coefficient does not establish that GLD has zero equity sensitivity.

These confidence intervals quantify coefficient estimation uncertainty. They are not prediction intervals for future asset returns.

## 12. Aggregate Portfolio Sensitivity

The partial dollar sensitivity coefficient can be expressed as:

**B = V(GLD) × β̂(GLD) + V(SPY) + V(USO) × β̂(USO)**

Where B represents the estimated dollar impact of a unit change in the decimal SPY return.

For the baseline portfolio:

B = 15,000,000 × 0.085721
    + 10,500,000
    + 7,000,000 × 0.367005

B = 1,285,815 + 10,500,000 + 2,569,035

**B = $14,354,850**

Applying the hypothetical −2% equity return change:

ΔP̂(partial) = 14,354,850 × (−0.02)

**ΔP̂(partial) = −$287,097.00**

This reconciles with the sum of the individual asset impacts.

### 12.1 Aggregate Estimation Uncertainty

For two weighted coefficient estimates:

Var(aβ̂₁ + bβ̂₂)
= a²Var(β̂₁) + b²Var(β̂₂)
+ 2abCov(β̂₁, β̂₂)

Where a and b represent fixed position values or exposure weights.

The individual coefficient standard errors do not provide the covariance between the two coefficient estimators.

Consequently, adding individual confidence interval boundaries does not generally produce an aggregate interval with exactly 95% coverage.

A valid aggregate sensitivity confidence interval would require an appropriate joint covariance estimate or direct regression of the partial portfolio return series on SPY returns.

## 13. Financial Interpretation

The baseline portfolio experiences the smallest estimated loss because it holds less direct SPY exposure than both alternative allocations and less USO exposure than Allocation 2.

Allocation 1 exhibits lower estimated partial equity sensitivity than Allocation 2.

However, the additional $1 million in USO exposure within Allocation 2 replaces $1 million of FXE exposure. Since FXE sensitivity is excluded from this scenario, the result does not quantify the complete risk implications of that substitution.

The estimated equity sensitivity of GLD is relatively small in the full historical sample, but the coefficient remains uncertain and is sensitive to influential observations.

The positive USO-on-SPY relationship may reflect shared responses to economic growth expectations. It does not establish that equity movements cause oil returns.

The results support further investigation of the underlying macroeconomic drivers of each asset before making an allocation recommendation.

## 14. Limitations

- The scenario excludes FXE and independent movements in other economic variables.
- The regressions use contemporaneous historical returns.
- Regression residuals are excluded from the incremental fitted impacts.
- Estimated return sensitivities may change across market regimes.
- The models do not establish causal relationships.
- Coefficient confidence intervals do not measure complete portfolio return uncertainty.
- Transaction costs and market impact are excluded.
- Lower partial equity sensitivity does not necessarily establish superior expected risk-adjusted performance.
- Historical volatility estimates do not guarantee future volatility.

## 15. Portfolio Management Implications

The partial sensitivity results should be considered alongside:

- Historical covariance and portfolio volatility.
- Liquidity and capital deployment constraints.
- Investment mandate compliance and available risk headroom.
- Historical and hypothetical stress scenarios.
- Expected asset returns and economic fundamentals.
- Security-specific investment research.
- Estimation uncertainty and relationship stability.

The econometric analysis informs portfolio decisions but does not automatically determine the preferred allocation.

## 16. Conclusion

The analysis demonstrates how historical regression coefficients can be translated into incremental financial exposure under a hypothetical market scenario.

The baseline has the smallest estimated partial loss, followed by Allocation 1 and Allocation 2.

Although Allocation 1 exhibits lower partial equity sensitivity than Allocation 2, this result alone is insufficient to establish its overall investment superiority.

A final allocation recommendation requires integration of the quantitative findings with security-specific investment research and the fund's investment objectives.
