# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 6 (GARANTÍAS Y REVISIONES SALARIALES):
#   guar_year, dtstr_guar, dtend_guar, guar_wvar_origin, dtguar_retro, guar_wvar_revised,
#   nworkers, nworkers_men, nworkers_women, wyear, dtstrwagecond, dtendwagecond

# ------------------------------------------------------------------------------
#     Label variables
# ------------------------------------------------------------------------------

REGCON_GAR = apply_labels(REGCON_GAR,
    # Registry
    proctype        = "Type of procedure",
    idca            = "Agreement identifier",
    codca           = "Agreement code",
    caname          = "Agreement name",
    nature          = "Nature of the agreement",
    authority       = "Labour Authority",
    ref             = "Reference / locator",
    region          = "Regional scope of the agreement",
    dtregis         = "Registration date",
    state           = "State of the procedure",
    dtpubli         = "Publication date",
    url_boe         = "Official gazette publication URL",

    # Guarantee block (Garantía)  ---- MADE UP variable names (not in 01 FIRM)
    guar_year        = "Year of validity (guarantee/prórroga) (Garantía)", # MADE UP
    dtstr_guar       = "Start of economic effects period (Garantía)", # MADE UP
    dtend_guar       = "End of economic effects period (Garantía)", # MADE UP
    guar_wvar_origin = "Wage variation originally agreed (Garantía)", # MADE UP
    dtguar_retro     = "Economic effects date (retroactive cases) (Garantía)", # MADE UP
    guar_wvar_revised= "Revised wage variation (Garantía)", # MADE UP

    # Affected workers  ---- MADE UP variable names (not in 01 FIRM)
    nworkers         = "Total number of affected workers", # MADE UP
    nworkers_men     = "Number of affected male workers", # MADE UP
    nworkers_women   = "Number of affected female workers", # MADE UP

    # Wage-year block (Section 3)  ---- partly MADE UP variable names (not in 01 FIRM)
    wyear            = "Wage year (convenio year) (Section 3)", # MADE UP
    dtstrwagecond    = "Start date of wage conditions effects (Section 3)", # MADE UP
    dtendwagecond    = "End date of wage conditions effects (Section 3)", # MADE UP
    wvar             = "Wage variation agreed (Section 3)",
    wupdttemp        = "Contains wage update clause (guarantee salary clause)",
    wupdt_content    = "Content of the wage update clause",
    wguaranttemp     = "Possible effects of the 'wage guarantee' clause",
    condrevistemp    = "Effects/conditions for the revision according to the agreement",
    w_update_startretrodate    = "Economic effects date for retroactive effects",
    w_update_startnoretrodate  = "Economic effects date for non-retroactive effects",
    wupdtcpitemp     = "The clause depends on the Consumer Price Index (CPI/IPC)",
    cpivalact        = "CPI variation threshold that activates the clause (in %)",
    date_cpi_activ   = "CPI reference date (activation period)",
    date_cpi_activ_base = "CPI reference base date",
    reg_scope_cpitemp    = "Geographical scope of the CPI used",
    reg_scope_cpi_others = "Description when CPI scope is 'Other'",

    # Working conditions (Section 4)
    working_weeklyhours    = "Weekly hours agreed per worker",
    working_weeklyminutes  = "Weekly minutes agreed per worker",
    working_yearlyhours    = "Yearly hours agreed per worker",
    holiday_nat            = "Vacation days (natural days)",
    holiday_lab            = "Vacation days (working days)",
    labdayweek             = "Working days per week",
    makeupdays             = "Bridges / non-recoverable days are agreed",
    nomakeupbankho         = "Non-recoverable bridges (days)",
    nomakeupother          = "Other non-recoverable days",

    # Admin
    reassignproc     = "Reassignment of procedure",
    reassignprocdt   = "Date when the procedure was reassigned",
    churl            = "Change of publication URL by labour authority",
    .source_file     = "file name where the observation comes from",
    year             = "year of the file"
)

# Set labels as attributes
regconvarlist<-labels(REGCON_GAR)[[2]]
attr(REGCON_GAR, "var.labels") <- regconvarlist
