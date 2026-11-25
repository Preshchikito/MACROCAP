# 1. Load historical daily returns

historical <- read.csv("data/historical/daily_returns.csv")

assets <- c("FXE", "GLD", "SPY", "USO")

returns <- as.matrix(historical[, assets])

stopifnot(
    nrow(returns) == 752,
    !anyNA(returns),
    all(is.finite(returns))
)

# 2. Individual security statistics

mean_returns <- colMeans(returns)
variances <- apply(returns, 2, var)
daily_volatility <- apply(returns, 2, sd)

annual_volatility <- daily_volatility * sqrt(252)

security_statistics <- data.frame(
    Mean_daily_pct = mean_returns * 100,
    Daily_variance_decimal = variances,
    Daily_volatility_pct = daily_volatility * 100,
    Annual_volatility_pct = annual_volatility * 100
)

cat("\nHISTORICAL SECURITY STATISTICS\n")
print(security_statistics, digits = 8)

# 3. Covariance and correlation matrices

covariance_matrix <- cov(returns)
correlation_matrix <- cor(returns)

cat("\nDAILY COVARIANCE MATRIX (DECIMAL UNITS)\n")
print(covariance_matrix, digits = 8)

cat("\nCORRELATION MATRIX\n")
print(round(correlation_matrix, 4))

# 4. Portfolio holdings (USD millions)

holdings <- rbind(
    Baseline = c(19, 15, 10.5, 7),
    Allocation_1 = c(20, 15, 12, 7),
    Allocation_2 = c(19, 15, 12, 8),
    Allocation_3 = c(20, 14, 12, 8),
    Minimum_deployment = c(19, 15, 10.5, 6.5)
)

colnames(holdings) <- assets

nav <- 60
risk_limit <- 10

# 5. Evaluate portfolio risk

for (name in rownames(holdings)) {

    weights <- holdings[name, ] / nav

    cash_weight <- 1 - sum(weights)

    deployment <- sum(holdings[name, ]) - 36

    # Matrix-based portfolio variance
    portfolio_variance <- drop(
        t(weights) %*% covariance_matrix %*% weights
    )

    daily_risk <- sqrt(portfolio_variance)

    annual_risk <- daily_risk * sqrt(252) * 100

    # Independent verification using portfolio returns
    portfolio_returns <- drop(returns %*% weights)

    direct_variance <- var(portfolio_returns)

    stopifnot(
        isTRUE(all.equal(
            portfolio_variance,
            direct_variance
        ))
    )

    # Calculate five-day sample for manual verification
    sample_covariance <- cov(returns[1:5, ])

    sample_variance <- drop(
        t(weights) %*% sample_covariance %*% weights
    )

    sample_volatility <- sqrt(sample_variance) * 100

    # Risk mandate compliance
    headroom <- risk_limit - annual_risk

    status <- ifelse(
        headroom >= 0,
        "COMPLIANT",
        "NON-COMPLIANT"
    )

    # Display portfolio results
    cat("\n", name, "\n", sep = "")
    cat("Deployment:", deployment, "million USD\n")
    cat("Cash weight:", round(cash_weight * 100, 4), "%\n")
    cat("Five-day volatility:", round(sample_volatility, 4), "%\n")
    cat("Full-sample daily volatility:", round(daily_risk * 100, 4), "%\n")
    cat("Annualised volatility:", round(annual_risk, 4), "%\n")
    cat("Volatility headroom:", round(headroom, 4), "pp\n")
    cat("Volatility mandate:", status, "\n")
    cat("Matrix variance verification: PASSED\n")
}
