# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 7 (PRÓRROGAS):
#   nworkers, nworkers_men, nworkers_women, wyear, dtstrwagecond, dtendwagecond

# ------------------------------------------------------------------------------
#     redefine variables
# ------------------------------------------------------------------------------

attach(REGCON_PRO)

#     Character variables
# ------------------------------------------------------------------------------
charnames <- c('idca',
               'codca',
               'caname',
               'ref',
               'url_boe',
               'wupdt_content',
               'condrevistemp',
               'reg_scope_cpi_others',
               'churl',
               '.source_file'
)
REGCON_PRO[charnames] <- lapply(REGCON_PRO[charnames], as.character)

# ------------------------------------------------------------------------------
#     Harmonise code formats (keep leading zeros when needed)
# ------------------------------------------------------------------------------

pad2 <- function(x) {
    ifelse(is.na(x), NA, sprintf("%02d", as.integer(x)))
}

# Nature and region are coded 1..9 in Excel; pad to "01".."09" so value labels match.
REGCON_PRO$nature <- pad2(REGCON_PRO$nature)
REGCON_PRO$region <- pad2(REGCON_PRO$region)

# Authority codes can appear as 1..9 as well; pad to match value labels ("01".."09").
REGCON_PRO$authority <- ifelse(is.na(REGCON_PRO$authority), NA,
                               ifelse(as.integer(REGCON_PRO$authority) < 10,
                                      sprintf("%02d", as.integer(REGCON_PRO$authority)),
                                      as.character(as.integer(REGCON_PRO$authority))))

# State codes: keep leading zero for 3 and 4 to match value labels ("03","04").
REGCON_PRO$state <- ifelse(is.na(REGCON_PRO$state), NA,
                           ifelse(as.integer(REGCON_PRO$state) < 10,
                                  sprintf("%02d", as.integer(REGCON_PRO$state)),
                                  as.character(as.integer(REGCON_PRO$state))))

#     Date variables
# ------------------------------------------------------------------------------

to_date <- function(x) {
    if (inherits(x, "Date")) return(x)
    if (is.numeric(x)) return(as.Date(x, origin = "1899-12-30"))
    as.Date(as.character(x), "%d/%m/%Y")
}

datenames <- c('dtregis',
               'dtpubli',
               'dtstrval',
               'dtendval',
               'dtstrwagecond',     # MADE UP
               'dtendwagecond',     # MADE UP
               'w_update_startretrodate',
               'w_update_startnoretrodate',
               'date_cpi_activ',
               'date_cpi_activ_base',
               'reassignprocdt'
)
REGCON_PRO[datenames] <- lapply(REGCON_PRO[datenames], to_date)

#     Factor variables
# ------------------------------------------------------------------------------

facnames <- c('authority',
              'proctype',
              'nature',
              'state',
              'region',
              'wupdttemp',
              'wguaranttemp',
              'wupdtcpitemp',
              'reg_scope_cpitemp',
              'makeupdays',
              'reassignproc'
)
REGCON_PRO[facnames] <- lapply(REGCON_PRO[facnames], factor)
