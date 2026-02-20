# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 5 (DENUNCIA):
#   dentype, dtpresent, contact, othertu_den, emorg_den

# ------------------------------------------------------------------------------
#     redefine variables
# ------------------------------------------------------------------------------

attach(REGCON_DEN)

#     Character variables
# ------------------------------------------------------------------------------
charnames <- c('idca',
               'codca',
               'caname',
               'ref',
               'contact',     # MADE UP
               'TU',
               'compduedt',
               'othertu_not', # MADE UP
               'emorg_not'    # MADE UP
)
REGCON_DEN[charnames] <- lapply(REGCON_DEN[charnames], as.character)

# ------------------------------------------------------------------------------
#     Harmonise code formats (keep leading zeros when needed)
# ------------------------------------------------------------------------------

# Nature and region are coded 1..9 in Excel; pad to "01".."09" so value labels match.
REGCON_DEN$nature <- ifelse(is.na(REGCON_DEN$nature), NA, sprintf("%02d", as.integer(REGCON_DEN$nature)))
REGCON_DEN$region <- ifelse(is.na(REGCON_DEN$region), NA, sprintf("%02d", as.integer(REGCON_DEN$region)))

# Workers' representation sometimes comes as 8 instead of "08" and can be multi-valued (e.g., "08*09").
pad_rep <- function(x) {
    x <- as.character(x)
    out <- rep(NA_character_, length(x))
    ok <- !is.na(x) & x != ""
    x2 <- gsub("\\.0$", "", x[ok])
    out[ok] <- vapply(strsplit(x2, "\\*"), function(parts) {
        parts <- trimws(parts)
        parts <- ifelse(nchar(parts) == 1, paste0("0", parts), parts)
        paste(parts, collapse = "*")
    }, character(1))
    out
}
REGCON_DEN$represent <- pad_rep(REGCON_DEN$represent)

#     Date variables
# ------------------------------------------------------------------------------

datenames <- c('dtpresent','dtregis','reassignprocdt')
REGCON_DEN[datenames] <- lapply(REGCON_DEN[datenames], as.Date, "%d/%m/%Y")

#     Factor variables
# ------------------------------------------------------------------------------

facnames <- c('nottype',    # MADE UP
              'authority',
              'nature',
              'state',
              'region',
              'legparty',
              'represent',
              'reassignproc'
)
REGCON_DEN[facnames] <- lapply(REGCON_DEN[facnames], factor)
