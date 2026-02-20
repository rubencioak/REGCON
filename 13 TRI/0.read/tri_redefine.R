# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 13 (PRONUNCIAMIENTOS DE TRIBUNALES):
#   ref, reassignproc, reassignprocdt
# ------------------------------------------------------------------------------
#     redefine variables
# ------------------------------------------------------------------------------

attach(REGCON_TRI)

#     Character variables
# ------------------------------------------------------------------------------
charnames <- c('idca',
               'codca',
               'caname',
               'ref',          # MADE UP
               'url_boe',
               'reassignproc', # MADE UP
               'churl',
               '.source_file'
)
REGCON_TRI[charnames] <- lapply(REGCON_TRI[charnames], as.character)

# ------------------------------------------------------------------------------
#     Harmonise code formats (keep leading zeros when needed)
# ------------------------------------------------------------------------------

pad2 <- function(x) {
    ifelse(is.na(x), NA, sprintf("%02d", as.integer(x)))
}

# Nature, region, authority, and state are often coded 1..9 in Excel; pad to "01".."09"
REGCON_TRI$nature    <- pad2(REGCON_TRI$nature)
REGCON_TRI$region    <- pad2(REGCON_TRI$region)
REGCON_TRI$authority <- pad2(REGCON_TRI$authority)
REGCON_TRI$state     <- pad2(REGCON_TRI$state)

#     Date variables
# ------------------------------------------------------------------------------

datenames <- c('dtregis','dtpubli','reassignprocdt')
REGCON_TRI[datenames] <- lapply(REGCON_TRI[datenames], as.Date, "%d/%m/%Y")

#     Factor variables
# ------------------------------------------------------------------------------

facnames <- c('authority',
              'nature',
              'state',
              'region'
)
REGCON_TRI[facnames] <- lapply(REGCON_TRI[facnames], factor)
