# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 9 (ACUERDOS PARCIALES):
#   valpartialtemp, ultraafftemp, ultrasituation, nworkers, nworkers_men, nworkers_women, dtstrwagecond, dtendwagecond, mod_valpartialtemp, mod_valpartialdt, mod_pervalpartialtemp, mod_pervalpartialdt, mod_ultrasittemp, mod_ultrasitdt, mod_ultrauntiltemp, mod_ultrauntildt, mod_ultrarbittemp, mod_ultrarbitdt

# ------------------------------------------------------------------------------
#     Label variables
# ------------------------------------------------------------------------------

REGCON_PAR = apply_labels(REGCON_PAR,
    # Registry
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

    # Partial agreement + ultra-activity
    valpartialtemp = "Partial agreement validity (text)", # MADE UP
    ultraafftemp   = "Affects the agreement ultra-activity (S/N)", # MADE UP
    ultrasituation = "Ultra-activity situation / until date (text)", # MADE UP
    ultrarbittemp  = "After ultra-activity ends, mandatory arbitration (S/N)",

    # Affected workers
    nworkers       = "Total number of affected workers", # MADE UP
    nworkers_men   = "Number of affected male workers", # MADE UP
    nworkers_women = "Number of affected female workers", # MADE UP

    # Wage conditions (Section 1)
    dtstrwagecond  = "Start date of wage conditions effects", # MADE UP
    dtendwagecond  = "End date of wage conditions effects", # MADE UP
    wvar           = "Wage variation agreed",
    wupdttemp      = "Contains wage update clause (guarantee salary clause)",
    wupdt_content  = "Content of the wage update clause",
    wguaranttemp   = "Possible effects of the 'wage guarantee' clause",

    # Working conditions (Section 2)
    working_weeklyhours    = "Weekly hours agreed per worker",
    working_weeklyminutes  = "Weekly minutes agreed per worker",
    working_yearlyhours    = "Yearly hours agreed per worker",
    holiday_nat            = "Vacation days (natural days)",
    holiday_lab            = "Vacation days (working days)",
    labdayweek             = "Working days per week",

    # Admin
    reassignproc    = "Reassignment of procedure (S/N)",
    reassignprocdt  = "Date when the procedure was reassigned",

    # Administrative modifications
    mod_valpartialtemp    = "Modification: partial agreement validity changed (S/N)", # MADE UP
    mod_valpartialdt      = "Date of modification: partial agreement validity", # MADE UP
    mod_pervalpartialtemp = "Modification: partial agreement validity period changed (S/N)", # MADE UP
    mod_pervalpartialdt   = "Date of modification: partial agreement validity period", # MADE UP
    mod_ultrasittemp      = "Modification: ultra-activity situation changed (S/N)", # MADE UP
    mod_ultrasitdt        = "Date of modification: ultra-activity situation", # MADE UP
    mod_ultrauntiltemp    = "Modification: ultra-activity until-date changed (S/N)", # MADE UP
    mod_ultrauntildt      = "Date of modification: ultra-activity until-date", # MADE UP
    mod_ultrarbittemp     = "Modification: arbitration after ultra-activity changed (S/N)", # MADE UP
    mod_ultrarbitdt       = "Date of modification: arbitration after ultra-activity", # MADE UP

    churl          = "Change of publication URL by labour authority (S/N)",
    .source_file   = "file name where the observation comes from",
    year           = "year of the file"
)

# Set labels as attributes
regconvarlist<-labels(REGCON_PAR)[[2]]
attr(REGCON_PAR, "var.labels") <- regconvarlist
