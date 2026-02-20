# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 15 (CALENDARIOS LABORALES):
#   ref, observations

# ------------------------------------------------------------------------------
#     redefine variables
# ------------------------------------------------------------------------------

attach(REGCON_CAL)

# ------------------------------------------------------------------------------
#     Character variables
# ------------------------------------------------------------------------------
charnames <- c('idca',
               'codca',
               'caname',
               'ref',           # MADE UP
               'url_boe',
               'observations',  # MADE UP
               '.source_file'
)
REGCON_CAL[charnames] <- lapply(REGCON_CAL[charnames], as.character)

# ------------------------------------------------------------------------------
#     Harmonise code formats (keep leading zeros when needed)
# ------------------------------------------------------------------------------

pad2 <- function(x) {
    ifelse(is.na(x), NA, sprintf("%02d", as.integer(x)))
}

# Nature and region are coded 1..9 in Excel; pad to "01".."09" so value labels match.
REGCON_CAL$nature <- pad2(REGCON_CAL$nature)
REGCON_CAL$region <- pad2(REGCON_CAL$region)

# Authority codes can appear as 1..9 as well; pad to match value labels ("01".."09").
REGCON_CAL$authority <- ifelse(is.na(REGCON_CAL$authority), NA,
                               ifelse(as.integer(REGCON_CAL$authority) < 10,
                                      sprintf("%02d", as.integer(REGCON_CAL$authority)),
                                      as.character(as.integer(REGCON_CAL$authority))))

# State codes: keep leading zero for 3 and 4 to match value labels ("03","04").
REGCON_CAL$state <- ifelse(is.na(REGCON_CAL$state), NA,
                           ifelse(as.integer(REGCON_CAL$state) < 10,
                                  sprintf("%02d", as.integer(REGCON_CAL$state)),
                                  as.character(as.integer(REGCON_CAL$state))))

# ------------------------------------------------------------------------------
#     Date variables
# ------------------------------------------------------------------------------
to_date <- function(x) {
    if (inherits(x, "Date")) return(x)
    if (is.numeric(x)) return(as.Date(x, origin = "1899-12-30"))
    as.Date(as.character(x), "%d/%m/%Y")
}

datenames <- c('dtregis',
               'dtpubli',
               'reassignprocdt')
REGCON_CAL[datenames] <- lapply(REGCON_CAL[datenames], to_date)

# ------------------------------------------------------------------------------
#     Factor variables
# ------------------------------------------------------------------------------
facnames <- c('authority',
              'nature',
              'state',
              'region',
              'reassignproc',
              'churl'
)
REGCON_CAL[facnames] <- lapply(REGCON_CAL[facnames], factor)
