# ------------------------------------------------------------------------------
#     Label variables
# ------------------------------------------------------------------------------

REGCON_PROM = apply_labels(REGCON_PROM,
    # Registry
    promtype       = "Type of promotion of negotiations",
    idprom         = "promotion of negotiation identifier",
    idca           = "Agreement identifier",
    codca          = "Agreement code",
    caname         = "Agreement name",
    nature         = "Nature of the agreement",
    authority      = "Labour Authority",
    ref            = "reference",
    region         = "Regional scope of the agreement",
    dtregis        = "Registration in the Ministry of Labour",
    state          = "State of the agreement",
    firmsectorname = "Firm or sector name for which the negotiations are promoted",
    legparty       = "Legitimate party that starts the procedure.",
    represent      = "Type of representation on behalf of workers",
    TU             = "Codes of unions participating of the negotiations",
    reassignproc   = "Reassignment of procedure",
    reassignprocdt = "Date when the procedure was reassigned",
    .source_file   = "file name where the observation comes from",
    year           = "year of the file"
)

# Set labels as attributes
regconvarlist<-labels(REGCON_PROM)[[2]]
attr(REGCON_PROM, "var.labels") <- regconvarlist
