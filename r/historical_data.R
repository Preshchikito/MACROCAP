library(quantmod)

# 1. Research parameters

assets <- c("FXE", "GLD", "SPY", "USO")

start_date <- "2022-12-30"
end_date <- "2026-01-01"

price_series <- list()

# 2. Retrieve historical adjusted closing prices

for (asset in assets) {

    market_data <- getSymbols(
        asset,
        src = "yahoo",
        from = start_date,
        to = end_date,
        auto.assign = FALSE
    )

    adjusted <- Ad(market_data)
    colnames(adjusted) <- asset

    price_series[[asset]] <- adjusted
}

# 3. Align prices by trading date

prices <- do.call(merge, price_series)

colnames(prices) <- assets

prices <- prices["2022-12-30/2025-12-31"]

dates <- as.Date(zoo::index(prices))
price_matrix <- as.matrix(prices)

# 4. Validate historical prices

stopifnot(
    nrow(prices) > 700,
    !anyNA(prices),
    !anyDuplicated(dates),
    all(diff(dates) > 0),
    all(is.finite(price_matrix)),
    all(price_matrix > 0),
    min(dates) == as.Date("2022-12-30"),
    max(dates) == as.Date("2025-12-31")
)

# 5. Calculate simple daily returns

n <- nrow(price_matrix)

returns <- price_matrix[2:n, ] /
           price_matrix[1:(n - 1), ] - 1

price_data <- data.frame(
    Date = dates,
    price_matrix
)

return_data <- data.frame(
    Date = dates[-1],
    returns
)

stopifnot(
    !anyNA(returns),
    all(is.finite(returns))
)

# 6. Save historical data locally

write.csv(
    price_data,
    "data/historical/adjusted_prices.csv",
    row.names = FALSE
)

write.csv(
    return_data,
    "data/historical/daily_returns.csv",
    row.names = FALSE
)

# 7. Display verification results

cat("\nHISTORICAL DATA VALIDATION\n")

cat("Data source: Yahoo Finance\n")
cat("Retrieval date:", as.character(Sys.Date()), "\n")
cat("Quantmod version:", as.character(packageVersion("quantmod")), "\n")
cat("Price observations:", nrow(price_data), "\n")
cat("Return observations:", nrow(return_data), "\n")
cat("First return date:", as.character(min(return_data$Date)), "\n")
cat("Last return date:", as.character(max(return_data$Date)), "\n")
cat("Missing prices:", sum(is.na(prices)), "\n")
cat("Missing returns:", sum(is.na(returns)), "\n")

cat("\nFIRST SIX ADJUSTED CLOSING PRICES\n")

print(head(price_data, 6), digits = 10, row.names = FALSE)

cat("\nFIRST FIVE DAILY RETURNS (DECIMAL FORM)\n")

print(head(return_data, 5), digits = 10, row.names = FALSE)
