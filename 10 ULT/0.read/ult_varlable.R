# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 10 (ACUERDOS DE AMPLIACIÓN DE ULTRA-ACTIVIDAD):
#   ref, contact, ultrasituation, reassignproc, reassignprocdt, mod_ultrasittemp, mod_ultrasitdt, mod_ultrauntiltemp, mod_ultrauntildt

# ------------------------------------------------------------------------------
#     Label variables
# ------------------------------------------------------------------------------

REGCON_ULT = apply_labels(REGCON_ULT,
    # Registry
    idca             = "Agreement identifier",
    codca            = "Agreement code",
    caname           = "Agreement name",
    nature           = "Nature of the agreement",
    authority        = "Labour Authority",
    ref              = "Reference / locator", # MADE UP
    region           = "Regional scope of the agreement",
    dtregis          = "Registration date",
    state            = "State of the procedure",
    dtpubli          = "Publication date",
    url_boe          = "Official gazette publication URL",

    # Ultra-activity info  ---- MADE UP variable names (not in 01 FIRM)
    contact          = "Contact emails and phone numbers (text)", # MADE UP
    ultrasituation   = "Ultra-activity situation / until date (text)", # MADE UP

    # Admin
    reassignproc     = "Reassignment of procedure (S/N)", # MADE UP
    reassignprocdt   = "Date when the procedure was reassigned", # MADE UP

    # Administrative modifications  ---- MADE UP variable names (not in 01 FIRM)
    mod_ultrasittemp   = "Modification: ultra-activity situation changed (S/N)", # MADE UP
    mod_ultrasitdt     = "Date of modification: ultra-activity situation", # MADE UP
    mod_ultrauntiltemp = "Modification: ultra-activity until-date changed (S/N)", # MADE UP
    mod_ultrauntildt   = "Date of modification: ultra-activity until-date", # MADE UP

    .source_file     = "file name where the observation comes from",
    year             = "year of the file"
)

# Set labels as attributes
regconvarlist<-labels(REGCON_ULT)[[2]]
attr(REGCON_ULT, "var.labels") <- regconvarlist
