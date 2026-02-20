# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 16 (COMUNICACIONES DE OFICIO):
#   ref

# ------------------------------------------------------------------------------
#     Rename variables
# ------------------------------------------------------------------------------

REGCON_OFI <- rename(REGCON_OFI,
    idca           = "Identificador del Acuerdo",
    codca          = "Código de Acuerdo",
    caname         = "Denominación de Convenio",
    nature         = "Naturaleza del Convenio",
    authority      = "Autoridad Laboral",
    ref            = "Localizador", # MADE UP
    region         = "Ámbito Territorial",
    dtregis        = "Fecha de Inscripción",
    state          = "Estado del Trámite",
    reassignproc   = "Reasignación de Trámite",
    reassignprocdt = "Fecha de Reasignación de Trámite"
)
