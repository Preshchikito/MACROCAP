
# 1. Load packages and historical data

library(lmtest)
library(sandwich)

historical <- read.csv("data/historical/daily_returns.csv")

assets <- c("FXE", "GLD", "SPY", "USO")
dates <- as.Date(historical$Date)

full_returns <- historical[, assets] * 100

stopifnot(
    nrow(full_returns) == 752,
    !anyNA(full_returns),
    all(is.finite(as.matrix(full_returns))),
    length(dates) == 752,
    !anyNA(dates),
    all(diff(dates) > 0)
)

cat("\nHISTORICAL DATA\n")
print(dim(full_returns))
print(range(dates))


# 2. Five-day manual regression reconciliation

sample_returns <- full_returns[1:5, ]

sample_a <- lm(GLD ~ FXE, data = sample_returns)
sample_b <- lm(GLD ~ SPY, data = sample_returns)

cat("\nFIVE-DAY REGRESSIONS\n")

print(summary(sample_a))
print(summary(sample_b))

# Confidence intervals

print(confint(sample_a, level = 0.90))
print(confint(sample_a, level = 0.95))
print(confint(sample_a, level = 0.99))

print(confint(sample_b, level = 0.90))
print(confint(sample_b, level = 0.95))
print(confint(sample_b, level = 0.99))

# Residual sums and squared errors

print(sum(residuals(sample_a)))
print(sum(residuals(sample_b)))

print(sum(residuals(sample_a)^2))
print(sum(residuals(sample_b)^2))

# Reconcile R-squared with squared correlation

print(cor(sample_returns$GLD, sample_returns$FXE)^2)
print(cor(sample_returns$GLD, sample_returns$SPY)^2)

stopifnot(
    abs(coef(sample_a)[2] - 0.49511310) < 1e-6,
    abs(coef(sample_b)[2] - 0.76773054) < 1e-6
)

cat("\nManual slope reconciliation: PASSED\n")


# 3. Full historical regression models

model_a <- lm(GLD ~ FXE, data = full_returns)
model_b <- lm(GLD ~ SPY, data = full_returns)
model_c <- lm(USO ~ SPY, data = full_returns)
model_d <- lm(SPY ~ FXE, data = full_returns)

cat("\nFULL HISTORICAL REGRESSIONS\n")

print(summary(model_a))
print(summary(model_b))
print(summary(model_c))
print(summary(model_d))

# Classical confidence intervals

print(confint(model_a))
print(confint(model_b))
print(confint(model_c))
print(confint(model_d))


# 4. Regression diagnostics

# This function applies the same diagnostic
# tests to any supplied regression model.

diagnostics <- function(model) {

    e <- residuals(model)

    cat("Breusch-Pagan p-value:",
        bptest(model)$p.value, "\n")

    cat("Residual Ljung-Box p-value:",
        Box.test(e, lag = 10,
                 type = "Ljung-Box")$p.value, "\n")

    cat("Squared residual Ljung-Box p-value:",
        Box.test(e^2, lag = 10,
                 type = "Ljung-Box")$p.value, "\n")

    cat("Shapiro-Wilk p-value:",
        shapiro.test(e)$p.value, "\n")
}

cat("\nDIAGNOSTICS: GLD ON FXE\n")
diagnostics(model_a)

cat("\nDIAGNOSTICS: GLD ON SPY\n")
diagnostics(model_b)

cat("\nDIAGNOSTICS: USO ON SPY\n")
diagnostics(model_c)

cat("\nDIAGNOSTICS: SPY ON FXE\n")
diagnostics(model_d)


# 5. Newey-West robust inference

# This function calculates and reports
# robust regression inference.

robust_results <- function(model) {

    result <- coeftest(
        model,
        vcov. = NeweyWest(
            model,
            lag = 5,
            prewhite = FALSE,
            adjust = TRUE
        ),
        df = Inf
    )

    print(result)

    slope <- result[2, 1]
    standard_error <- result[2, 2]

    margin <- qnorm(0.975) * standard_error

    cat("Slope:", slope, "\n")

    cat("R-squared:",
        summary(model)$r.squared, "\n")

    cat("Robust slope SE:",
        standard_error, "\n")

    cat("Robust p-value:",
        result[2, 4], "\n")

    cat("Robust 95% slope CI:",
        slope - margin,
        slope + margin, "\n")
}

cat("\nROBUST INFERENCE: GLD ON FXE\n")
robust_results(model_a)

cat("\nROBUST INFERENCE: GLD ON SPY\n")
robust_results(model_b)

cat("\nROBUST INFERENCE: USO ON SPY\n")
robust_results(model_c)

cat("\nROBUST INFERENCE: SPY ON FXE\n")
robust_results(model_d)


# 6. Influential observation analysis

cat("\nINFLUENTIAL OBSERVATION ANALYSIS\n")

cook_values <- cooks.distance(model_b)

i <- which.max(cook_values)

cat("Observation:", i, "\n")
cat("Date:", as.character(dates[i]), "\n")
cat("Cook's distance:", cook_values[i], "\n")

print(full_returns[i, ])

sensitivity_model <- lm(
    GLD ~ SPY,
    data = full_returns[-i, ]
)

original_slope <- coef(model_b)[2]
reduced_slope <- coef(sensitivity_model)[2]

cat("Original slope:", original_slope, "\n")
cat("Reduced-sample slope:", reduced_slope, "\n")

cat("Reduced-sample observations:",
    nobs(sensitivity_model), "\n")

cat("Reduced-sample R-squared:",
    summary(sensitivity_model)$r.squared, "\n")

cat("Percentage reduction in slope:",
    100 * (1 - reduced_slope / original_slope), "\n")


# 7. Separate historical returns by year

years <- format(dates, "%Y")

returns_2023 <- full_returns[years == "2023", ]
returns_2024 <- full_returns[years == "2024", ]
returns_2025 <- full_returns[years == "2025", ]

cat("\nANNUAL OBSERVATION COUNTS\n")

print(table(years))

stopifnot(
    nrow(returns_2023) == 250,
    nrow(returns_2024) == 252,
    nrow(returns_2025) == 250
)


# 8. Annual regressions: 2023

cat("\n2023: GLD ON FXE\n")
robust_results(lm(GLD ~ FXE, data = returns_2023))

cat("\n2023: GLD ON SPY\n")
robust_results(lm(GLD ~ SPY, data = returns_2023))

cat("\n2023: USO ON SPY\n")
robust_results(lm(USO ~ SPY, data = returns_2023))

cat("\n2023: SPY ON FXE\n")
robust_results(lm(SPY ~ FXE, data = returns_2023))


# 9. Annual regressions: 2024

cat("\n2024: GLD ON FXE\n")
robust_results(lm(GLD ~ FXE, data = returns_2024))

cat("\n2024: GLD ON SPY\n")
robust_results(lm(GLD ~ SPY, data = returns_2024))

cat("\n2024: USO ON SPY\n")
robust_results(lm(USO ~ SPY, data = returns_2024))

cat("\n2024: SPY ON FXE\n")
robust_results(lm(SPY ~ FXE, data = returns_2024))


# 10. Annual regressions: 2025

cat("\n2025: GLD ON FXE\n")
robust_results(lm(GLD ~ FXE, data = returns_2025))

cat("\n2025: GLD ON SPY\n")
robust_results(lm(GLD ~ SPY, data = returns_2025))

cat("\n2025: USO ON SPY\n")
robust_results(lm(USO ~ SPY, data = returns_2025))

cat("\n2025: SPY ON FXE\n")
robust_results(lm(SPY ~ FXE, data = returns_2025))


# 11. Essential numerical reconciliation

stopifnot(
    abs(coef(model_a)[2] - 0.90547824) < 1e-6,
    abs(coef(model_b)[2] - 0.08572094) < 1e-6,
    abs(coef(model_c)[2] - 0.36700523) < 1e-6,
    abs(coef(model_d)[2] - 0.14222214) < 1e-6,
    nobs(sensitivity_model) == 751,
    nrow(full_returns) == 752
)

cat("\nESSENTIAL REGRESSION CHECKS PASSED\n")
