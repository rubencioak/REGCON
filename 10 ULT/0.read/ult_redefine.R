# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 10 (ACUERDOS DE AMPLIACIÓN DE ULTRA-ACTIVIDAD):
#   ref, contact, ultrasituation, reassignproc, reassignprocdt, mod_ultrasittemp, mod_ultrasitdt, mod_ultrauntiltemp, mod_ultrauntildt

# ------------------------------------------------------------------------------
#     redefine variables
# ------------------------------------------------------------------------------

attach(REGCON_ULT)

#     Character variables
# ------------------------------------------------------------------------------
charnames <- c('idca',
               'codca',
               'caname',
               'ref',            # MADE UP
               'url_boe',
               'contact',        # MADE UP
               'ultrasituation'  # MADE UP
)
REGCON_ULT[charnames] <- lapply(REGCON_ULT[charnames], as.character)

#     Date variables
# ------------------------------------------------------------------------------

datenames <- c('dtregis','dtpubli','reassignprocdt','mod_ultrasitdt','mod_ultrauntildt')
REGCON_ULT[datenames] <- lapply(REGCON_ULT[datenames], as.Date, "%d/%m/%Y")

#     Factor variables
# ------------------------------------------------------------------------------

facnames <- c('authority',
              'nature',
              'state',
              'region',
              'reassignproc',       # MADE UP
              'mod_ultrasittemp',   # MADE UP
              'mod_ultrauntiltemp'  # MADE UP
)
REGCON_ULT[facnames] <- lapply(REGCON_ULT[facnames], factor)
