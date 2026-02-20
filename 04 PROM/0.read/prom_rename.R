# ------------------------------------------------------------------------------
#     Rename variables
# ------------------------------------------------------------------------------

REGCON_PROM<- rename(REGCON_PROM,
    # Registry
    promtype        = "Tipo de Promoción de Negociación (Con antecedentes, Sin Antecedentes)",
    idprom          = "Identificador de la Promoción de Negociación",
    idca            = "Identificador del Acuerdo",
    codca           = "Código de Acuerdo",
    caname          = "Denominación de Convenio",
    nature          = "Naturaleza del Convenio",
    authority       = "Autoridad Laboral",
    ref             = "Localizador",
    region          = "Ámbito Territorial",
    dtregis         = "Fecha de Inscripción",
    state           = "Estado del Trámite",
    firmsectorname  = "Nombre de la Empresa o Sector para el que se promueve la promoción de negociación",
    legparty        = "Parte legitimada que presenta la Denuncia o Denuncia y Promoción de Negociación",
    represent       = "Representación de los Trabajadores",
    TU              = "Organizaciones Sindicales",
    reassignproc    = "Reasignación de Trámite",
    reassignprocdt  = "Fecha de Reasignación de Trámite",
)
