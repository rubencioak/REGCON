# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 15 (CALENDARIOS LABORALES):
#   ref, observations

# ------------------------------------------------------------------------------
#     Label variables
# ------------------------------------------------------------------------------

REGCON_CAL = apply_labels(REGCON_CAL,
    idca           = "Agreement identifier",
    codca          = "Agreement code",
    caname         = "Agreement name",
    nature         = "Nature of the agreement",
    authority      = "Labour Authority",
    ref            = "Reference / locator", # MADE UP
    region         = "Regional scope of the agreement",
    dtregis        = "Registration date",
    state          = "State of the procedure",
    dtpubli        = "Publication date in the Official Bulletin",
    url_boe        = "Internet address (publication url)",
    observations   = "Observations / comments (free text)", # MADE UP
    reassignproc   = "Reassignment of procedure (Yes/No)",
    reassignprocdt = "Date when the procedure was reassigned",
    churl          = "Change of publication URL by labour authority (Yes/No)",
    .source_file   = "file name where the observation comes from",
    year           = "year of the file"
)

# Set labels as attributes
regconvarlist <- labels(REGCON_CAL)[[2]]
attr(REGCON_CAL, "var.labels") <- regconvarlist
