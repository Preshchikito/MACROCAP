# Mathematical Exercise 11 — Hypothesis Testing and Confidence Intervals

## 1. Objective

Evaluate the statistical significance and estimation uncertainty of the GLD-on-FXE and GLD-on-SPY regression models developed in Mathematical Exercise 10.

The analysis examines whether the estimated population slopes differ significantly from zero and compares the precision of the estimated coefficients.

## 2. Statistical Inputs

Both regression models use the same five aligned historical daily return observations.

| Measure | GLD on FXE | GLD on SPY |
|---|---:|---:|
| Sample size (n) | 5 | 5 |
| Estimated intercept (α̂) | 0.49549315 | 0.30361579 |
| Estimated slope (β̂) | 0.49511310 | 0.76773054 |
| Explanatory variable variance (sₓ²) | 1.18080230 | 1.72992367 |
| SSE | 4.14751696 | 1.22681172 |
| SST | 5.30535023 | 5.30535023 |
| R² | 0.21823880 | 0.76875952 |

Returns are measured in percentage-point units.

Variance and sums of squares are measured in squared percentage-point units.

## 3. Hypothesis Testing Framework

### 3.1 Null Hypothesis

**H₀: β = 0**

The population regression slope equals zero.

### 3.2 Alternative Hypothesis

**H₁: β ≠ 0**

The population regression slope differs from zero.

A two-tailed test is employed because both positive and negative return sensitivities are relevant to portfolio management.

### 3.3 Significance Levels

The primary significance level is 5%.

The 1% and 10% significance levels are included for supplementary comparison.

The significance threshold is established before evaluating the regression results.

| Significance Level | Confidence Level |
|---|---:|
| 1% | 99% |
| 5% | 95% |
| 10% | 90% |

### 3.4 Statistical Assumptions

Classical small-sample OLS inference relies on appropriate assumptions, including:

- Correct linear model specification.
- Zero conditional mean of the regression errors.
- Constant conditional error variance.
- Conditional independence of errors.
- Normally distributed errors conditional on the explanatory observations.

These assumptions may not hold for financial return data.

## 4. Hypothesis Testing Methodology

### 4.1 Residual Degrees of Freedom

Each regression estimates two parameters: the intercept and slope.

**df = n − 2**

### 4.2 Estimated Error Variance

**sₑ² = SSE ÷ (n − 2)**

### 4.3 Residual Standard Error

**sₑ = √(sₑ²)**

### 4.4 Explanatory Variable Sum of Squared Deviations

Sₓₓ = ∑ᵢ₌₁ⁿ (Xᵢ − X̄)²

Using the sample variance identity:

**Sₓₓ = (n − 1) × sₓ²**

### 4.5 Standard Error of the Slope

**SE(β̂) = √(sₑ² ÷ Sₓₓ)**

### 4.6 Test Statistic

**t = (β̂ − β₀) ÷ SE(β̂)**

Where β₀ represents the hypothesised population slope.

Under H₀:

β₀ = 0

Therefore:

**t = β̂ ÷ SE(β̂)**

### 4.7 Decision Rule

Reject H₀ when the absolute calculated t-statistic is greater than or equal to the corresponding critical value.

Equivalently, reject H₀ when the p-value is less than or equal to the significance level.

For three residual degrees of freedom:

| Two-Tailed Significance Level | Critical t-Value |
|---|---:|
| 1% | ±5.84090931 |
| 5% | ±3.18244631 |
| 10% | ±2.35336343 |

The p-value measures the probability of observing a test statistic at least as extreme as the calculated statistic, assuming the null hypothesis and statistical assumptions hold.

It does not represent the probability that the null hypothesis is true.

## 5. Model A — GLD on FXE

### 5.1 Residual Degrees of Freedom

df = 5 − 2

**df = 3**

### 5.2 Estimated Error Variance

sₑ² = SSE ÷ df

sₑ² ≈ 4.14751696 ÷ 3

**sₑ² ≈ 1.38250565**

### 5.3 Residual Standard Error

sₑ = √(sₑ²)

sₑ ≈ √1.38250565

**sₑ ≈ 1.17580001**

### 5.4 Explanatory Variable Sum of Squared Deviations

Sₓₓ = (n − 1) × sₓ²

Sₓₓ ≈ 4 × 1.18080230

**Sₓₓ ≈ 4.72320920**

### 5.5 Standard Error of the Slope

SE(β̂) = √(sₑ² ÷ Sₓₓ)

SE(β̂) ≈ √(1.38250565 ÷ 4.72320920)

**SE(β̂) ≈ 0.54102193**

### 5.6 Test Statistic

t = β̂ ÷ SE(β̂)

t ≈ 0.49511310 ÷ 0.54102193

**t ≈ 0.91514425**

### 5.7 P-Value

Using Student's t-distribution with three degrees of freedom:

p = 2 × P(T ≥ |t|)

**p ≈ 0.42759810**

### 5.8 Hypothesis Testing Decisions

| Significance Level | Decision |
|---|---|
| 1% | Fail to reject H₀ |
| 5% | Fail to reject H₀ |
| 10% | Fail to reject H₀ |

The estimated FXE sensitivity is not statistically significant at any of the three examined significance levels.

This does not establish that the population slope equals zero. It indicates insufficient evidence to reject the null hypothesis under the specified testing framework.

## 6. Model B — GLD on SPY

### 6.1 Residual Degrees of Freedom

df = 5 − 2

**df = 3**

### 6.2 Estimated Error Variance

sₑ² = SSE ÷ df

sₑ² ≈ 1.22681172 ÷ 3

**sₑ² ≈ 0.40893724**

### 6.3 Residual Standard Error

sₑ = √(sₑ²)

sₑ ≈ √0.40893724

**sₑ ≈ 0.63948201**

### 6.4 Explanatory Variable Sum of Squared Deviations

Sₓₓ = (n − 1) × sₓ²

Sₓₓ ≈ 4 × 1.72992367

**Sₓₓ ≈ 6.91969467**

### 6.5 Standard Error of the Slope

SE(β̂) = √(sₑ² ÷ Sₓₓ)

SE(β̂) ≈ √(0.40893724 ÷ 6.91969467)

**SE(β̂) ≈ 0.24309995**

### 6.6 Test Statistic

t = β̂ ÷ SE(β̂)

t ≈ 0.76773054 ÷ 0.24309995

**t ≈ 3.15808600**

### 6.7 P-Value

Using Student's t-distribution with three degrees of freedom:

p = 2 × P(T ≥ |t|)

**p ≈ 0.05094630**

### 6.8 Hypothesis Testing Decisions

| Significance Level | Decision |
|---|---|
| 1% | Fail to reject H₀ |
| 5% | Fail to reject H₀ |
| 10% | Reject H₀ |

At the primary 5% significance level:

3.15808600 < 3.18244631

Similarly:

0.05094630 > 0.05

Therefore, the null hypothesis cannot be rejected at the primary significance level.

The estimated slope is statistically significant at the supplementary 10% threshold, but not at 5% or 1%.

The primary significance threshold remains unchanged.

## 7. Confidence Interval Methodology

A confidence interval quantifies estimation uncertainty surrounding the population slope.

The classical confidence interval is:

**CI = β̂ ± t꜀ × SE(β̂)**

Where:

- β̂ = estimated slope coefficient.
- t꜀ = critical t-value at the selected confidence level.
- SE(β̂) = standard error of the estimated slope.

The margin of error is:

**ME = t꜀ × SE(β̂)**

The lower boundary is:

**L = β̂ − ME**

The upper boundary is:

**U = β̂ + ME**

The interval width is:

**W = U − L = 2 × ME**

For three residual degrees of freedom:

| Confidence Level | Critical t-Value |
|---|---:|
| 90% | 2.35336343 |
| 95% | 3.18244631 |
| 99% | 5.84090931 |

Under frequentist inference, a confidence level describes the long-run coverage of the interval construction procedure.

A 95% confidence interval does not assign a 95% probability to the fixed population slope lying within the particular observed interval.

## 8. Model A — GLD on FXE Confidence Intervals

The estimated slope and standard error are:

β̂ ≈ 0.49511310

SE(β̂) ≈ 0.54102193

### 8.1 90% Confidence Interval

ME ≈ 2.35336343 × 0.54102193

ME ≈ 1.27322122

L ≈ 0.49511310 − 1.27322122

L ≈ −0.77810812

U ≈ 0.49511310 + 1.27322122

U ≈ 1.76833432

W ≈ 2 × 1.27322122

W ≈ 2.54644244

**90% CI = [−0.7781, 1.7683]**

### 8.2 95% Confidence Interval

ME ≈ 3.18244631 × 0.54102193

ME ≈ 1.72177323

L ≈ 0.49511310 − 1.72177323

L ≈ −1.22666013

U ≈ 0.49511310 + 1.72177323

U ≈ 2.21688634

W ≈ 2 × 1.72177323

W ≈ 3.44354647

**95% CI = [−1.2267, 2.2169]**

### 8.3 99% Confidence Interval

ME ≈ 5.84090931 × 0.54102193

ME ≈ 3.16006001

L ≈ 0.49511310 − 3.16006001

L ≈ −2.66494691

U ≈ 0.49511310 + 3.16006001

U ≈ 3.65517311

W ≈ 2 × 3.16006001

W ≈ 6.32012002

**99% CI = [−2.6649, 3.6552]**

### 8.4 Summary

| Confidence Level | Lower Boundary | Upper Boundary | Width | Contains Zero |
|---|---:|---:|---:|---|
| 90% | −0.7781 | 1.7683 | 2.5464 | Yes |
| 95% | −1.2267 | 2.2169 | 3.4435 | Yes |
| 99% | −2.6649 | 3.6552 | 6.3201 | Yes |

All three intervals contain zero.

The observed sample is consistent with a wide range of potential population slope values, including negative and positive sensitivities.

## 9. Model B — GLD on SPY Confidence Intervals

The estimated slope and standard error are:

β̂ ≈ 0.76773054

SE(β̂) ≈ 0.24309995

### 9.1 90% Confidence Interval

ME ≈ 2.35336343 × 0.24309995

ME ≈ 0.57210253

L ≈ 0.76773054 − 0.57210253

L ≈ 0.19562801

U ≈ 0.76773054 + 0.57210253

U ≈ 1.33983307

W ≈ 2 × 0.57210253

W ≈ 1.14420506

**90% CI = [0.1956, 1.3398]**

### 9.2 95% Confidence Interval

ME ≈ 3.18244631 × 0.24309995

ME ≈ 0.77365253

L ≈ 0.76773054 − 0.77365253

L ≈ −0.00592199

U ≈ 0.76773054 + 0.77365253

U ≈ 1.54138307

W ≈ 2 × 0.77365253

W ≈ 1.54730506

**95% CI = [−0.0059, 1.5414]**

### 9.3 99% Confidence Interval

ME ≈ 5.84090931 × 0.24309995

ME ≈ 1.41992475

L ≈ 0.76773054 − 1.41992475

L ≈ −0.65219421

U ≈ 0.76773054 + 1.41992475

U ≈ 2.18765529

W ≈ 2 × 1.41992475

W ≈ 2.83984950

**99% CI = [−0.6522, 2.1877]**

### 9.4 Summary

| Confidence Level | Lower Boundary | Upper Boundary | Width | Contains Zero |
|---|---:|---:|---:|---|
| 90% | 0.1956 | 1.3398 | 1.1442 | No |
| 95% | −0.0059 | 1.5414 | 1.5473 | Yes |
| 99% | −0.6522 | 2.1877 | 2.8398 | Yes |

The 90% confidence interval excludes zero, while the 95% and 99% intervals contain zero.

These findings agree with the corresponding two-tailed hypothesis-testing decisions.

## 10. Comparative Results

### 10.1 Statistical Significance

| Measure | GLD on FXE | GLD on SPY |
|---|---:|---:|
| Observations | 5 | 5 |
| Residual degrees of freedom | 3 | 3 |
| Estimated slope | 0.49511310 | 0.76773054 |
| Estimated error variance | 1.38250565 | 0.40893724 |
| Residual standard error | 1.17580001 | 0.63948201 |
| Slope standard error | 0.54102193 | 0.24309995 |
| t-statistic | 0.91514425 | 3.15808600 |
| p-value | 0.42759810 | 0.05094630 |
| R² | 0.21823880 | 0.76875952 |
| Significant at 1% | No | No |
| Significant at 5% | No | No |
| Significant at 10% | No | Yes |

Neither regression satisfies the primary 5% significance criterion.

### 10.2 Comparison of Estimation Precision

| Measure | GLD on FXE | GLD on SPY |
|---|---:|---:|
| 90% interval width | 2.5464 | 1.1442 |
| 95% interval width | 3.4435 | 1.5473 |
| 99% interval width | 6.3201 | 2.8398 |

The absolute reduction in 95% confidence interval width is:

ΔW ≈ 3.44354647 − 1.54730506

**ΔW ≈ 1.89624141**

The relative reduction is:

Reduction ≈ (1.89624141 ÷ 3.44354647) × 100%

**Reduction ≈ 55.07%**

The GLD-on-SPY slope is estimated with greater precision within this sample.

Greater estimation precision does not establish greater forecasting reliability or economic usefulness.

## 11. Numerical Reconciliation

### 11.1 Confidence Interval Symmetry

Each interval is centred on its estimated slope:

**(L + U) ÷ 2 = β̂**

### 11.2 Interval Width Identity

For each confidence interval:

**W = U − L = 2 × ME**

### 11.3 Confidence Level and Interval Width

For each regression:

**W₉₀ < W₉₅ < W₉₉**

Increasing the confidence level increases the interval width when the sample and standard error remain unchanged.

### 11.4 Hypothesis Test and Confidence Interval Agreement

| Model | 90% CI Excludes Zero | 95% CI Excludes Zero | 99% CI Excludes Zero |
|---|---|---|---|
| GLD on FXE | No | No | No |
| GLD on SPY | Yes | No | No |

These results reconcile with the hypothesis-testing decisions at the corresponding 10%, 5% and 1% significance levels.

### 11.5 Relationship Between R² and the Test Statistic

For simple OLS regression with an intercept, the slope test against zero can also be verified using:

**t² = (n − 2) × R² ÷ (1 − R²)**

This identity provides an alternative numerical verification of the calculated test statistic.

The numerical results satisfy the mathematical identities within rounding tolerance.

Calculations use unrounded intermediate quantities. Minor discrepancies may arise when independently calculating results from displayed rounded values.

## 12. Statistical Significance and Economic Significance

Statistical significance evaluates the compatibility of observed results with a specified null hypothesis under the statistical assumptions.

Economic significance concerns whether an estimated relationship is sufficiently meaningful to influence investment or portfolio management decisions.

A statistically significant coefficient may have limited practical importance if its magnitude is negligible.

Similarly, an economically substantial estimated coefficient may be accompanied by considerable statistical uncertainty.

Investment decisions must also consider:

- Transaction costs and market impact.
- Liquidity constraints.
- Portfolio risk limits.
- Stability of estimated relationships.
- Investment mandate requirements.
- Macroeconomic conditions.
- Out-of-sample reliability.

A slope exceeding one represents return sensitivity and does not necessarily indicate financial leverage.

## 13. Portfolio Management Implications

The positive estimated GLD-on-SPY slope suggests that gold and US equity returns exhibited positive linear co-movement within the observed period.

However, the 95% confidence interval contains zero and extends from a slightly negative slope to a substantially positive slope.

This uncertainty limits the conclusions that can reasonably be drawn regarding the underlying magnitude and direction of the relationship.

Neither regression provides sufficient evidence to justify increasing or reducing GLD exposure independently.

The findings should be considered alongside portfolio covariance, historical stress performance, liquidity constraints and security-specific investment research.

## 14. Limitations

- Both regressions contain only five daily observations.
- Each model has only three residual degrees of freedom.
- Classical standard errors may be unreliable when their assumptions are violated.
- Financial returns may exhibit changing volatility and serial dependence.
- Estimated relationships may vary across economic regimes.
- Contemporaneous statistical association does not establish causation.
- Neither statistical significance nor a narrow confidence interval establishes forecasting ability.
- A larger sample may improve estimation precision but does not guarantee parameter stability.

## 15. Conclusion

The analysis demonstrates classical OLS hypothesis testing, standard error estimation, statistical significance assessment and confidence interval construction.

The GLD-on-SPY model exhibits stronger statistical evidence and greater estimation precision than the GLD-on-FXE model within the five-day sample.

Nevertheless, neither estimated slope satisfies the primary 5% significance criterion.

Further investigation using the complete 752-observation historical dataset is required before incorporating the estimated relationships into the MACROCAP portfolio manager recommendation.
