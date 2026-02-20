# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 15 (CALENDARIOS LABORALES):
#   ref, observations

# ------------------------------------------------------------------------------
#     Rename variables
# ------------------------------------------------------------------------------

REGCON_CAL <- rename(REGCON_CAL,
    idca           = "Identificador del Acuerdo",
    codca          = "Código de Acuerdo",
    caname         = "Denominación de Convenio",
    nature         = "Naturaleza del Convenio",
    authority      = "Autoridad Laboral",
    ref            = "Localizador", # MADE UP
    region         = "Ámbito Territorial",
    dtregis        = "Fecha de Inscripción",
    state          = "Estado del Trámite",
    dtpubli        = "Fecha de Publicación",
    url_boe        = "URL Boletín Publicación",
    observations   = "Observaciones", # MADE UP
    reassignproc   = "Reasignación de Trámite",
    reassignprocdt = "Fecha de Reasignación de Trámite",
    churl          = "Cambio de la URL de la Publicación por Autoridad laboral"
)
