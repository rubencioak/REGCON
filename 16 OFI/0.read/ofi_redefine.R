# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 16 (COMUNICACIONES DE OFICIO):
#   ref

# ------------------------------------------------------------------------------
#     redefine variables
# ------------------------------------------------------------------------------

attach(REGCON_OFI)

# ------------------------------------------------------------------------------
#     Character variables
# ------------------------------------------------------------------------------
charnames <- c('idca',
               'codca',
               'caname',
               'ref',           # MADE UP
               '.source_file'
)
REGCON_OFI[charnames] <- lapply(REGCON_OFI[charnames], as.character)

# ------------------------------------------------------------------------------
#     Harmonise code formats (keep leading zeros when needed)
# ------------------------------------------------------------------------------

pad2 <- function(x) {
    ifelse(is.na(x), NA, sprintf("%02d", as.integer(x)))
}

# Nature and region are coded 1..9 in Excel; pad to "01".."09" so value labels match.
REGCON_OFI$nature <- pad2(REGCON_OFI$nature)
REGCON_OFI$region <- pad2(REGCON_OFI$region)

# Authority codes can appear as 1..9 as well; pad to match value labels ("01".."09").
REGCON_OFI$authority <- ifelse(is.na(REGCON_OFI$authority), NA,
                               ifelse(as.integer(REGCON_OFI$authority) < 10,
                                      sprintf("%02d", as.integer(REGCON_OFI$authority)),
                                      as.character(as.integer(REGCON_OFI$authority))))

# State codes: keep leading zero for 3 and 4 to match value labels ("03","04").
REGCON_OFI$state <- ifelse(is.na(REGCON_OFI$state), NA,
                           ifelse(as.integer(REGCON_OFI$state) < 10,
                                  sprintf("%02d", as.integer(REGCON_OFI$state)),
                                  as.character(as.integer(REGCON_OFI$state))))

# ------------------------------------------------------------------------------
#     Date variables
# ------------------------------------------------------------------------------
to_date <- function(x) {
    if (inherits(x, "Date")) return(x)
    if (is.numeric(x)) return(as.Date(x, origin = "1899-12-30"))
    as.Date(as.character(x), "%d/%m/%Y")
}

datenames <- c('dtregis',
               'reassignprocdt')
REGCON_OFI[datenames] <- lapply(REGCON_OFI[datenames], to_date)

# ------------------------------------------------------------------------------
#     Factor variables
# ------------------------------------------------------------------------------
facnames <- c('authority',
              'nature',
              'state',
              'region',
              'reassignproc'
)
REGCON_OFI[facnames] <- lapply(REGCON_OFI[facnames], factor)
