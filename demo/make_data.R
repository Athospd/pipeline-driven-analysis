set.seed(1)
d <- seq(as.Date("2026-04-01"), as.Date("2026-09-30"), by = "day")
regions <- c("North", "South", "East", "West")
x <- expand.grid(date = d, region = regions, stringsAsFactors = FALSE)
q3 <- x$date >= as.Date("2026-07-01")
drop <- c(North = 0.95, South = 0.80, East = 1.05, West = 0.90)
x$amount <- round(rnorm(nrow(x), 100, 15) * ifelse(q3, drop[x$region], 1), 2)
x$type <- "sale"
r <- x[sample(nrow(x), 120), ]; r$amount <- -abs(r$amount); r$type <- "refund"
r$amount[r$region == "East" & r$date >= as.Date("2026-07-01")] <- r$amount[r$region == "East" & r$date >= as.Date("2026-07-01")] * 3
x <- rbind(x, r)
write.csv(x[order(x$date), ], "data/sales.csv", row.names = FALSE)
