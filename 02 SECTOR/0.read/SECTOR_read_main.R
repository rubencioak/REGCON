# ------------------------------------------------------------------------------
# 02 SECTOR | Read & build REGCON_SECTOR
# Flexible: can run standalone OR be imported/called from other scripts
# ------------------------------------------------------------------------------

sector_read_main <- function(
        # ---- Paths (override as needed) ----
        computer   = NULL,   # e.g. "C:/Users/lenovo/" or "C:/Users/ruben.perezs/"
        raw_path   = NULL,   # defaults to file.path(out_path, "RAW files")
        code_path  = NULL,   # defaults to file.path(out_path, "Codes/02 SECTOR/0.read")
        out_path   = NULL,   # defaults to file.path(computer, "Dropbox/WORK/data/REGCON/Files/02 SECTOR/read")
        
        # ---- Output control ----
        save_rdata = TRUE,
        save_xlsx  = FALSE,          # default OFF
        out_dir    = getwd(),        # default output directory = working directory
        out_stem   = "regconsector_read",
        overwrite  = TRUE,
        
        # ---- Return behavior ----
        return_to = c("object", "global"),
        quiet     = FALSE
) {
    return_to <- match.arg(return_to)
    
    # ---- Packages (fail early if missing) ----
    pkgs <- c("dplyr","expss","ggplot2","openxlsx","purrr","readr","readxl",
              "stringr","strex","tidyr","withr")
    missing <- pkgs[!vapply(pkgs, requireNamespace, logical(1), quietly = TRUE)]
    if (length(missing)) stop("Missing packages: ", paste(missing, collapse = ", "))
    
    suppressPackageStartupMessages(invisible(lapply(pkgs, library, character.only = TRUE)))
    
    # ---- Defaults for paths ----
    if (is.null(computer))  computer <- file.path("C:/Users/lenovo")  # change if needed
    if (is.null(raw_path))  {raw_path <- file.path(paste0(computer, "/Dropbox/WORK/data/REGCON/RAW files"))} 
        else {raw_path <- file.path(paste0(computer, raw_path))}
    if (is.null(code_path)) {code_path <- file.path(paste0(computer, "/Dropbox/WORK/data/REGCON/Codes/02 SECTOR/0.read"))} 
        else {code_path <- file.path(paste0(computer, code_path))}
    if (is.null(out_path)) {out_path <- file.path(paste0(computer, "/Dropbox/WORK/data/REGCON/Files/02 SECTOR/read"))} 
        else {out_path <- file.path(paste0(computer, out_path))}
    if (!dir.exists(code_path)) stop("Code directory not found: ", code_path)
    
    # ---- Output paths (both in the same folder) ----
    dir.create(out_path, recursive = TRUE, showWarnings = FALSE)
    out_rdata <- file.path(out_path, paste0(out_stem, ".RData"))
    out_xlsx  <- file.path(out_path, paste0(out_stem, ".xlsx"))
    
    # ---- Run pipeline in an isolated env (no workspace pollution) ----
    env <- new.env(parent = parent.frame())
    
    # Variables that sector_* scripts may expect
    env$out_path  <- out_path
    env$raw_path  <- raw_path
    env$code_path <- code_path
    
    # Keep relative-path behavior inside sector_*.R without changing caller wd
    withr::with_dir(code_path, {
        source("sector_import.R",   local = env)
        source("sector_rename.R",   local = env)
        source("sector_redefine.R", local = env)
        source("sector_varlable.R", local = env)
        source("sector_valuelab.R", local = env)
    })
    
    if (!exists("REGCON_SECTOR", envir = env, inherits = FALSE)) {
        stop("Pipeline finished but 'REGCON_SECTOR' was not created. Check sector_* scripts.")
    }
    
    REGCON_SECTOR <- get("REGCON_SECTOR", envir = env)
    
    # ---- Save (optional) ----
    if (isTRUE(save_rdata)) {
        save(list = "REGCON_SECTOR", file = out_rdata, envir = environment())
    }
    if (isTRUE(save_xlsx)) {
        openxlsx::write.xlsx(REGCON_SECTOR, out_xlsx, overwrite = overwrite)
    }
    
    if (!quiet) {
        message("Built REGCON_SECTOR: ", nrow(REGCON_SECTOR), " rows, ", ncol(REGCON_SECTOR), " cols")
        if (save_rdata) message("Saved RData: ", out_rdata)
        if (save_xlsx)  message("Saved XLSX : ", out_xlsx)
    }
    
    # ---- Return ----
    if (return_to == "global") {
        assign("REGCON_SECTOR", REGCON_SECTOR, envir = .GlobalEnv)
        return(invisible(REGCON_SECTOR))
    }
    
    REGCON_SECTOR
}

# ------------------------------------------------------------------------------
# Optional autorun
# - Standalone: default TRUE (so hitting "Source" runs it)
# - From a master program: set options(REGCON.autorun = FALSE) before sourcing
# ------------------------------------------------------------------------------
if (isTRUE(getOption("REGCON.autorun", TRUE))) {
    sector_read_main(return_to = "global")
}