# ------------------------------------------------------------------------------
#     redefine variables
# ------------------------------------------------------------------------------

attach(REGCON_PROM)

#     Character variables
# ------------------------------------------------------------------------------
charnames <- c('idprom',
               'idca',
               'codca',
               'caname',
               'ref',
               'firmsectorname',
               'TU'
)
REGCON_PROM[charnames] <- lapply(REGCON_PROM[charnames], as.character)

#     Date variables
# ------------------------------------------------------------------------------

datenames <- c('dtregis','reassignprocdt')
REGCON_PROM[datenames] <- lapply(REGCON_PROM[datenames], as.Date, "%d/%m/%Y")

#     Factor variables
# ------------------------------------------------------------------------------

facnames <- c('promtype',
              'authority',
              'nature',
              'state',
              'region',
              'represent',
              'legparty',
              'reassignproc'
)
REGCON_PROM[facnames] <- lapply(REGCON_PROM[facnames], factor)
