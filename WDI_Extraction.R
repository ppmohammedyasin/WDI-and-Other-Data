save_dir <- "C:/Users/User/Desktop/Programming & GIS/Data Sets"

# ---------------------------------------------------------
# 1. Install & load packages
# ---------------------------------------------------------
packages <- c("WDI", "tidyverse", "janitor")
install.packages(setdiff(packages, installed.packages()[,1]))

library(WDI)
library(tidyverse)
library(janitor)

# ---------------------------------------------------------
# 2. Define indicators to download
# ---------------------------------------------------------
indicators <- c(
  "NY.GDP.PCAP.KD.ZG",   # GDP per capita growth (%)
  "NE.CON.GOVT.ZS",      # Government expenditure (% of GDP)
  "FP.CPI.TOTL.ZG",      # Inflation (%)
  "NE.TRD.GNFS.ZS",      # Trade (% of GDP)
  "NE.GDI.TOTL.ZS"      # Gross capital formation (% of GDP)
)

# ---------------------------------------------------------
# 3. Download data from WDI
# ---------------------------------------------------------
wdi_raw <- WDI(
  country = "all",
  indicator = indicators,
  start = 2000,
  end = 2023,
  extra = TRUE
)
wdi_raw <- wdi_raw[, !duplicated(names(wdi_raw))]

# ---------------------------------------------------------
# 4. Clean data
# ---------------------------------------------------------
data_clean <- wdi_raw %>%
  clean_names() %>%
  filter(region != "Aggregates") %>%
  rename(
    gdp_growth     = ny_gdp_pcap_kd_zg,
    gov_exp        = ne_con_govt_zs,
    inflation      = fp_cpi_totl_zg,
    trade          = ne_trd_gnfs_zs,
    capital_form   = ne_gdi_totl_zs   # <-- FIXED NAME
  ) %>%
  drop_na(gdp_growth, gov_exp)

# ---------------------------------------------------------
# 5. Save file 
# ---------------------------------------------------------
output_file <- file.path(save_dir, "wdi_panel_clean.csv")
write_csv(data_clean, output_file)
names(wdi_raw)


