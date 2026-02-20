# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 16 (COMUNICACIONES DE OFICIO):
#   ref

# ------------------------------------------------------------------------------
#     Label variables
# ------------------------------------------------------------------------------

REGCON_OFI = apply_labels(REGCON_OFI,
    idca           = "Agreement identifier",
    codca          = "Agreement code",
    caname         = "Agreement name",
    nature         = "Nature of the agreement",
    authority      = "Labour Authority",
    ref            = "Reference / locator", # MADE UP
    region         = "Regional scope of the agreement",
    dtregis        = "Registration date",
    state          = "State of the procedure",
    reassignproc   = "Reassignment of procedure (Yes/No)",
    reassignprocdt = "Date when the procedure was reassigned",
    .source_file   = "file name where the observation comes from",
    year           = "year of the file"
)

# Set labels as attributes
regconvarlist <- labels(REGCON_OFI)[[2]]
attr(REGCON_OFI, "var.labels") <- regconvarlist
