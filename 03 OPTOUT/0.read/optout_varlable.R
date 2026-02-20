# ------------------------------------------------------------------------------
#     Label variables
# ------------------------------------------------------------------------------

REGCON_OPTOUT = apply_labels(REGCON_OPTOUT,
    # Registry
    idca            = "Agreement identifier",
    codca           = "Agreement code",
    optoutname      = "Opt-out name",
    authority       = "Labour Authority",
    proctype        = "Procedure type",
    nature          = "Nature of the agreement",
    funcscope       = "Scope of the agreemnt",
    dtregis         = "Registration in the Ministry of Labour",
    state           = "State of the agreement",
    firmname        = "Firm name",
    firmid          = "Firm id",
    region          = "Regional scope of the agreement",
    optoutca        = "Agreements from which the firm opts out",
    optoutgroups    = "Groups affected by the opt-out agreement",
    optoutestab     = "Establishments affected by the opt-out agreement ",
    optouttype      = "Agreement or procedure of opt-out",
    coldis          = "Decision adopted amid a collective dismissal",
    firmownership   = "Property of the firm. Private, public or administration",
    publicowntemp   = "Public entity that owns the firm. National, Comunity or local",
    cnae4           = "Economic activity at 4 digit level",
    validityopt     = "Validity option of the opt-out agreement",
    dtstrval = "Start date validity of the agreement",
    dtendval = "End date validity of the agreement (negotiated)",
    represent = "Type of representation on behalf of workers",
    TU  = "Codes of unions participating of the negotiations",
    Oworkingday     = "Working conditions: Working day",
    Otimetable      = "Working conditions: Schedule and the distribution of the working time",
    Owagestruc      = "Working conditions: Remuneration system",
    Owage           = "Working conditions: Wage quantity",
    Oproductivity   = "Working conditions: Labour and performance system",
    Omobility       = "Working conditions: Overcome limits to functional mobility",
    OSS             = "Working conditions: Voluntary improvements of the Social Security protective actions",
    nworkersaff     = "Total number of workers affected",
    nworkersaffm    = "Number of male affected workers",
    nworkersaffw    = "Number of female affected workers",
    dtsign          = "Date of signature",
    chcod           = "Code change of the agreement",
    chcoddt         = "Date of Code change of the agreement",
    chdenom         = "Name change of agreement by labour authority",
    chdenomdt       = "Date of name change of agreement by labour authority",
    year = "year"
)

# Set labels as attributes

regconvarlist<-labels(REGCON_OPTOUT)[[2]]
attr(REGCON_OPTOUT, "var.labels") <- regconvarlist
