# Load historical daily returns

historical <- read.csv("data/historical/daily_returns.csv")

assets <- c("FXE", "GLD", "SPY", "USO")

returns <- as.matrix(historical[, assets])

# Portfolio holdings in USD millions

holdings <- rbind(
    Baseline = c(19, 15, 10.5, 7),
    Allocation_1 = c(20, 15, 12, 7)
)

colnames(holdings) <- assets

nav <- 60

# Calculate historical portfolio returns

portfolio_returns <- returns %*% t(holdings / nav)

# Find the worst daily return for each portfolio

worst_days <- apply(portfolio_returns, 2, which.min)

cat("\nWORST HISTORICAL TRADING DAYS\n")

for (name in names(worst_days)) {

    i <- worst_days[name]

    cat("\nPortfolio:", name, "\n")
    cat("Date:", historical$Date[i], "\n")
    cat("Daily return:",
        round(portfolio_returns[i, name] * 100, 4),
        "%\n")
}

# Evaluate both portfolios on the identified dates

for (i in unique(worst_days)) {

    shock <- returns[i, ]

    cat("\nHISTORICAL STRESS DATE:",
        historical$Date[i], "\n")

    cat("\nSecurity returns (%)\n")
    print(round(shock * 100, 6))

    for (name in rownames(holdings)) {

        initial <- holdings[name, ]
        cash <- nav - sum(initial)

        pnl <- initial * shock
        new_holdings <- initial + pnl

        new_nav <- sum(new_holdings) + cash

        new_weights <- c(new_holdings, Cash = cash) /
                       new_nav * 100

        limits <- c(40, 25, 20, 15)

        breaches <- c(
            assets[new_weights[1:4] > limits + 1e-8],
            if (new_weights[5] < 10 - 1e-8 ||
                new_weights[5] > 15 + 1e-8) "Cash"
        )

        cat("\nPortfolio:", name, "\n")
        cat("Profit/loss:", round(sum(pnl), 6), "million USD\n")
        cat("Post-shock NAV:", round(new_nav, 6), "million USD\n")
        cat("Portfolio return:",
            round(sum(pnl) / nav * 100, 4), "%\n")

        cat("Post-shock weights (%)\n")
        print(round(new_weights, 4))

        cat("Mandate breaches:",
            if (length(breaches) == 0) "None"
            else paste(breaches, collapse = ", "),
            "\n")
    }
}
