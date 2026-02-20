# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 5 (DENUNCIA):
#   dentype, dtpresent, contact, othertu_den, emorg_den

# ------------------------------------------------------------------------------
#     Rename variables
# ------------------------------------------------------------------------------

REGCON_DEN<- rename(REGCON_DEN,
    nottype       = "Tipo de Denuncia", # MADE UP
    idca          = "Identificador del Acuerdo",
    codca         = "Código de Acuerdo",
    caname        = "Denominación de Convenio",
    nature        = "Naturaleza del Convenio",
    authority     = "Autoridad Laboral",
    ref           = "Localizador",
    region        = "Ámbito Territorial",
    dtpresent     = "Fecha de Presentación", # MADE UP
    dtregis       = "Fecha de Inscripción",
    state         = "Estado del Trámite",
    contact       = "Correos electrónicos de la parte o partes que presentan la Denuncia o Denuncia y Promoción de Negociación y teléfono de contacto", # MADE UP
    legparty      = "Parte legitimada que presenta la Denuncia o Denuncia y Promoción de Negociación",
    represent     = "Representación de los Trabajadores",
    TU            = "Organizaciones Sindicales",
    reassignproc  = "Reasignación de Trámite",
    reassignprocdt= "Fecha de Reasignación de Trámite",
    compduedt     = "Plazo de Comunicación de la Denuncia",
    othertu_not   = "Otros Sindicatos Presentan Denuncia", # MADE UP,
    emorg_not     = "Organizaciones empresariales presentan Denuncia", # MADE UP,
)
