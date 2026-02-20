# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 13 (PRONUNCIAMIENTOS DE TRIBUNALES):
#   ref, reassignproc, reassignprocdt
# ------------------------------------------------------------------------------
#     Rename variables
# ------------------------------------------------------------------------------

REGCON_TRI <- rename(REGCON_TRI,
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
    reassignproc   = "Reasignación de Trámite", # MADE UP
    reassignprocdt = "Fecha de Reasignación de Trámite", # MADE UP
    churl          = "Cambio de la URL de la Publicación por Autoridad laboral"
)
