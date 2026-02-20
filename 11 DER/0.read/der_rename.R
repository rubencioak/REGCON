# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 11 (ACUERDOS DERIVADOS DE CONVENIO):
#   ref, contact, reassignproc, reassignprocdt

# ------------------------------------------------------------------------------
#     Rename variables
# ------------------------------------------------------------------------------

REGCON_DER <- rename(REGCON_DER,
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
    contact        = "Correos electrónicos de los interesados y teléfonos de contacto", # MADE UP
    reassignproc   = "Reasignación de Trámite", # MADE UP
    reassignprocdt = "Fecha de Reasignación de Trámite", # MADE UP
    churl          = "Cambio de la URL de la Publicación por Autoridad laboral"
)
