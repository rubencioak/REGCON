# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 8 (MODIFICACIONES):
#   modtype, contact, mod_affvaltemp, dtendval_new, nworkers, nworkers_men, nworkers_women, dtstrwagecond, dtendwagecond, reassignproc, reassignprocdt, mod_optchg_endvaltemp, mod_optchg_endvaldt, mod_dtendvaltemp, mod_dtendvaldt, mod_autoexttemp_al, mod_autoextdt_al, mod_denounce86temp_al, mod_denounce86dt_al, mod_denounce86valtemp_al, mod_denounce86valdt_al, mod_ultrarbittemp_al, mod_ultrarbitdt_al, churl

# ------------------------------------------------------------------------------
#     Import and Append
# ------------------------------------------------------------------------------

# --- 1) List all Excel files and keep the names -----------------------------
files <- list.files(raw_path, pattern = "\\.xlsx?$", full.names = TRUE)

# ---- 2) Read the 8th sheet of each file and append by column order ----
# Use the first file as the reference for column COUNT and (optional) names
ref <- read_excel(files[1], sheet = 8, guess_max = 10000)
ref_names <- names(ref)
ref_ncol  <- ncol(ref)

read_one <- function(fp) {
    x <- read_excel(fp, sheet = 8, guess_max = 10000)

    # Ensure the same number/order of columns as the reference (by POSITION)
    if (ncol(x) < ref_ncol) {
        # pad missing columns with NA (rare, but safe)
        for (i in seq_len(ref_ncol - ncol(x))) x[[paste0("..pad", i)]] <- NA
    }
    x <- x[seq_len(ref_ncol)]

    # Force reference names by position so header differences don't split variables
    names(x) <- ref_names

    # Extract the year
    extract_year <- function(x) {
        y <- str_extract(basename(x), "\\d{4}")
        ifelse(is.na(y), NA_integer_, as.integer(y))
    }
    z <- extract_year(fp)

    # (Optional) keep track of origin
    # Add source file + YEAR (first 4 digits found in file name)
    dplyr::mutate(x,
                  .source_file = basename(fp),
                  year = z) |>
        dplyr::relocate(year, .after = dplyr::last_col()) # place 'year' as first column (optional)
}

# ---- 3) Save to R format ----
all_dfs <- purrr::map(files, read_one)
all_dfs <- all_dfs[ sapply(all_dfs, nrow) > 0 ]
REGCON_MOD <- dplyr::bind_rows(all_dfs)
