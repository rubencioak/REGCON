# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 10 (ACUERDOS DE AMPLIACIÓN DE ULTRA-ACTIVIDAD):
#   ref, contact, ultrasituation, reassignproc, reassignprocdt, mod_ultrasittemp, mod_ultrasitdt, mod_ultrauntiltemp, mod_ultrauntildt

# ------------------------------------------------------------------------------
#     Rename variables
# ------------------------------------------------------------------------------

REGCON_ULT<- rename(REGCON_ULT,
    # Registry
    idca               = "Identificador del Acuerdo",
    codca              = "Código de Acuerdo",
    caname             = "Denominación de Convenio",
    nature             = "Naturaleza del Convenio",
    authority          = "Autoridad Laboral",
    ref                = "Localizador",
    region             = "Ámbito Territorial",
    dtregis            = "Fecha de Inscripción",
    state              = "Estado del Trámite",
    dtpubli            = "Fecha de Publicación",
    url_boe            = "URL Boletín Publicación",
    contact            = "Correos electrónicos de los interesados y teléfonos de contacto",
    ultrasituation     = "Situación de ultraactividad del Convenio",
    reassignproc       = "Reasignación de Trámite",
    reassignprocdt     = "Fecha de Reasignación de Trámite",
    mod_ultrasittemp   = "Modificación de la situación del Ultraactividad",
    mod_ultrasitdt     = "Fecha de Modificación de la situación del Ultraactividad",
    mod_ultrauntiltemp = "Modificación de la fecha final de Uultraactividad",
    mod_ultrauntildt   = "Fecha de Modificación de la fecha final de Uultraactividad",
)
