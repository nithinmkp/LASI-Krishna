/*=========================================
File: 01-convert-data.do
Purpose: Convert Stata datasets to version 13
Author: Nithin M
=========================================*/

version 13


// Ensure output directory exists
capture mkdir "$clean"

// List all .dta files
local files : dir "$raw" files "*.dta"

// Convert each file
foreach f of local files {
    use "${raw}/`f'", clear
    saveold "${clean}/`f'", version(13) replace

}

di as result "All files converted successfully."