# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 8 (MODIFICACIONES):
#   modtype, contact, mod_affvaltemp, dtendval_new, nworkers, nworkers_men, nworkers_women, dtstrwagecond, dtendwagecond, reassignproc, reassignprocdt, mod_optchg_endvaltemp, mod_optchg_endvaldt, mod_dtendvaltemp, mod_dtendvaldt, mod_autoexttemp_al, mod_autoextdt_al, mod_denounce86temp_al, mod_denounce86dt_al, mod_denounce86valtemp_al, mod_denounce86valdt_al, mod_ultrarbittemp_al, mod_ultrarbitdt_al, churl

# ------------------------------------------------------------------------------
#     redefine variables
# ------------------------------------------------------------------------------

attach(REGCON_MOD)

#     Character variables
# ------------------------------------------------------------------------------
charnames <- c('idca',
               'codca',
               'caname',
               'ref',
               'url_boe',
               'contact',        # MADE UP
               'denounce86val',
               'wupdt_content',
               'churl',          # MADE UP
               '.source_file'
)
REGCON_MOD[charnames] <- lapply(REGCON_MOD[charnames], as.character)

# ------------------------------------------------------------------------------
#     Harmonise code formats (keep leading zeros when needed)
# ------------------------------------------------------------------------------

pad2 <- function(x) {
    ifelse(is.na(x), NA, sprintf("%02d", as.integer(x)))
}

# Nature and region are coded 1..9 in Excel; pad to "01".."09" so value labels match.
REGCON_MOD$nature <- pad2(REGCON_MOD$nature)
REGCON_MOD$region <- pad2(REGCON_MOD$region)

# Authority codes can appear as 1..9 as well; pad to match value labels ("01".."09").
REGCON_MOD$authority <- ifelse(is.na(REGCON_MOD$authority), NA,
                               ifelse(as.integer(REGCON_MOD$authority) < 10,
                                      sprintf("%02d", as.integer(REGCON_MOD$authority)),
                                      as.character(as.integer(REGCON_MOD$authority))))

# State codes: keep leading zero for 3 and 4 to match value labels ("03","04").
REGCON_MOD$state <- ifelse(is.na(REGCON_MOD$state), NA,
                           ifelse(as.integer(REGCON_MOD$state) < 10,
                                  sprintf("%02d", as.integer(REGCON_MOD$state)),
                                  as.character(as.integer(REGCON_MOD$state))))

#     Date variables
# ------------------------------------------------------------------------------

to_date <- function(x) {
    if (inherits(x, "Date")) return(x)
    if (is.numeric(x)) return(as.Date(x, origin = "1899-12-30"))
    as.Date(as.character(x), "%d/%m/%Y")
}

datenames <- c('dtregis',
               'dtpubli',
               'dtendval_new',        # MADE UP
               'dtstrwagecond',       # MADE UP
               'dtendwagecond',       # MADE UP
               'reassignprocdt',      # MADE UP
               'mod_optchg_endvaldt', # MADE UP
               'mod_dtendvaldt',      # MADE UP
               'mod_autoextdt_al',    # MADE UP
               'mod_denounce86dt_al', # MADE UP
               'mod_denounce86valdt_al', # MADE UP
               'mod_ultrarbitdt_al'   # MADE UP
)
REGCON_MOD[datenames] <- lapply(REGCON_MOD[datenames], to_date)

#     Factor variables
# ------------------------------------------------------------------------------
facnames <- c('modtype',               # MADE UP
              'authority',
              'nature',
              'state',
              'region',
              'mod_affvaltemp',        # MADE UP
              'autoextemp',
              'denounce86temp',
              'ultrarbittemp',
              'wupdttemp',
              'wguaranttemp',
              'reassignproc',          # MADE UP
              'mod_optchg_endvaltemp', # MADE UP
              'mod_dtendvaltemp',      # MADE UP
              'mod_autoexttemp_al',    # MADE UP
              'mod_denounce86temp_al', # MADE UP
              'mod_denounce86valtemp_al', # MADE UP
              'mod_ultrarbittemp_al',  # MADE UP
              'churl'                  # MADE UP
)
REGCON_MOD[facnames] <- lapply(REGCON_MOD[facnames], factor)
