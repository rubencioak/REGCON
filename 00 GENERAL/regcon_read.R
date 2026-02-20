# ------------------------------------------------------------------------------
# 00 GENERAL | Master runner for all REGCON modules
# What it does:
#   1) Loads packages
#   2) Sets the computer base path
#   3) Defines a "registry" of modules (where each main script is + which function/object)
#   4) Sources each module main script (autorun disabled)
#   5) Calls each *_read_main() and stores outputs in:
#        - REGCON_ALL (list)
#        - REGCON_FIRM / REGCON_SECTOR / ... (objects in GlobalEnv)
# ------------------------------------------------------------------------------

rm(list = ls())

# ------------------------------------------------------------------------------
# Libraries
# - The downstream module scripts use these packages, so we load them once here.
# ------------------------------------------------------------------------------

library("dplyr")
library("expss")
library("ggplot2")
library("openxlsx")
library("purrr")
library("readr")
library("readxl")
library("stringr")
library("strex")
library("tidyr")

# ------------------------------------------------------------------------------
# Computer path
# - Choose which Windows user folder is the root for Dropbox paths.
# - Then standardize by removing any trailing / or \ so file.path() behaves nicely.
# ------------------------------------------------------------------------------

dell <- 1
if (dell == 1) {
    computer <- "C:/Users/ruben.perezs/"
} else {
    computer <- "C:/Users/lenovo/"
}
# make it consistent (remove trailing / or \)
computer <- sub("[/\\\\]+$", "", computer)

# ------------------------------------------------------------------------------
# Safety: prevent module scripts from auto-running when sourced
# - Each module file ends with an "autorun" block controlled by REGCON.autorun.
# - Here we force it OFF so sourcing only defines the functions.
# ------------------------------------------------------------------------------

options(REGCON.autorun = FALSE)

# ------------------------------------------------------------------------------
# Control switches
# - save_rdata / save_xlsx are forwarded to every *_read_main()
# - quiet controls verbosity
# - stop_on_error decides whether we stop at first failure or continue and record errors
# ------------------------------------------------------------------------------

save_rdata    <- FALSE
save_xlsx     <- FALSE
quiet         <- FALSE
stop_on_error <- TRUE

# ------------------------------------------------------------------------------
# Registry of modules
# - Each entry defines:
#     tag    : just a nice label for printing
#     script : where the module main script lives (relative to `computer`)
#     fun    : function name to call after sourcing
#     obj    : object name to assign in the GlobalEnv and in REGCON_ALL
# - Update this list if you add/remove modules.
# ------------------------------------------------------------------------------

modules <- list(
    list(tag="01 FIRM",   script="Dropbox/WORK/data/REGCON/Codes/01 FIRM/0.read/FIRM_read_main.R",
         fun="firm_read_main",   obj="REGCON_FIRM"),
    list(tag="02 SECTOR", script="Dropbox/WORK/data/REGCON/Codes/02 SECTOR/0.read/SECTOR_read_main.R",
         fun="sector_read_main", obj="REGCON_SECTOR"),
    list(tag="03 OPTOUT", script="Dropbox/WORK/data/REGCON/Codes/03 OPTOUT/0.read/OPTOUT_read_main.R",
         fun="optout_read_main", obj="REGCON_OPTOUT"),
    list(tag="04 PROM",   script="Dropbox/WORK/data/REGCON/Codes/04 PROM/0.read/PROM_read_main.R",
         fun="prom_read_main",   obj="REGCON_PROM"),
    list(tag="05 DEN",    script="Dropbox/WORK/data/REGCON/Codes/05 DEN/0.read/DEN_read_main.R",
         fun="den_read_main",    obj="REGCON_DEN"),
    list(tag="06 GAR",    script="Dropbox/WORK/data/REGCON/Codes/06 GAR/0.read/GAR_read_main.R",
         fun="gar_read_main",    obj="REGCON_GAR"),
    list(tag="07 PRO",    script="Dropbox/WORK/data/REGCON/Codes/07 PRO/0.read/PRO_read_main.R",
         fun="pro_read_main",    obj="REGCON_PRO"),
    list(tag="08 MOD",    script="Dropbox/WORK/data/REGCON/Codes/08 MOD/0.read/MOD_read_main.R",
         fun="mod_read_main",    obj="REGCON_MOD"),
    list(tag="09 PAR",    script="Dropbox/WORK/data/REGCON/Codes/09 PAR/0.read/PAR_read_main.R",
         fun="par_read_main",    obj="REGCON_PAR"),
    list(tag="10 ULT",    script="Dropbox/WORK/data/REGCON/Codes/10 ULT/0.read/ULT_read_main.R",
         fun="ult_read_main",    obj="REGCON_ULT"),
    list(tag="11 DER",    script="Dropbox/WORK/data/REGCON/Codes/11 DER/0.read/DER_read_main.R",
         fun="der_read_main",    obj="REGCON_DER"),
    list(tag="12 COM",    script="Dropbox/WORK/data/REGCON/Codes/12 COM/0.read/COM_read_main.R",
         fun="com_read_main",    obj="REGCON_COM"),
    list(tag="13 TRI",    script="Dropbox/WORK/data/REGCON/Codes/13 TRI/0.read/TRI_read_main.R",
         fun="tri_read_main",    obj="REGCON_TRI"),
    list(tag="14 REC",    script="Dropbox/WORK/data/REGCON/Codes/14 REC/0.read/REC_read_main.R",
         fun="rec_read_main",    obj="REGCON_REC"),
    list(tag="15 CAL",    script="Dropbox/WORK/data/REGCON/Codes/15 CAL/0.read/CAL_read_main.R",
         fun="cal_read_main",    obj="REGCON_CAL"),
    list(tag="16 OFI",    script="Dropbox/WORK/data/REGCON/Codes/16 OFI/0.read/OFI_read_main.R",
         fun="ofi_read_main",    obj="REGCON_OFI")
)

# ------------------------------------------------------------------------------
# Runner
# - REGCON_ALL collects all module outputs in a single list.
# - run_one() is the workhorse for one module:
#     1) Build full script path
#     2) source() it (defines the function)
#     3) call the function (return_to="object" so it does not touch GlobalEnv)
#     4) store output both in REGCON_ALL and as REGCON_* object
# ------------------------------------------------------------------------------

REGCON_ALL <- list()

run_one <- function(m) {
    script_path <- file.path(computer, m$script)
    if (!file.exists(script_path)) stop("Script not found: ", script_path)
    
    source(script_path)
    
    if (!exists(m$fun, mode = "function")) {
        stop("Function '", m$fun, "' not found after sourcing: ", script_path)
    }
    
    fun <- get(m$fun, mode = "function")
    
    res <- fun(
        computer   = computer,
        save_rdata = save_rdata,
        save_xlsx  = save_xlsx,
        return_to  = "object",
        quiet      = quiet
    )
    
    REGCON_ALL[[m$obj]] <<- res
    assign(m$obj, res, envir = .GlobalEnv)
    
    if (!quiet) message("✓ Finished: ", m$tag, " -> ", m$obj)
    invisible(res)
}

# ------------------------------------------------------------------------------
# Main loop over all modules
# - If stop_on_error = TRUE: fails fast at the first module that errors
# - If stop_on_error = FALSE: continues, storing the error object in REGCON_ALL
# ------------------------------------------------------------------------------

for (m in modules) {
    if (!quiet) message("Running: ", m$tag)
    
    if (stop_on_error) {
        run_one(m)
    } else {
        tryCatch(
            run_one(m),
            error = function(e) {
                message("✗ ERROR in ", m$tag, ": ", conditionMessage(e))
                REGCON_ALL[[m$obj]] <<- e
                invisible(NULL)
            }
        )
    }
}

# ------------------------------------------------------------------------------
# End result:
# - REGCON_FIRM, REGCON_SECTOR, ... exist in the workspace
# - REGCON_ALL is a compact list containing all outputs (or errors)
# ------------------------------------------------------------------------------