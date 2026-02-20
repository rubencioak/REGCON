# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 14 (RECURSOS VÍA ADMINISTRATIVA):
#   ref, observations, reassignproc, reassignprocdt, ref_rec

# ------------------------------------------------------------------------------
#     Label variables
# ------------------------------------------------------------------------------

REGCON_REC = apply_labels(REGCON_REC,
    idca           = "Agreement identifier",
    codca          = "Agreement code",
    caname         = "Agreement name",
    nature         = "Nature of the agreement",
    authority      = "Labour Authority",
    ref            = "Reference / locator", # MADE UP
    region         = "Regional scope of the agreement",
    dtregis        = "Registration date",
    state          = "State of the procedure",
    observations   = "Observations / comments (free text)", # MADE UP
    reassignproc   = "Reassignment of procedure (S/N)", # MADE UP
    reassignprocdt = "Date when the procedure was reassigned", # MADE UP
    ref_rec        = "Locator of the appealed procedure", # MADE UP
    .source_file   = "file name where the observation comes from",
    year           = "year of the file"
)

# Set labels as attributes
regconvarlist <- labels(REGCON_REC)[[2]]
attr(REGCON_REC, "var.labels") <- regconvarlist
