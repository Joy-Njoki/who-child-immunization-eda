library(tidyverse)
library(jsonlite)
library(janitor)

base <- "https://ghoapi.azureedge.net/api/"

# Step 1: list all indicators so you can find the codes
indicators <- fromJSON(paste0(base, "Indicator"))$value |> as_tibble()

indicators |>
  filter(str_detect(IndicatorName,
                    regex("DTP3|measles|under-five mortality|life expectancy at birth",
                          ignore_case = TRUE))) |>
  select(IndicatorCode, IndicatorName) |>
  View()

