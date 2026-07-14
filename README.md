# LASI-Krishna

A reproducible data preparation pipeline for the **Longitudinal Ageing Study in India (LASI)** datasets.

This repository provides a structured workflow for preparing LASI data for analysis. The workflow consists of:

* **R** (optional): Extract the supplied ZIP archive and initialize the project.
* **Stata** (required): Convert the extracted datasets into Stata Version 13 format and organize them for downstream analysis.

The project follows a reproducible directory structure and uses:

* **renv** for R package management.
* The Stata **here** package for project-relative paths.

---

# Repository Structure

```text
LASI-Krishna
│
├── codes/  
│   ├── 00-settings.R
│   ├── zip.R
│   ├── stata/
│       ├── do-files/
│       │   ├── 00_master.do
│       │   └── 01_main.do
│       ├── programs/
│
├── Data/
│   ├── raw/
│   ├── clean/
├── LASI-Krishna.Rproj
├── renv.lock
├── README.md
├── .gitignore
├── .here
├── Plus
├── lasi-krishna.stpr

```

---

# Requirements

## Required

* Stata 13 or later

## Optional (only if starting from the ZIP archive)

* R 4.6.0 or later
* `renv`

---

# Getting Started

Clone the repository.

```bash
git clone https://github.com/nithinmkp/LASI-Krishna.git
cd LASI-Krishna
```

---

# Data

The repository assumes that LASI data are supplied as a ZIP archive.

Place the archive in

```text
Data/raw/lasi-data.zip
```

Alternatively, if the archive has already been extracted, place all `.dta` files directly inside

```text
Data/raw/
```

If the extracted datasets are already available, the R extraction step may be skipped entirely.

---

# R Setup (Optional)

This section is only required when your LASI data are still compressed as

```text
Data/raw/lasi-data.zip
```

## Step 1

Open the project by opening

```text
LASI-Krishna.Rproj
```

Opening the project ensures that relative paths are correctly resolved by the **here** package.

## Step 2

Install **renv** if necessary.

```r
install.packages("renv")
```

## Step 3

Restore the project library.

```r
renv::restore()
```

This installs all required R packages recorded in the project lockfile.

## Step 4

Run

```text
codes/R/00-settings.R
```

This script:

* loads the required R packages;
* initializes project paths using the **here** package;
* creates the following directories if they do not already exist:

  * `Data/clean/`
  * `Data/dictionary/`

## Step 5

Run

```text
codes/R/zip.R
```

This extracts

```text
Data/raw/lasi-data.zip
```

into

```text
Data/raw/
```

The original ZIP archive is preserved.

---

# Stata Setup

Install the **here** package once by running the following command inside Stata:

```stata
net install here, from("https://raw.githubusercontent.com/korenmiklos/here/master/")
```

---

# Stata Workflow

Once the LASI `.dta` files are available inside

```text
Data/raw/
```

run the following do-files sequentially.

## 1. `00_master.do`

Location:

```text
codes/stata/do-files/00_master.do
```

This script:

* initializes the project;
* configures project-relative paths using the **here** package;
* defines global directory paths;
* configures the project ado path;
* redirects the PLUS directory to a local project folder;
* prepares the project environment.

## 2. `01_main.do`

Location:

```text
codes/stata/do-files/01_main.do
```

This script:

* reads every LASI dataset from `Data/raw/`;
* converts each dataset to **Stata Version 13** format using `saveold`;
* writes the converted datasets into

```text
Data/clean/
```

The original datasets inside `Data/raw/` remain unchanged.

---

# Complete Workflow

## If you received only the ZIP archive

```text
Clone repository
        │
        ▼
Open LASI-Krishna.Rproj
        │
        ▼
renv::restore()
        │
        ▼
Run codes/R/00-settings.R
        │
        ▼
Run codes/R/zip.R
        │
        ▼
Open Stata
        │
        ▼
Run 00_master.do
        │
        ▼
Run 01_main.do
        │
        ▼
Processed datasets appear in Data/clean/
```

## If you already have the extracted `.dta` files

```text
Clone repository
        │
        ▼
Place .dta files in Data/raw/
        │
        ▼
Open Stata
        │
        ▼
Run 00_master.do
        │
        ▼
Run 01_main.do
        │
        ▼
Processed datasets appear in Data/clean/
```

---

# Directory Overview

| Directory                 | Purpose                               |
| ------------------------- | ------------------------------------- |
| `Data/raw/`             | Original LASI datasets or ZIP archive |
| `Data/clean/`           | Converted Stata Version 13 datasets   |
| `Data/dictionary/`      | Supporting dictionary files           |
| `Data/inter/`           | Intermediate datasets                 |
| `codes/R/`              | R helper scripts                      |
| `codes/stata/do-files/` | Main Stata workflow                   |
| `codes/stata/programs/` | Custom Stata programs                 |
| `output/`               | Analysis outputs                      |
| `resources/`            | Additional project resources          |

---

# Reproducibility

This repository follows a reproducible workflow.

## R

Package versions are managed using **renv**.

Restore the project environment with

```r
renv::restore()
```

## Stata

Project-relative paths are managed using the **here** package, allowing the project to be moved between computers without modifying file paths.

# License

This project is licensed under the MIT License.
