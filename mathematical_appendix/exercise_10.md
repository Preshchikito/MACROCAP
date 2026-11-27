
# Mathematical Exercise 10 — Simple Linear Regression and Explanatory Power

## 1. Objective

Estimate the linear sensitivity of GLD returns to FXE and SPY returns using ordinary least squares (OLS), and compare the in-sample explanatory power of both regression models.

## 2. Historical Data

The analysis uses the first five aligned daily adjusted-price return observations from the MACROCAP historical dataset.

Returns are expressed in percentage-point units.

| Date | FXE (%) | GLD (%) | SPY (%) |
|---|---:|---:|---:|
| 2023-01-03 | −1.4091659613 | 0.8370656532 | −0.4209758377 |
| 2023-01-04 | 0.4312584304 | 0.9411905959 | 0.7720132105 |
| 2023-01-05 | −0.7156831224 | −1.2451461860 | −1.1413528538 |
| 2023-01-06 | 1.1739622343 | 1.8707496842 | 2.2932219922 |
| 2023-01-09 | 0.8244188519 | 0.2245117579 | −0.0567056912 |

## 3. Statistical Inputs

| Statistic | Value |
|---|---:|
| Mean FXE return | 0.06095809 |
| Mean GLD return | 0.52567430 |
| Mean SPY return | 0.28924016 |
| FXE sample variance | 1.18080230 |
| GLD sample variance | 1.32633756 |
| SPY sample variance | 1.72992367 |
| FXE–GLD covariance | 0.58463069 |
| SPY–GLD covariance | 1.32811523 |
| FXE–GLD correlation | 0.46716036 |
| SPY–GLD correlation | 0.87678933 |

Variance and covariance are expressed in squared percentage-point units.

The symbol rₓᵧ denotes the sample correlation coefficient throughout this exercise.

## 4. Regression Methodology

The simple linear regression model is:

**Yᵢ = α + βXᵢ + εᵢ**

Where:

- Yᵢ = dependent variable.
- Xᵢ = explanatory variable.
- α = population intercept.
- β = population slope coefficient.
- εᵢ = unobserved error term.
- n = number of observations.

Ordinary least squares estimates the intercept and slope by minimising the sum of squared residuals:

**∑ᵢ₌₁ⁿ (Yᵢ − α − βXᵢ)²**

### 4.1 Slope Estimator

**β̂ = [∑ᵢ₌₁ⁿ (Xᵢ − X̄)(Yᵢ − Ȳ)] ÷ [∑ᵢ₌₁ⁿ (Xᵢ − X̄)²]**

Equivalently:

**β̂ = Cov(X,Y) ÷ Var(X)**

Where:

- X̄ = sample mean of the explanatory variable.
- Ȳ = sample mean of the dependent variable.
- β̂ = estimated slope coefficient.

### 4.2 Intercept Estimator

**α̂ = Ȳ − β̂X̄**

### 4.3 Fitted Value

**Ŷᵢ = α̂ + β̂Xᵢ**

### 4.4 Residual

**eᵢ = Yᵢ − Ŷᵢ**

A positive residual indicates that the fitted model underestimated the observed return.

A negative residual indicates that the fitted model overestimated the observed return.

## 5. Model A — GLD on FXE

The dependent variable is GLD's daily return, while the explanatory variable is FXE's daily return.

Yᵢ = r(GLD)ᵢ

Xᵢ = r(FXE)ᵢ

The symbol r̂ denotes a fitted return.

### 5.1 Slope Estimation

β̂ = Cov(X,Y) ÷ Var(X)

β̂ ≈ 0.58463069 ÷ 1.18080230

**β̂ ≈ 0.49511310**

### 5.2 Intercept Estimation

α̂ = Ȳ − β̂X̄

α̂ ≈ 0.52567430 − (0.49511310 × 0.06095809)

**α̂ ≈ 0.49549315**

### 5.3 Fitted Regression Equation

**r̂(GLD) = 0.49549315 + 0.49511310 × r(FXE)**

A one-percentage-point increase in FXE returns is associated with an estimated 0.4951-percentage-point increase in fitted GLD returns within the sample.

The intercept represents the fitted GLD return when the FXE return equals zero.

### 5.4 Conditional Return Estimates

For an FXE return of +1%:

r̂(GLD) = 0.49549315 + (0.49511310 × 1)

**r̂(GLD) ≈ 0.9906%**

For an FXE return of −1%:

r̂(GLD) = 0.49549315 + (0.49511310 × (−1))

**r̂(GLD) ≈ 0.0004%**

For an FXE return of 0%:

r̂(GLD) = 0.49549315 + (0.49511310 × 0)

**r̂(GLD) ≈ 0.4955%**

For an FXE return of +2%:

r̂(GLD) = 0.49549315 + (0.49511310 × 2)

**r̂(GLD) ≈ 1.4857%**

| FXE Return | Fitted GLD Return |
|---|---:|
| +1% | 0.9906% |
| −1% | 0.0004% |
| 0% | 0.4955% |
| +2% | 1.4857% |

The +2% scenario extrapolates beyond the observed FXE return range.

## 6. Model B — GLD on SPY

The dependent variable is GLD's daily return, while the explanatory variable is SPY's daily return.

Yᵢ = r(GLD)ᵢ

Xᵢ = r(SPY)ᵢ

### 6.1 Slope Estimation

β̂ = Cov(X,Y) ÷ Var(X)

β̂ ≈ 1.32811523 ÷ 1.72992367

**β̂ ≈ 0.76773054**

### 6.2 Intercept Estimation

α̂ = Ȳ − β̂X̄

α̂ ≈ 0.52567430 − (0.76773054 × 0.28924016)

**α̂ ≈ 0.30361579**

### 6.3 Fitted Regression Equation

**r̂(GLD) = 0.30361579 + 0.76773054 × r(SPY)**

A one-percentage-point increase in SPY returns is associated with an estimated 0.7677-percentage-point increase in fitted GLD returns within the sample.

The intercept represents the fitted GLD return when the SPY return equals zero.

### 6.4 Conditional Return Estimates

For a SPY return of +1%:

r̂(GLD) = 0.30361579 + (0.76773054 × 1)

**r̂(GLD) ≈ 1.0713%**

For a SPY return of −1%:

r̂(GLD) = 0.30361579 + (0.76773054 × (−1))

**r̂(GLD) ≈ −0.4641%**

For a SPY return of 0%:

r̂(GLD) = 0.30361579 + (0.76773054 × 0)

**r̂(GLD) ≈ 0.3036%**

For a SPY return of +2%:

r̂(GLD) = 0.30361579 + (0.76773054 × 2)

**r̂(GLD) ≈ 1.8391%**

| SPY Return | Fitted GLD Return |
|---|---:|
| +1% | 1.0713% |
| −1% | −0.4641% |
| 0% | 0.3036% |
| +2% | 1.8391% |

These estimates describe fitted contemporaneous relationships and are not guaranteed investment returns.

## 7. Fitted Values and Residual Analysis

### 7.1 Model A — GLD on FXE

For the first historical observation:

**Fitted value**

Ŷ₁ = α̂ + β̂X₁

Ŷ₁ ≈ 0.49549315 + (0.49511310 × (−1.4091659613))

**Ŷ₁ ≈ −0.20220338**

**Residual**

e₁ = Y₁ − Ŷ₁

e₁ ≈ 0.83706565 − (−0.20220338)

**e₁ ≈ 1.03926903**

**Squared residual**

e₁² ≈ (1.03926903)²

**e₁² ≈ 1.08008012**

| Date | Fitted Value | Residual | Squared Residual |
|---|---:|---:|---:|
| 2023-01-03 | −0.20220338 | 1.03926903 | 1.08008012 |
| 2023-01-04 | 0.70901485 | 0.23217574 | 0.05390558 |
| 2023-01-05 | 0.14114906 | −1.38629525 | 1.92181451 |
| 2023-01-06 | 1.07673724 | 0.79401244 | 0.63045576 |
| 2023-01-09 | 0.90367373 | −0.67916197 | 0.46126099 |

### 7.2 Model B — GLD on SPY

For the first historical observation:

**Fitted value**

Ŷ₁ = α̂ + β̂X₁

Ŷ₁ ≈ 0.30361579 + (0.76773054 × (−0.4209758377))

**Ŷ₁ ≈ −0.01958021**

**Residual**

e₁ = Y₁ − Ŷ₁

e₁ ≈ 0.83706565 − (−0.01958021)

**e₁ ≈ 0.85664587**

**Squared residual**

e₁² ≈ (0.85664587)²

**e₁² ≈ 0.73384214**

| Date | Fitted Value | Residual | Squared Residual |
|---|---:|---:|---:|
| 2023-01-03 | −0.01958021 | 0.85664587 | 0.73384214 |
| 2023-01-04 | 0.89631391 | 0.04487668 | 0.00201392 |
| 2023-01-05 | −0.57263565 | −0.67251054 | 0.45227042 |
| 2023-01-06 | 2.06419235 | −0.19344267 | 0.03742007 |
| 2023-01-09 | 0.26008110 | −0.03556934 | 0.00126518 |

Fitted values and residuals are expressed in percentage-point units. Squared residuals are expressed in squared percentage-point units.

## 8. Decomposition of Return Variation

### 8.1 Sum of Squared Errors (SSE)

SSE measures the observed variation not captured by the fitted regression model.

**SSE = ∑ᵢ₌₁ⁿ (Yᵢ − Ŷᵢ)²**

Equivalently:

**SSE = ∑ᵢ₌₁ⁿ eᵢ²**

### 8.2 Total Sum of Squares (SST)

SST measures observed variation around the sample mean of the dependent variable.

**SST = ∑ᵢ₌₁ⁿ (Yᵢ − Ȳ)²**

Recall the sample variance formula:

s² = [∑ᵢ₌₁ⁿ (Yᵢ − Ȳ)²] ÷ (n − 1)

Therefore:

**SST = (n − 1) × s²**

### 8.3 Regression Sum of Squares (SSR)

SSR measures the observed variation captured by the fitted regression model.

**SSR = ∑ᵢ₌₁ⁿ (Ŷᵢ − Ȳ)²**

For OLS regression with an intercept:

**SST = SSR + SSE**

Therefore:

**SSR = SST − SSE**

### 8.4 Coefficient of Determination (R²)

R² measures the proportion of observed variation explained by the fitted regression model.

**R² = SSR ÷ SST**

Alternatively:

**R² = 1 − (SSE ÷ SST)**

For simple OLS regression with an intercept:

**R² = rₓᵧ²**

Where rₓᵧ is the sample correlation between the explanatory and dependent variables.

## 9. Model A — Explanatory Power

### 9.1 Sum of Squared Errors

SSE = ∑ᵢ₌₁⁵ eᵢ²

SSE ≈ 1.08008012 + 0.05390558 + 1.92181451 + 0.63045576 + 0.46126099

**SSE ≈ 4.14751696**

### 9.2 Total Sum of Squares

SST = (n − 1) × s²

SST ≈ (5 − 1) × 1.32633756

**SST ≈ 5.30535023**

### 9.3 Regression Sum of Squares

SSR = SST − SSE

SSR ≈ 5.30535023 − 4.14751696

**SSR ≈ 1.15783327**

### 9.4 Coefficient of Determination

R² = 1 − (SSE ÷ SST)

R² ≈ 1 − (4.14751696 ÷ 5.30535023)

**R² ≈ 0.21823880**

### 9.5 Squared Correlation Verification

R² = rₓᵧ²

R² ≈ (0.46716036)²

**R² ≈ 0.21823880**

### 9.6 Explained and Unexplained Variation

Explained variation = R² × 100%

Explained variation ≈ 0.21823880 × 100%

**Explained variation ≈ 21.8239%**

Unexplained variation = (1 − R²) × 100%

Unexplained variation ≈ (1 − 0.21823880) × 100%

**Unexplained variation ≈ 78.1761%**

Approximately 21.82% of observed GLD return variation around the sample mean is explained by the fitted linear relationship with FXE.

## 10. Model B — Explanatory Power

### 10.1 Sum of Squared Errors

SSE = ∑ᵢ₌₁⁵ eᵢ²

SSE ≈ 0.73384214 + 0.00201392 + 0.45227042 + 0.03742007 + 0.00126518

**SSE ≈ 1.22681172**

### 10.2 Total Sum of Squares

Both models use the same dependent variable and historical observations.

SST = (n − 1) × s²

SST ≈ (5 − 1) × 1.32633756

**SST ≈ 5.30535023**

### 10.3 Regression Sum of Squares

SSR = SST − SSE

SSR ≈ 5.30535023 − 1.22681172

**SSR ≈ 4.07853850**

### 10.4 Coefficient of Determination

R² = 1 − (SSE ÷ SST)

R² ≈ 1 − (1.22681172 ÷ 5.30535023)

**R² ≈ 0.76875952**

### 10.5 Squared Correlation Verification

R² = rₓᵧ²

R² ≈ (0.87678933)²

**R² ≈ 0.76875953**

The negligible difference between the two displayed R² values results from rounding the correlation coefficient.

### 10.6 Explained and Unexplained Variation

Explained variation = R² × 100%

Explained variation ≈ 0.76875952 × 100%

**Explained variation ≈ 76.8760%**

Unexplained variation = (1 − R²) × 100%

Unexplained variation ≈ (1 − 0.76875952) × 100%

**Unexplained variation ≈ 23.1240%**

Approximately 76.88% of observed GLD return variation around the sample mean is explained by the fitted linear relationship with SPY.

## 11. Comparative Results

| Measure | GLD on FXE | GLD on SPY |
|---|---:|---:|
| Observations (n) | 5 | 5 |
| Intercept (α̂) | 0.49549315 | 0.30361579 |
| Slope (β̂) | 0.49511310 | 0.76773054 |
| Sum of residuals (∑ eᵢ) | 0.00000000 | 0.00000000 |
| SSE | 4.14751696 | 1.22681172 |
| SST | 5.30535023 | 5.30535023 |
| SSR | 1.15783327 | 4.07853850 |
| R² | 0.21823880 | 0.76875952 |
| Explained variation | 21.8239% | 76.8760% |
| Unexplained variation | 78.1761% | 23.1240% |

Difference in explanatory power:

ΔR² = R²(SPY) − R²(FXE)

ΔR² ≈ 0.76875952 − 0.21823880

**ΔR² ≈ 0.55052072**

Difference in percentage-point terms:

0.55052072 × 100 ≈ 55.0521

The SPY model explains approximately 55.05 percentage points more observed GLD return variation than the FXE model within this sample.

Calculations use unrounded intermediate values. Small discrepancies between displayed quantities arise from rounding.

## 12. Numerical Reconciliation

### 12.1 Zero-Sum Residual Property

For OLS regression with an intercept, the first-order condition is:

∂SSE ÷ ∂α = −2∑ᵢ₌₁ⁿ (Yᵢ − α − βXᵢ)

At the OLS solution:

∂SSE ÷ ∂α = 0

Therefore:

**∑ᵢ₌₁ⁿ eᵢ = 0**

Both models satisfy this property within numerical rounding tolerance.

A zero sum of residuals does not indicate perfect model accuracy. Positive and negative residuals offset one another despite the presence of non-zero squared errors.

### 12.2 Variation Decomposition

The following relationship must hold:

SST = SSR + SSE

**Model A**

1.15783327 + 4.14751696 ≈ 5.30535023

**Model B**

4.07853850 + 1.22681172 ≈ 5.30535023

Both models satisfy the variation decomposition identity within numerical rounding tolerance.

### 12.3 Additional Mathematical Properties

Both fitted models satisfy the following properties within numerical rounding tolerance:

- SSE ≥ 0
- SSR ≥ 0
- 0 ≤ R² ≤ 1
- R² = rₓᵧ²
- α̂ + β̂X̄ = Ȳ
- ∑ᵢ₌₁ⁿ eᵢ = 0
- ∑ᵢ₌₁ⁿ Xᵢeᵢ = 0

## 13. Financial Interpretation

The positive estimated slopes indicate positive linear return associations within the observed period.

The stronger in-sample explanatory power of SPY indicates that equity returns describe a greater proportion of observed GLD return variation than FXE returns during this particular sample.

Unexplained variation may reflect omitted economic variables, random variation or model misspecification.

Potential omitted variables include real interest rates, inflation expectations, currency movements and geopolitical developments.

The regressions do not identify the individual contributions of these factors.

The positive relationship between GLD and SPY does not establish causation or eliminate the possibility of portfolio diversification.

Actual diversification benefits depend on portfolio weights, individual asset volatilities and covariance relationships.

Furthermore, the residual variation is uncorrelated with the explanatory variable within the estimation sample, but this does not establish statistical independence.

Neither regression establishes forward-looking predictive ability because both use contemporaneous asset returns.

## 14. Limitations

The sample contains only five daily observations.

Since each regression estimates an intercept and a slope, the residual degrees of freedom are:

df = n − 2

df = 5 − 2

**df = 3**

Additional limitations include:

- Statistical association does not establish causation.
- In-sample explanatory power does not establish forecasting ability.
- Estimated relationships may change across economic regimes.
- Uncorrelated residuals do not establish statistical independence.
- Both regressions omit potentially relevant macroeconomic variables.
- The small sample limits the reliability of statistical inference.
- Neither model alone provides sufficient evidence for a capital allocation recommendation.

## 15. Conclusion

The analysis demonstrates OLS coefficient estimation, conditional return estimation, residual analysis and decomposition of observed return variation.

Within the five-day sample:

**R²(SPY) > R²(FXE)**

SPY therefore exhibits substantially greater in-sample explanatory power for GLD returns than FXE.

The findings remain preliminary. Statistical inference and full-sample historical regression analysis are required before incorporating these relationships into the broader MACROCAP investment research process.
