# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 9 (ACUERDOS PARCIALES):
#   valpartialtemp, ultraafftemp, ultrasituation, nworkers, nworkers_men, nworkers_women, dtstrwagecond, dtendwagecond, mod_valpartialtemp, mod_valpartialdt, mod_pervalpartialtemp, mod_pervalpartialdt, mod_ultrasittemp, mod_ultrasitdt, mod_ultrauntiltemp, mod_ultrauntildt, mod_ultrarbittemp, mod_ultrarbitdt

# ------------------------------------------------------------------------------
#     Rename variables
# ------------------------------------------------------------------------------

REGCON_PAR<- rename(REGCON_PAR,
    # Registry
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

    # Partial agreement validity + ultra-activity  ---- MADE UP variable names (not in 01 FIRM)
    valpartialtemp          = "Vigencia acuerdo Parcial", # MADE UP
    ultraafftemp            = "Afecta a la ultraactividad del Convenio", # MADE UP
    ultrasituation          = "Situación de ultraactividad del Convenio", # MADE UP
    ultrarbittemp           = "Finalizada ultraactividad, sometimiento a arbitraje obligatorio",

    # Affected workers  ---- MADE UP variable names (not in 01 FIRM)
    nworkers                = "Total número de trabajadores afectados", # MADE UP
    nworkers_men            = "Número de trabajadores afectados", # MADE UP
    nworkers_women          = "Número de trabajadoras afectadas", # MADE UP

    # Wage conditions (Section 1)  ---- partly MADE UP variable names (not in 01 FIRM)
    dtstrwagecond           = "1.1 Período de efectos económicos de las condiciones salariales Desde", # MADE UP
    dtendwagecond           = "1.1 Período de efectos económicos de las condiciones salariales Hasta", # MADE UP
    wvar                    = "1.2 Variación Salarial Pactado",
    wupdttemp               = "1.3 Contiene Cláusula de revisión por garantía salarial",
    wupdt_content           = "1.3.1 Contenido de la cláusula",
    wguaranttemp            = "1.3.2 Posibles efectos de la cláusula de \"Garantía Salarial\"",

    # Working conditions (Section 2)  ---- variable names exist in 01 FIRM
    working_weeklyhours     = "2.1 Horas por semana pactadas por trabajador/a",
    working_weeklyminutes   = "2.1 Minutos por semanapactadas por trabajador/a",
    working_yearlyhours     = "2.1 Horas al año pactadas por trabajador/a",
    holiday_nat             = "2.2 Días Naturaleza de vacaciones pactada",
    holiday_lab             = "2.2 Días Laborales de vacaciones pactada",
    labdayweek              = "2.2 Días laborales por semana",

    # Admin
    reassignproc            = "Reasignación de Trámite",
    reassignprocdt          = "Fecha de Reasignación de Trámite",

    # Administrative modifications  ---- MADE UP variable names (not in 01 FIRM)
    mod_valpartialtemp      = "Modifica la Vigencia Parcial del Convenio", # MADE UP
    mod_valpartialdt        = "Fecha de Modificación de la Vigencia Parcial del Convenio", # MADE UP
    mod_pervalpartialtemp   = "Modifica el período de la vigenciaParcial del Convenio", # MADE UP
    mod_pervalpartialdt     = "Fecha de Modificación del período de la vigenciaParcial del Convenio", # MADE UP
    mod_ultrasittemp        = "Modifica la situación de ultraactividad del Convenio", # MADE UP
    mod_ultrasitdt          = "Fecha de Modificación de la situación de ultraactividad del Convenio", # MADE UP
    mod_ultrauntiltemp      = "Modifica la fecha hasta para la situación de ultraactividad del Convenio", # MADE UP
    mod_ultrauntildt        = "Fecha de Modificación de la fecha hasta para la situación de ultraactividad del Convenio", # MADE UP
    mod_ultrarbittemp       = "Modifica si las partes se someterán a arbitraje", # MADE UP
    mod_ultrarbitdt         = "Fecha de Modificación sobre si las partes se someterán a arbitraje", # MADE UP

    # URL change flag
    churl                   = "Cambio de la URL de la Publicación por Autoridad laboral"
)
