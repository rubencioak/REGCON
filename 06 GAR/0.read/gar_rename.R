# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 6 (GARANTÍAS Y REVISIONES SALARIALES):
#   guar_year, dtstr_guar, dtend_guar, guar_wvar_origin, dtguar_retro, guar_wvar_revised,
#   nworkers, nworkers_men, nworkers_women, wyear, dtstrwagecond, dtendwagecond

# ------------------------------------------------------------------------------
#     Rename variables
# ------------------------------------------------------------------------------

REGCON_GAR<- rename(REGCON_GAR,
    # Registry
    proctype                = "Tipo de Trámite",
    idca                    = "Identificador del Acuerdo",
    codca                   = "Código de Acuerdo",
    caname                  = "Denominación de Convenio",
    nature                  = "Naturaleza del Convenio",
    authority               = "Autoridad Laboral",
    ref                     = "Localizador",
    region                  = "Ámbito Territorial",
    dtregis                 = "Fecha de Inscripción",
    state                   = "Estado del Trámite",
    dtpubli                 = "Fecha de Publicación",
    url_boe                 = "URL Boletín Publicación",

    # Guarantee / revision block (Garantía)  ---- MADE UP variable names (not in 01 FIRM)
    guar_year               = "Año de vigencia del Convenio o Prórroga (Garantía)", # MADE UP
    dtstr_guar              = "Fecha Desde del Período de los efectos económicos de condiciones salariales (Garantía)", # MADE UP
    dtend_guar              = "Fecha Hasta del Período de los efectos económicos de condiciones salariales (Garantía)", # MADE UP
    guar_wvar_origin        = "Valor de la variación salarial pactado en origen (Garantía)", # MADE UP
    dtguar_retro            = "Fechas de efectos económicos de la revisión en caso retroactivo (Garantía)", # MADE UP
    guar_wvar_revised       = "Valor de la variación salarial Revisado (Garantía)", # MADE UP

    # Affected workers  ---- MADE UP variable names (not in 01 FIRM)
    nworkers                = "Total número de trabajadores afectados", # MADE UP
    nworkers_men            = "Número de trabajadores afectados", # MADE UP
    nworkers_women          = "Número de trabajadoras afectadas", # MADE UP

    # Wage-year block (Section 3)  ---- partly MADE UP variable names (not in 01 FIRM)
    nyears                  = "Año de Vigencia del Convenio", # MADE UP
    dtstrwagecond           = "3.1 Período de efectos económicos de las condiciones salariales Desde", # MADE UP
    dtendwagecond           = "3.1 Período de efectos económicos de las condiciones salariales Hasta", # MADE UP
    wvar                    = "3.2 Variación Salarial Pactado",
    wupdttemp               = "3.3 Contiene Cláusula de revisión por garantía salarial",
    wupdt_content           = "3.3.1 Contenido de la cláusula",
    wguaranttemp            = "3.3.2 Posibles efectos de la cláusula de \"Garantía Salarial\"",
    condrevistemp           = "3.3.2 Efectos y condiciones establecidos para la revisión en función de lo pactado",
    w_update_startretrodate = "3.3.2 Fecha de efectos económicos para los efectos retroactivos",
    w_update_startnoretrodate= "3.3.2 Fecha de efectos económicos para los efectos no retroactivos",
    wupdtcpitemp            = "3.3.2 Se ha depender del Índice de Precios de Consumo",
    cpivalact               = "3.3.2 Valor de la variación del IPC a partir del cuál se activa la cláusula (en %)",
    date_cpi_activ          = "3.3.2 Período de referencia del IPC",
    date_cpi_activ_base     = "3.3.2 Período de referencia del IPC sobre",
    reg_scope_cpitemp       = "3.3.2 Ámbito Geográfico sobre el que afecta al IPC",
    reg_scope_cpi_others    = "3.3.2 Descripción del Ámbito Geográfico cuando afecta a Otros",

    # Working conditions (Section 4)  ---- variable names exist in 01 FIRM
    working_weeklyhours     = "4.1 Horas por semana pactadas por trabajador/a",
    working_weeklyminutes   = "4.1 Minutos por semanapactadas por trabajador/a",
    working_yearlyhours     = "4.1 Horas al año pactadas por trabajador/a",
    holiday_nat             = "4.2 Días Naturaleza de vacaciones pactada",
    holiday_lab             = "4.2 Días Laborales de vacaciones pactada",
    labdayweek              = "4.2 Días laborales por semana",
    makeupdays              = "4.3 Se pactan puentes o días no recuperables",
    nomakeupbankho          = "4.3 Puentes no recuperables (días)",
    nomakeupother           = "4.3 Otros días no recuperables (días)",

    # Admin
    reassignproc            = "Reasignación de Trámite",
    reassignprocdt          = "Fecha de Reasignación de Trámite",
    churl                   = "Cambio de la URL de la Publicación por Autoridad laboral"
)
