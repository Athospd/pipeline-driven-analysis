# _targets.R
library(targets)
tar_source()
tar_option_set(packages = c("readr", "dplyr", "ggplot2"))

list(
  tar_target(sales_file, "data/sales.csv", format = "file"),
  tar_target(sales, read_sales(sales_file)),
  tar_target(change, quarter_change(sales)),
  tar_target(change_plot, plot_change(change)),
  tarchetypes::tar_quarto(quality_report, "quality.qmd")
)
