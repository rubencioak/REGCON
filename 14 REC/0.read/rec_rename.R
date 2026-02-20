# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 14 (RECURSOS VÍA ADMINISTRATIVA):
#   ref, observations, reassignproc, reassignprocdt, ref_rec

# ------------------------------------------------------------------------------
#     Rename variables
# ------------------------------------------------------------------------------

REGCON_REC <- rename(REGCON_REC,
    idca           = "Identificador del Acuerdo",
    codca          = "Código de Acuerdo",
    caname         = "Denominación de Convenio",
    nature         = "Naturaleza del Convenio",
    authority      = "Autoridad Laboral",
    ref            = "Localizador", # MADE UP
    region         = "Ámbito Territorial",
    dtregis        = "Fecha de Inscripción",
    state          = "Estado del Trámite",
    observations   = "Observaciones", # MADE UP
    reassignproc   = "Reasignación de Trámite", # MADE UP
    reassignprocdt = "Fecha de Reasignación de Trámite", # MADE UP
    ref_rec        = "Localizador del trámite recurrido" # MADE UP
)
