# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 5 (DENUNCIA):
#   dentype, dtpresent, contact, othertu_den, emorg_den

# ------------------------------------------------------------------------------
#     Label variables
# ------------------------------------------------------------------------------

REGCON_DEN = apply_labels(REGCON_DEN,
    # Registry
    nottype       = "Type of denunciation", # MADE UP
    idca          = "Agreement identifier",
    codca         = "Agreement code",
    caname        = "Agreement name",
    nature        = "Nature of the agreement",
    authority     = "Labour Authority",
    ref           = "reference",
    region        = "Regional scope of the agreement",
    dtpresent     = "Submission date (presentation)", # MADE UP
    dtregis       = "Registration in the Ministry of Labour",
    state         = "State of the procedure",
    contact       = "Emails/phone of the party/parties who submit the denunciation", # MADE UP
    legparty      = "Legitimate party that starts the procedure.",
    represent     = "Type of representation on behalf of workers",
    TU            = "Codes of unions participating of the negotiations",
    reassignproc  = "Reassignment of procedure",
    reassignprocdt= "Date when the procedure was reassigned",
    compduedt     = "Notice period / communication deadline of the denunciation",
    othertu_not   = "Other trade unions presenting the denunciation (text)", # MADE UP
    emorg_not     = "Employer organisations presenting the denunciation (text)", # MADE UP
    .source_file  = "file name where the observation comes from",
    year          = "year of the file"
)

# Set labels as attributes
regconvarlist<-labels(REGCON_DEN)[[2]]
attr(REGCON_DEN, "var.labels") <- regconvarlist
