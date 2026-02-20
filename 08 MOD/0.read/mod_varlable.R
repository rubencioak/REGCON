# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 8 (MODIFICACIONES):
#   modtype, contact, mod_affvaltemp, dtendval_new, nworkers, nworkers_men, nworkers_women, dtstrwagecond, dtendwagecond, reassignproc, reassignprocdt, mod_optchg_endvaltemp, mod_optchg_endvaldt, mod_dtendvaltemp, mod_dtendvaldt, mod_autoexttemp_al, mod_autoextdt_al, mod_denounce86temp_al, mod_denounce86dt_al, mod_denounce86valtemp_al, mod_denounce86valdt_al, mod_ultrarbittemp_al, mod_ultrarbitdt_al, churl

# ------------------------------------------------------------------------------
#     Label variables
# ------------------------------------------------------------------------------

REGCON_MOD = apply_labels(REGCON_MOD,
    # Registry
    modtype        = "Type of modification", # MADE UP
    idca           = "Agreement identifier",
    codca          = "Agreement code",
    caname         = "Agreement name",
    nature         = "Nature of the agreement",
    authority      = "Labour Authority",
    ref            = "Reference / locator",
    region         = "Regional scope of the agreement",
    dtregis        = "Registration date",
    state          = "State of the procedure",
    dtpubli        = "Publication date",
    url_boe        = "Official gazette publication URL",
    contact        = "Emails/phones of interested parties", # MADE UP

    # Modification summary
    mod_affvaltemp = "The modification affects the agreement validity period (S/N)", # MADE UP
    dtendval_new   = "New end date of agreement validity (if affected)", # MADE UP

    # Clauses (from agreement)
    autoextemp     = "Automatic extension/denunciation clause (N=extension, S=denunciation)",
    denounce86temp = "Effects of denunciation different from art. 86 ET (S/N)",
    denounce86val  = "Option for denunciation effects different from art. 86 ET (text)",
    ultrarbittemp  = "After ultra-activity ends, mandatory arbitration (S/N)",

    # Affected workers
    nworkers       = "Total number of affected workers", # MADE UP
    nworkers_men   = "Number of affected male workers", # MADE UP
    nworkers_women = "Number of affected female workers", # MADE UP

    # Wage conditions (modification sheet)
    dtstrwagecond  = "Start date of wage conditions effects", # MADE UP
    dtendwagecond  = "End date of wage conditions effects", # MADE UP
    wvar           = "Wage variation agreed",
    wupdttemp      = "Contains wage update clause (guarantee salary clause)",
    wupdt_content  = "Content of the wage update clause",
    wguaranttemp   = "Possible effects of the 'wage guarantee' clause",

    # Working conditions
    working_weeklyhours    = "Weekly hours agreed per worker",
    working_weeklyminutes  = "Weekly minutes agreed per worker",
    working_yearlyhours    = "Yearly hours agreed per worker",
    holiday_nat            = "Vacation days (natural days)",
    holiday_lab            = "Vacation days (working days)",
    labdayweek             = "Working days per week",

    # Admin
    reassignproc     = "Reassignment of procedure (S/N)", # MADE UP
    reassignprocdt   = "Date when the procedure was reassigned", # MADE UP

    # Specific changes recorded by labour authority
    mod_optchg_endvaltemp    = "Authority change: option to change agreement end-date (S/N)", # MADE UP
    mod_optchg_endvaldt      = "Date of authority change: option to change agreement end-date", # MADE UP
    mod_dtendvaltemp         = "Authority change: agreement end-date (S/N)", # MADE UP
    mod_dtendvaldt           = "Date of authority change: agreement end-date", # MADE UP
    mod_autoexttemp_al       = "Authority change: automatic extension/denunciation clause (S/N)", # MADE UP
    mod_autoextdt_al         = "Date of authority change: automatic extension/denunciation clause", # MADE UP
    mod_denounce86temp_al    = "Authority change: whether agreement foresees denunciation effects (S/N)", # MADE UP
    mod_denounce86dt_al      = "Date of authority change: denunciation effects foreseen", # MADE UP
    mod_denounce86valtemp_al = "Authority change: denunciation-effects options (S/N)", # MADE UP
    mod_denounce86valdt_al   = "Date of authority change: denunciation-effects options", # MADE UP
    mod_ultrarbittemp_al     = "Authority change: mandatory arbitration after ultra-activity (S/N)", # MADE UP
    mod_ultrarbitdt_al       = "Date of authority change: mandatory arbitration after ultra-activity", # MADE UP

    churl            = "Change of publication URL by labour authority (S/N)", # MADE UP
    .source_file     = "file name where the observation comes from",
    year             = "year of the file"
)

# Set labels as attributes
regconvarlist<-labels(REGCON_MOD)[[2]]
attr(REGCON_MOD, "var.labels") <- regconvarlist
