# Financial Econometrics and Historical Return Sensitivity

## 1. Research Objective

This phase investigates historical return relationships among the securities considered within MACROCAP's discretionary macro portfolio.

The objective is to evaluate whether historical asset sensitivities provide useful supplementary information for portfolio allocation, risk management and investment research.

The analysis addresses five questions:

1. What historical linear relationships exist between selected securities?
2. Are the estimated relationships statistically significant?
3. Are the statistical conclusions sensitive to alternative standard error estimators?
4. How consistent are the estimated relationships across calendar years?
5. What are the financial implications for alternative portfolio allocations?

Regression analysis supplements the preceding capital capacity, liquidity and portfolio risk assessments. It does not independently determine investment decisions.

## 2. Historical Data

The analysis uses daily returns derived from adjusted closing prices obtained from Yahoo Finance.

| Parameter | Specification |
|---|---|
| Securities | FXE, GLD, SPY and USO |
| First return observation | January 3, 2023 |
| Final return observation | December 31, 2025 |
| Aligned observations | 752 |
| Missing return observations | 0 |
| Return frequency | Daily |
| Regression return units | Percentage points |

Daily simple returns are calculated as:

**rₜ = [(Pₜ ÷ Pₜ₋₁) − 1] × 100**

The historical dataset is chronologically ordered and contains aligned observations across all four securities.

Annual observation counts are:

| Year | Observations |
|---|---:|
| 2023 | 250 |
| 2024 | 252 |
| 2025 | 250 |
| Total | 752 |

## 3. Econometric Methodology

### 3.1 Simple Linear Regression

The statistical relationship between two asset returns is represented as:

**Yᵢ = α + βXᵢ + εᵢ**

Where:

- Yᵢ = dependent-variable return.
- Xᵢ = explanatory-variable return.
- α = population intercept.
- β = population slope.
- εᵢ = unobserved regression error.

The fitted regression equation is:

**Ŷᵢ = α̂ + β̂Xᵢ**

The estimated slope is:

**β̂ = Cov(X,Y) ÷ Var(X)**

The estimated intercept is:

**α̂ = Ȳ − β̂X̄**

### 3.2 Residuals and Explanatory Power

Estimated residuals are calculated as:

**eᵢ = Yᵢ − Ŷᵢ**

The sum of squared errors is:

**SSE = ∑ᵢ₌₁ⁿ eᵢ²**

The total sum of squares is:

**SST = ∑ᵢ₌₁ⁿ (Yᵢ − Ȳ)²**

The coefficient of determination is:

**R² = 1 − (SSE ÷ SST)**

R² measures the proportion of observed dependent-variable variation explained by the fitted regression.

It does not establish causality or investment forecasting ability.

### 3.3 Statistical Inference

The primary slope hypothesis is:

**H₀: β = 0**

**H₁: β ≠ 0**

The individual significance level is 5%.

The classical t-statistic is:

**t = β̂ ÷ SE(β̂)**

The classical confidence interval is:

**CI = β̂ ± t-critical × SE(β̂)**

The models are exploratory. The individual hypothesis tests do not control the combined error rate across all tested relationships.

## 4. Preliminary Manual Regression Analysis

The first five historical return observations were used to demonstrate manual OLS estimation, residual calculations and statistical inference.

| Measure | GLD on FXE | GLD on SPY |
|---|---:|---:|
| Observations | 5 | 5 |
| Intercept | 0.495493 | 0.303616 |
| Slope | 0.495113 | 0.767731 |
| R² | 0.218239 | 0.768760 |
| SSE | 4.147517 | 1.226812 |
| Slope standard error | 0.541022 | 0.243100 |
| Classical slope p-value | 0.427598 | 0.050946 |

Neither estimated slope is statistically significant at the 5% level.

The manually calculated regression coefficients and statistical quantities were reconciled with R.

The five-day sample is educational and is not treated as sufficient evidence for portfolio decisions.

Detailed mathematical workings are provided in Exercises 10 and 11.

## 5. Full Historical Regression Models

Four contemporaneous simple linear regression models were estimated using all 752 observations.

| Model | Dependent Variable | Explanatory Variable |
|---|---|---|
| A | GLD | FXE |
| B | GLD | SPY |
| C | USO | SPY |
| D | SPY | FXE |

### 5.1 Estimated Coefficients

| Model | Intercept | Slope | R² |
|---|---:|---:|---:|
| GLD on FXE | 0.100335 | 0.905478 | 0.162451 |
| GLD on SPY | 0.110746 | 0.085721 | 0.006490 |
| USO on SPY | −0.016254 | 0.367005 | 0.036160 |
| SPY on FXE | 0.084032 | 0.142222 | 0.004538 |

The estimated GLD-on-FXE relationship exhibits the greatest explanatory power among the four models.

However, even this model explains only approximately 16.25% of observed GLD return variation.

The results indicate that additional economic and security-specific variables are relevant to understanding asset performance.

### 5.2 Classical Statistical Inference

| Model | Slope SE | t-statistic | p-value | Significant at 5% |
|---|---:|---:|---:|---|
| GLD on FXE | 0.075074 | 12.061 | Below 2 × 10⁻¹⁶ | Yes |
| GLD on SPY | 0.038728 | 2.213 | 0.027168 | Yes |
| USO on SPY | 0.069187 | 5.305 | 1.49 × 10⁻⁷ | Yes |
| SPY on FXE | 0.076919 | 1.849 | 0.064853 | No |

### 5.3 Classical 95% Slope Confidence Intervals

| Model | Lower Boundary | Upper Boundary |
|---|---:|---:|
| GLD on FXE | 0.7581 | 1.0529 |
| GLD on SPY | 0.0097 | 0.1617 |
| USO on SPY | 0.2312 | 0.5028 |
| SPY on FXE | −0.0088 | 0.2932 |

Three estimated slopes are statistically significant under classical OLS inference.

These findings require further evaluation because conventional standard errors may be inappropriate for financial return data.

## 6. Short-Sample and Full-Sample Comparison

| Measure | Five-Day Sample | Full Sample |
|---|---:|---:|
| GLD-on-FXE slope | 0.4951 | 0.9055 |
| GLD-on-FXE R² | 21.82% | 16.25% |
| GLD-on-SPY slope | 0.7677 | 0.0857 |
| GLD-on-SPY R² | 76.88% | 0.65% |

The estimated GLD-on-SPY slope decreases by approximately 88.83% when comparing the five-day sample with the full historical sample.

The five-day results suggest considerably stronger equity-related gold sensitivity than the full-sample results.

This comparison illustrates the risks of extrapolating financial relationships from short historical periods.

It also demonstrates that statistical significance, explanatory power and economic significance are distinct concepts.

## 7. Regression Diagnostics

The following diagnostic procedures were applied:

- Breusch–Pagan test.
- Ljung–Box test on residuals.
- Ljung–Box test on squared residuals.
- Shapiro–Wilk normality test.
- Visual residual diagnostics for GLD on SPY.
- Cook's distance for influential observations.

The Ljung–Box tests use ten trading-day lags.

### 7.1 Diagnostic Results

| Model | Breusch–Pagan p | Residual Ljung–Box p | Squared Residual Ljung–Box p | Shapiro–Wilk p |
|---|---:|---:|---:|---:|
| GLD on FXE | 0.136083 | 0.676713 | 6.16 × 10⁻¹⁰ | 9.49 × 10⁻¹³ |
| GLD on SPY | 0.723643 | 0.662234 | 8.88 × 10⁻¹⁶ | 6.37 × 10⁻¹¹ |
| USO on SPY | 0.150912 | 0.062119 | 2.42 × 10⁻⁸ | 0.001778 |
| SPY on FXE | 0.332046 | 0.055750 | Approximately 0 | 1.97 × 10⁻²⁴ |

### 7.2 Diagnostic Interpretation

At the individual 5% significance level:

- The Breusch–Pagan tests fail to reject constant variance against their specified alternatives.
- The residual Ljung–Box tests fail to reject the absence of autocorrelation through lag ten.
- All four squared-residual tests reject the absence of squared-residual autocorrelation.
- All four normality tests reject their normality null hypotheses.

The significant squared-residual dependence is consistent with volatility clustering.

The Breusch–Pagan results do not establish that conditional variance remains constant over time.

Visual examination of the GLD-on-SPY regression also indicates departures from normality and potentially influential extreme observations.

The diagnostic plots were examined interactively in R. The numerical diagnostic results are reproduced by the historical regression script.

## 8. Newey–West Robust Inference

Heteroskedasticity and autocorrelation consistent standard errors were calculated using the Newey–West estimator.

The specification uses:

- Five trading-day lags.
- No prewhitening.
- Finite-sample adjustment.
- Asymptotic normal coefficient inference.

The five-lag specification represents an illustrative trading-week horizon rather than an optimised lag selection.

The estimated OLS coefficients remain unchanged.

### 8.1 Robust Statistical Results

| Model | Slope | Robust SE | Robust p-value | Significant at 5% |
|---|---:|---:|---:|---|
| GLD on FXE | 0.905478 | 0.094439 | Below 2.2 × 10⁻¹⁶ | Yes |
| GLD on SPY | 0.085721 | 0.065314 | 0.189370 | No |
| USO on SPY | 0.367005 | 0.127339 | 0.003950 | Yes |
| SPY on FXE | 0.142222 | 0.131354 | 0.278920 | No |

### 8.2 Robust Confidence Intervals

The approximate asymptotic normal confidence interval is:

**CI = β̂ ± 1.96 × SE(β̂)**

| Model | Robust 95% Slope CI |
|---|---|
| GLD on FXE | [0.7204, 1.0906] |
| GLD on SPY | [−0.0423, 0.2137] |
| USO on SPY | [0.1174, 0.6166] |
| SPY on FXE | [−0.1152, 0.3997] |

### 8.3 Comparison with Classical Inference

The GLD-on-SPY coefficient loses statistical significance after applying robust standard errors.

Its p-value increases from approximately 0.02717 to 0.18937.

The GLD-on-FXE and USO-on-SPY relationships remain statistically significant under the specified robust inference methodology.

This demonstrates the importance of assessing the suitability of classical standard errors before drawing financial conclusions.

Robust inference does not resolve omitted-variable bias, model misspecification or structural instability.

## 9. Influential Observation Sensitivity

Cook's distance identifies observation 569 as the most influential observation in the GLD-on-SPY model.

| Parameter | Result |
|---|---|
| Trading date | April 9, 2025 |
| Observation number | 569 |
| Cook's distance | 0.7515968 |
| FXE return | −0.148321% |
| GLD return | 3.699125% |
| SPY return | 10.501950% |
| USO return | 6.694035% |

A supplementary regression was estimated after excluding this single observation.

| Measure | Original Model | Sensitivity Model |
|---|---:|---:|
| Observations | 752 | 751 |
| Estimated slope | 0.085721 | Approximately 0.038442 |

The percentage reduction is calculated as:

**Reduction = [1 − (β̂ reduced ÷ β̂ original)] × 100%**

**Reduction ≈ 55.15469%**

The substantial change demonstrates that the estimated GLD-on-SPY relationship is sensitive to individual extreme observations.

The observation is retained in the primary historical dataset because no data error has been established.

Its exclusion is performed solely as a sensitivity analysis.

## 10. Annual Relationship Stability

The four regression models were estimated separately for 2023, 2024 and 2025 using the same Newey–West specification.

### 10.1 Annual Slope Estimates

| Model | 2023 | 2024 | 2025 |
|---|---:|---:|---:|
| GLD on FXE | 0.802304 | 0.907869 | 0.994469 |
| GLD on SPY | 0.001715 | 0.317605 | 0.027623 |
| USO on SPY | 0.399827 | 0.082559 | 0.471246 |
| SPY on FXE | 0.526176 | 0.352361 | −0.328292 |

### 10.2 Annual R² Values

| Model | 2023 | 2024 | 2025 |
|---|---:|---:|---:|
| GLD on FXE | 0.213160 | 0.128694 | 0.159959 |
| GLD on SPY | 0.000003 | 0.070696 | 0.000735 |
| USO on SPY | 0.027986 | 0.001500 | 0.089371 |
| SPY on FXE | 0.096182 | 0.027661 | 0.018096 |

### 10.3 Annual Robust p-values

| Model | 2023 | 2024 | 2025 |
|---|---:|---:|---:|
| GLD on FXE | 1.16 × 10⁻¹³ | 3.85 × 10⁻⁵ | 6.09 × 10⁻⁹ |
| GLD on SPY | 0.985914 | 0.000125 | 0.822937 |
| USO on SPY | 0.006651 | 0.611511 | 0.008915 |
| SPY on FXE | 2.10 × 10⁻⁸ | 0.129080 | 0.138471 |

### 10.4 Financial Interpretation

GLD on FXE:

The estimated slope remains positive and statistically significant in all three years. This is the most consistent relationship among the four models examined.

GLD on SPY:

The estimated slope is substantially higher in 2024 than in 2023 or 2025. Statistical significance is observed only in 2024.

USO on SPY:

The estimated slope remains positive but varies considerably in magnitude. Statistical significance is observed in 2023 and 2025.

SPY on FXE:

The estimated slope changes from positive in 2023 and 2024 to negative in 2025. The negative 2025 estimate is not statistically significant.

These comparisons suggest that historical sensitivities should not automatically be assumed constant.

Calendar-year comparisons are exploratory and do not constitute formal structural-break tests.

## 11. Regression-Based Portfolio Sensitivity

The estimated GLD-on-SPY and USO-on-SPY slopes are applied to three candidate portfolios.

The hypothetical scenario assumes a change in SPY returns from 0% to −2%.

### 11.1 Incremental Return Impact

**Δr̂ = β̂ × ΔX**

### 11.2 Incremental Dollar Impact

**ΔP̂ = V × (Δr̂ ÷ 100)**

The intercept cancels when calculating incremental fitted changes relative to the zero-SPY-return reference.

### 11.3 Comparative Results

| Measure | Baseline | Allocation 1 | Allocation 2 |
|---|---:|---:|---:|
| GLD impact | −$25,716.30 | −$25,716.30 | −$25,716.30 |
| SPY impact | −$210,000.00 | −$240,000.00 | −$240,000.00 |
| USO impact | −$51,380.70 | −$51,380.70 | −$58,720.80 |
| Combined partial impact | −$287,097.00 | −$317,097.00 | −$324,437.10 |
| Partial NAV impact | −0.4785% | −0.5285% | −0.5407% |
| Historical annualised volatility | 7.6187% | 7.8816% | 8.1130% |

The baseline portfolio exhibits the smallest estimated loss under the specified partial equity sensitivity scenario.

Allocation 2 experiences an additional estimated loss of $7,340.10 relative to Allocation 1 because it holds an additional $1 million of USO.

However, Allocation 2 also holds $1 million less FXE. The consequences of this substitution cannot be fully evaluated using a scenario that excludes FXE.

Detailed mathematical workings are provided in Exercise 12.

## 12. Portfolio Management Implications

### 12.1 Currency-Related Exposure

The positive GLD-on-FXE relationship warrants further investigation of potentially overlapping currency-related exposures.

FXE specifically represents euro exposure relative to the US dollar. It is not a comprehensive broad-dollar factor.

### 12.2 Gold Diversification

The relatively weak full-sample GLD-on-SPY relationship supports further investigation of gold's potential diversification benefits.

However, statistical insignificance does not establish zero sensitivity or guaranteed protection during equity market declines.

### 12.3 Equity and Oil Exposure

The positive USO-on-SPY relationship may reflect common exposure to economic growth expectations.

Investment research should also investigate oil supply, inventories, demand, geopolitical developments and futures-market structure.

### 12.4 Allocation Selection

Lower estimated partial equity sensitivity does not independently establish superior investment performance.

The preferred allocation must incorporate:

- Capital deployment feasibility.
- Liquidity constraints.
- Portfolio volatility.
- Stress scenario resilience.
- Investment mandate compliance.
- Macroeconomic outlook.
- Security-specific investment theses.
- Expected risk-adjusted performance.

## 13. Limitations

The econometric analysis has several limitations:

- The historical sample covers only three calendar years.
- The models use contemporaneous returns and do not establish predictive ability.
- Simple linear regressions omit potentially important explanatory variables.
- Estimated relationships may vary across market regimes.
- Regression coefficients do not establish causal relationships.
- The Newey–West results depend on the selected covariance estimation specification.
- Annual comparisons are not formal structural-break tests.
- Individual significance tests are not adjusted for multiple comparisons.
- Coefficient confidence intervals are not future return prediction intervals.
- The partial portfolio sensitivity scenario excludes FXE and independent macroeconomic shocks.
- The analysis does not incorporate transaction costs or market impact.
- Historical relationships do not guarantee future investment outcomes.

## 14. Reproducibility

The regression calculations and numerical diagnostic procedures are implemented in R using standard statistical functions.

Supporting files:

| File | Purpose |
|---|---|
| r/historical_regression.R | Historical regression analysis |
| financial_analysis/phase_05_r_output.txt | Reproducible numerical results |
| mathematical_appendix/exercise_10.md | Manual OLS and residual calculations |
| mathematical_appendix/exercise_11.md | Statistical inference and confidence intervals |
| mathematical_appendix/exercise_12.md | Regression-based portfolio sensitivity |

The implementation uses the lmtest and sandwich packages for diagnostic testing and robust coefficient inference.

Historical return observations are required to reproduce the analysis.

## 15. Conclusion

The econometric analysis identifies meaningful differences in the strength, uncertainty and historical consistency of selected asset return relationships.

GLD on FXE exhibits the strongest and most consistent estimated relationship among the four models.

USO on SPY retains statistically significant positive sensitivity under robust full-sample inference, although annual estimates vary.

GLD on SPY demonstrates sensitivity to robust standard error estimation and influential observations.

These findings provide supplementary evidence for portfolio risk assessment and security-specific investment research.

They do not independently establish a preferred portfolio allocation.

The next phase investigates the underlying economic drivers and investment characteristics of the four securities before integrating the quantitative findings into a portfolio manager recommendation.
