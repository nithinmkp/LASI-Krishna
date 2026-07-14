# =========================================
# Code to unzip data
# ========================================

zip_path <- here("Data", "raw", "lasi-data.zip")

unzip(
  zipfile = zip_path,
  exdir = here("Data", "raw")
)
