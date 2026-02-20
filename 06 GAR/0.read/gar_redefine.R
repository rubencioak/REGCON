# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 6 (GARANTÍAS Y REVISIONES SALARIALES):
#   guar_year, dtstr_guar, dtend_guar, guar_wvar_origin, dtguar_retro, guar_wvar_revised,
#   nworkers, nworkers_men, nworkers_women, wyear, dtstrwagecond, dtendwagecond

# ------------------------------------------------------------------------------
#     redefine variables
# ------------------------------------------------------------------------------

attach(REGCON_GAR)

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
               'churl'
)
REGCON_GAR[charnames] <- lapply(REGCON_GAR[charnames], as.character)

# ------------------------------------------------------------------------------
#     Harmonise code formats (keep leading zeros when needed)
# ------------------------------------------------------------------------------

pad2 <- function(x) {
    ifelse(is.na(x), NA, sprintf("%02d", as.integer(x)))
}

# Nature and region are coded 1..9 in Excel; pad to "01".."09" so value labels match.
REGCON_GAR$nature <- pad2(REGCON_GAR$nature)
REGCON_GAR$region <- pad2(REGCON_GAR$region)

# Authority codes can appear as 1..9 as well; pad to match value labels ("01".."09").
REGCON_GAR$authority <- ifelse(is.na(REGCON_GAR$authority), NA,
                               ifelse(as.integer(REGCON_GAR$authority) < 10,
                                      sprintf("%02d", as.integer(REGCON_GAR$authority)),
                                      as.character(as.integer(REGCON_GAR$authority))))

#     Date variables
# ------------------------------------------------------------------------------

to_date <- function(x) {
    if (inherits(x, "Date")) return(x)
    if (is.numeric(x)) return(as.Date(x, origin = "1899-12-30"))
    as.Date(as.character(x), "%d/%m/%Y")
}

datenames <- c('dtregis',
               'dtpubli',
               'dtstr_guar',        # MADE UP
               'dtend_guar',        # MADE UP
               'dtguar_retro',      # MADE UP
               'dtstrwagecond',     # MADE UP
               'dtendwagecond',     # MADE UP
               'w_update_startretrodate',
               'w_update_startnoretrodate',
               'date_cpi_activ',
               'date_cpi_activ_base',
               'reassignprocdt'
)
REGCON_GAR[datenames] <- lapply(REGCON_GAR[datenames], to_date)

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
REGCON_GAR[facnames] <- lapply(REGCON_GAR[facnames], factor)
