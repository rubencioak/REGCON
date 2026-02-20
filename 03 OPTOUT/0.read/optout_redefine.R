# ------------------------------------------------------------------------------
#     redefine variables
# ------------------------------------------------------------------------------

attach(REGCON_OPTOUT)

#     Character variables
# ------------------------------------------------------------------------------
charnames <- c('idca',
               'codca',
               'optoutname',
               'firmname',
               'firmid',
               'optoutca',
               'optoutgroups',
               'optoutestab',
               'optouttype',
               'TU',
               'Oworkingday',
               'Otimetable',
               'Owagestruc',
               'Owage',
               'Oproductivity',
               'Omobility',
               'OSS'
)
REGCON_OPTOUT[charnames] <- lapply(REGCON_OPTOUT[charnames], as.character)

#     Date variables
# ------------------------------------------------------------------------------

datenames <- c('dtregis',
               'dtstrval',
               'dtendval',
               'dtsign',
               'chcoddt',
               'chdenomdt'
)
REGCON_OPTOUT[datenames] <- lapply(REGCON_OPTOUT[datenames], as.Date, "%d/%m/%Y")

#     Factor variables
# ------------------------------------------------------------------------------

facnames <- c('authority',
              'proctype',
              'nature',
              'funcscope',
              'state',
              'region',
              'optouttype',
              'coldis',
              'firmownership',
              'publicowntemp',
              'cnae4',
              'validityopt',
              'represent',
              'chcod',
              'chdenom'
)
REGCON_OPTOUT[facnames] <- lapply(REGCON_OPTOUT[facnames], factor)

intnames <- c('nworkersaff',
              'nworkersaffm',
              'nworkersaffw',
              'year'
)
REGCON_OPTOUT[intnames] <- lapply(REGCON_OPTOUT[intnames], as.integer)

# numnames <- c(
# )
# REGCON_FIRM[numnames] <- lapply(REGCON_FIRM[numnames], as.numeric)
