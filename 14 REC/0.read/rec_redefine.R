# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 14 (RECURSOS VÍA ADMINISTRATIVA):
#   ref, observations, reassignproc, reassignprocdt, ref_rec

# ------------------------------------------------------------------------------
#     redefine variables
# ------------------------------------------------------------------------------

attach(REGCON_REC)

# ------------------------------------------------------------------------------
#     Character variables
# ------------------------------------------------------------------------------
charnames <- c('idca',
               'codca',
               'caname',
               'ref',          # MADE UP
               'observations', # MADE UP
               'reassignproc', # MADE UP
               'ref_rec',      # MADE UP
               '.source_file'
)
REGCON_REC[charnames] <- lapply(REGCON_REC[charnames], as.character)

# ------------------------------------------------------------------------------
#     Harmonise code formats (keep leading zeros when needed)
# ------------------------------------------------------------------------------
pad2 <- function(x) {
    ifelse(is.na(x), NA, sprintf("%02d", as.integer(x)))
}

REGCON_REC$nature    <- pad2(REGCON_REC$nature)
REGCON_REC$region    <- pad2(REGCON_REC$region)
REGCON_REC$authority <- pad2(REGCON_REC$authority)
REGCON_REC$state     <- pad2(REGCON_REC$state)

# ------------------------------------------------------------------------------
#     Date variables
# ------------------------------------------------------------------------------
datenames <- c('dtregis','reassignprocdt')
REGCON_REC[datenames] <- lapply(REGCON_REC[datenames], as.Date, "%d/%m/%Y")

# ------------------------------------------------------------------------------
#     Factor variables
# ------------------------------------------------------------------------------
facnames <- c('authority',
              'nature',
              'state',
              'region'
)
REGCON_REC[facnames] <- lapply(REGCON_REC[facnames], factor)
