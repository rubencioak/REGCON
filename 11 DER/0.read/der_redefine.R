# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 11 (ACUERDOS DERIVADOS DE CONVENIO):
#   ref, contact, reassignproc, reassignprocdt

# ------------------------------------------------------------------------------
#     redefine variables
# ------------------------------------------------------------------------------

attach(REGCON_DER)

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
REGCON_DER[charnames] <- lapply(REGCON_DER[charnames], as.character)

# ------------------------------------------------------------------------------
#     Harmonise code formats (keep leading zeros when needed)
# ------------------------------------------------------------------------------

pad2 <- function(x) {
    ifelse(is.na(x), NA, sprintf("%02d", as.integer(x)))
}

# Nature, region, authority, and state are often coded 1..9 in Excel; pad to "01".."09"
REGCON_DER$nature    <- pad2(REGCON_DER$nature)
REGCON_DER$region    <- pad2(REGCON_DER$region)
REGCON_DER$authority <- pad2(REGCON_DER$authority)
REGCON_DER$state     <- pad2(REGCON_DER$state)

#     Date variables
# ------------------------------------------------------------------------------

datenames <- c('dtregis','dtpubli','reassignprocdt')
REGCON_DER[datenames] <- lapply(REGCON_DER[datenames], as.Date, "%d/%m/%Y")

#     Factor variables
# ------------------------------------------------------------------------------

facnames <- c('authority',
              'nature',
              'state',
              'region'
)
REGCON_DER[facnames] <- lapply(REGCON_DER[facnames], factor)
