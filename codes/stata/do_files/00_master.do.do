/*-------------------------------------
File: 00_master.do
Purpose: Set project roots
Author: Nithin M
----------------------------------------*/
version 13

// Prelims

set more off
set varabbrev off
clear all
macro drop _all
set maxvar 12000

// Set directory

here,set


// Folder paths

global raw "Data/raw"
global clean "Data/clean"
global inter "Data/inter"
global resources "resources"
global programs "codes/stata/programs"
global dofiles    "codes/stata/do_files"
global logs       "codes/stata/logs"
global output     "output"
global figs       "output/figures"
global tables     "output/tables"


//Set ado paths
adopath ++ "$programs"

// Set local PLUS directory for ssc-installed packages
local oldplus : sysdir PLUS
sysdir set PLUS "${here}/plus"                // ✅ Redirect PLUS locally

// (Optional) Restore at end of run if needed
// sysdir set PLUS "`oldplus'"