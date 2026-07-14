#==========================================
# Run this codes invariably at the start of the sessions
#===============================================

# Packages
if (!require("pacman")) {
  install.packages("pacman")
}
pacman::p_load(here, fs)

# Directories  =================================
data_path <- here("Data")
raw_data <- here("Data", "raw")
clean_data <- here("Data", "clean")
dictionary_data <- here("Data", "dictionary")

# Create directories if they do not exist
if (!dir_exists(clean_data)) {
  dir_create(clean_data)
}

if (!dir_exists(dictionary_data)) {
  dir_create(dictionary_data)
}
