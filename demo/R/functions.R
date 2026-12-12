# R/functions.R
read_sales <- function(path) {
  readr::read_csv(path) |>
    dplyr::filter(type != "refund") |>
    dplyr::mutate(quarter = lubridate::floor_date(date, "quarter"))
}

quarter_change <- function(sales) {
  last_two <- sort(unique(sales$quarter), decreasing = TRUE)[1:2]
  sales |>
    dplyr::filter(quarter %in% last_two) |>
    dplyr::summarise(total = sum(amount), .by = c(region, quarter)) |>
    dplyr::summarise(
      change = total[quarter == last_two[1]] / total[quarter == last_two[2]] - 1,
      .by = region
    )
}

plot_change <- function(change) {
  ggplot2::ggplot(change, ggplot2::aes(reorder(region, change), change)) +
    ggplot2::geom_col() +
    ggplot2::coord_flip() +
    ggplot2::labs(x = NULL, y = "Change vs previous quarter")
}
