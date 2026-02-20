# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 13 (PRONUNCIAMIENTOS DE TRIBUNALES):
#   ref, reassignproc, reassignprocdt
# ------------------------------------------------------------------------------
#     Label variables
# ------------------------------------------------------------------------------

REGCON_TRI = apply_labels(REGCON_TRI,
    # Registry
    idca           = "Agreement identifier",
    codca          = "Agreement code",
    caname         = "Agreement name",
    nature         = "Nature of the agreement",
    authority      = "Labour Authority",
    ref            = "Reference / locator", # MADE UP
    region         = "Regional scope of the agreement",
    dtregis        = "Registration date",
    state          = "State of the procedure",
    dtpubli        = "Publication date",
    url_boe        = "Official gazette publication URL",
    reassignproc   = "Reassignment of procedure", # MADE UP
    reassignprocdt = "Date when the procedure was reassigned", # MADE UP
    churl          = "Publication URL changed by labour authority (S/N)",
    .source_file   = "file name where the observation comes from",
    year           = "year of the file"
)

# Set labels as attributes
regconvarlist <- labels(REGCON_TRI)[[2]]
attr(REGCON_TRI, "var.labels") <- regconvarlist