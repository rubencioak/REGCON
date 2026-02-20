# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 12 (ACUERDOS COMISIÓN PARITARIA):
#   ref, contact, reassignproc, reassignprocdt
# ------------------------------------------------------------------------------
#     redefine variables
# ------------------------------------------------------------------------------

attach(REGCON_COM)

#     Character variables
# ------------------------------------------------------------------------------
charnames <- c('idca',
               'codca',
               'caname',
               'ref',         # MADE UP
               'url_boe',
               'contact',     # MADE UP
               'reassignproc',# MADE UP
               'churl',
               '.source_file'
)
REGCON_COM[charnames] <- lapply(REGCON_COM[charnames], as.character)

# ------------------------------------------------------------------------------
#     Harmonise code formats (keep leading zeros when needed)
# ------------------------------------------------------------------------------

pad2 <- function(x) {
    ifelse(is.na(x), NA, sprintf("%02d", as.integer(x)))
}

# Nature, region, authority, and state are often coded 1..9 in Excel; pad to "01".."09"
REGCON_COM$nature    <- pad2(REGCON_COM$nature)
REGCON_COM$region    <- pad2(REGCON_COM$region)
REGCON_COM$authority <- pad2(REGCON_COM$authority)
REGCON_COM$state     <- pad2(REGCON_COM$state)

#     Date variables
# ------------------------------------------------------------------------------

datenames <- c('dtregis','dtpubli','reassignprocdt')
REGCON_COM[datenames] <- lapply(REGCON_COM[datenames], as.Date, "%d/%m/%Y")

#     Factor variables
# ------------------------------------------------------------------------------

facnames <- c('authority',
              'nature',
              'state',
              'region'
)
REGCON_COM[facnames] <- lapply(REGCON_COM[facnames], factor)
