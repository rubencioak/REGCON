# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 9 (ACUERDOS PARCIALES):
#   valpartialtemp, ultraafftemp, ultrasituation, nworkers, nworkers_men, nworkers_women, dtstrwagecond, dtendwagecond, mod_valpartialtemp, mod_valpartialdt, mod_pervalpartialtemp, mod_pervalpartialdt, mod_ultrasittemp, mod_ultrasitdt, mod_ultrauntiltemp, mod_ultrauntildt, mod_ultrarbittemp, mod_ultrarbitdt

# ------------------------------------------------------------------------------
#     redefine variables
# ------------------------------------------------------------------------------

attach(REGCON_PAR)

#     Character variables
# ------------------------------------------------------------------------------
charnames <- c('idca',
               'codca',
               'caname',
               'ref',
               'url_boe',
               'valpartialtemp',   # MADE UP
               'ultrasituation',   # MADE UP
               'wupdt_content',
               '.source_file'
)
REGCON_PAR[charnames] <- lapply(REGCON_PAR[charnames], as.character)

# ------------------------------------------------------------------------------
#     Harmonise code formats (keep leading zeros when needed)
# ------------------------------------------------------------------------------

pad2 <- function(x) {
    ifelse(is.na(x), NA, sprintf("%02d", as.integer(x)))
}

# Nature and region are coded 1..9 in Excel; pad to "01".."09" so value labels match.
REGCON_PAR$nature <- pad2(REGCON_PAR$nature)
REGCON_PAR$region <- pad2(REGCON_PAR$region)

# Authority codes can appear as 1..9 as well; pad to match value labels ("01".."09").
REGCON_PAR$authority <- ifelse(is.na(REGCON_PAR$authority), NA,
                               ifelse(as.integer(REGCON_PAR$authority) < 10,
                                      sprintf("%02d", as.integer(REGCON_PAR$authority)),
                                      as.character(as.integer(REGCON_PAR$authority))))

# State codes: keep leading zero for 3 and 4 to match value labels ("03","04").
REGCON_PAR$state <- ifelse(is.na(REGCON_PAR$state), NA,
                           ifelse(as.integer(REGCON_PAR$state) < 10,
                                  sprintf("%02d", as.integer(REGCON_PAR$state)),
                                  as.character(as.integer(REGCON_PAR$state))))

#     Date variables
# ------------------------------------------------------------------------------

to_date <- function(x) {
    if (inherits(x, "Date")) return(x)
    if (is.numeric(x)) return(as.Date(x, origin = "1899-12-30"))
    as.Date(as.character(x), "%d/%m/%Y")
}

datenames <- c('dtregis',
               'dtpubli',
               'dtstrwagecond',       # MADE UP
               'dtendwagecond',       # MADE UP
               'reassignprocdt',
               'mod_valpartialdt',    # MADE UP
               'mod_pervalpartialdt', # MADE UP
               'mod_ultrasitdt',      # MADE UP
               'mod_ultrauntildt',    # MADE UP
               'mod_ultrarbitdt'      # MADE UP
)
REGCON_PAR[datenames] <- lapply(REGCON_PAR[datenames], to_date)

#     Factor variables
# ------------------------------------------------------------------------------
facnames <- c('authority',
              'nature',
              'state',
              'region',
              'ultraafftemp',          # MADE UP
              'ultrarbittemp',
              'wupdttemp',
              'wguaranttemp',
              'reassignproc',
              'mod_valpartialtemp',    # MADE UP
              'mod_pervalpartialtemp', # MADE UP
              'mod_ultrasittemp',      # MADE UP
              'mod_ultrauntiltemp',    # MADE UP
              'mod_ultrarbittemp',     # MADE UP
              'churl'
)
REGCON_PAR[facnames] <- lapply(REGCON_PAR[facnames], factor)
