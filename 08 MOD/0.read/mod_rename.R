# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 8 (MODIFICACIONES):
#   modtype, contact, mod_affvaltemp, dtendval_new, nworkers, nworkers_men, nworkers_women, dtstrwagecond, dtendwagecond, reassignproc, reassignprocdt, mod_optchg_endvaltemp, mod_optchg_endvaldt, mod_dtendvaltemp, mod_dtendvaldt, mod_autoexttemp_al, mod_autoextdt_al, mod_denounce86temp_al, mod_denounce86dt_al, mod_denounce86valtemp_al, mod_denounce86valdt_al, mod_ultrarbittemp_al, mod_ultrarbitdt_al, churl

# ------------------------------------------------------------------------------
#     Rename variables
# ------------------------------------------------------------------------------

REGCON_MOD<- rename(REGCON_MOD,
    # Registry
    modtype                 = "Tipo Modificación", # MADE UP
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

    # Contact  ---- MADE UP variable name (not in 01 FIRM)
    contact                 = "Correos electrónicos de los interesados y teléfonos de contacto", # MADE UP

    # Modification blocks  ---- MADE UP variable names (not in 01 FIRM)
    mod_affvaltemp          = "La modificación afecta a la vigencia del convenio", # MADE UP
    dtendval_new            = "Nueva Fecha  Fin de Vigencia del Convenio", # MADE UP

    # Clauses from the agreement (names exist in 01 FIRM)
    autoextemp              = "Cláusula de prórroga/denuncia automática\r\r\n(N=prórroga automática, S=denuncia automática)",
    denounce86temp          = "Efectos de la denuncia diferentes al art. 86 E.T.",
    denounce86val           = "Opción de Efectos de la denuncia diferentes al art. 86 E.T.",
    ultrarbittemp           = "Finalizada ultraactividad, sometimiento a arbitraje obligatorio",

    # Affected workers  ---- MADE UP variable names (not in 01 FIRM)
    nworkers                = "Total número de trabajadores afectados", # MADE UP
    nworkers_men            = "Número de trabajadores afectados", # MADE UP
    nworkers_women          = "Número de trabajadoras afectadas", # MADE UP

    # Wage conditions (Modification sheet numbering)  ---- MADE UP variable names (not in 01 FIRM)
    dtstrwagecond           = "1.1 Período de efectos económicos de las condiciones salariales Desde", # MADE UP
    dtendwagecond           = "1.1 Período de efectos económicos de las condiciones salariales Hasta", # MADE UP
    wvar                    = "1.2 Variación Salarial Pactado",
    wupdttemp               = "1.3 Contiene Cláusula de revisión por garantía salarial",
    wupdt_content           = "1.3.1 Contenido de la cláusula",
    wguaranttemp            = "1.3.2 Posibles efectos de la cláusula de \"Garantía Salarial\"",

    # Working conditions (names exist in 01 FIRM)
    working_weeklyhours     = "2.1 Horas por semana pactadas por trabajador/a",
    working_weeklyminutes   = "2.1 Minutos por semanapactadas por trabajador/a",
    working_yearlyhours     = "2.1 Horas al año pactadas por trabajador/a",
    holiday_nat             = "2.2 Días Naturaleza de vacaciones pactada",
    holiday_lab             = "2.2 Días Laborales de vacaciones pactada",
    labdayweek              = "2.2 Días laborales por semana",

    # Admin  ---- MADE UP variable names (not in 01 FIRM)
    reassignproc            = "Reasignación de Trámite", # MADE UP
    reassignprocdt          = "Fecha de Reasignación de Trámite", # MADE UP

    # Specific changes recorded by labour authority  ---- MADE UP variable names (not in 01 FIRM)
    mod_optchg_endvaltemp   = "Modificación de la opción de cambio de fecha de fin de vigencia del Convenio", # MADE UP
    mod_optchg_endvaldt     = "Fecha Modificación de la opción de cambio de fecha de fin de vigencia del Convenio", # MADE UP
    mod_dtendvaltemp        = "Modificación de la fecha de fin de vigencia del Convenio", # MADE UP
    mod_dtendvaldt          = "Fecha Modificación de la fecha de fin de vigencia del Convenio", # MADE UP
    mod_autoexttemp_al      = "Modificación de la cláusula Prórroga/Denuncia automática del convenio por Autoridad laboral", # MADE UP
    mod_autoextdt_al        = "Fecha de la Modificación de la cláusula Prórroga/Denuncia automática del convenio por Autoridad laboral", # MADE UP
    mod_denounce86temp_al   = "Modificación sobre si el convenio prevé efectos de la denuncia por Autoridad laboral", # MADE UP
    mod_denounce86dt_al     = "Fecha de la Modificación sobre si el convenio prevé efectos de la denuncia por Autoridad laboral", # MADE UP
    mod_denounce86valtemp_al= "Modificación de las opciones de los efectos que prevé la denuncia por Autoridad laboral", # MADE UP
    mod_denounce86valdt_al  = "Fecha de la Modificación de las opciones de los efectos que prevé la denuncia por Autoridad laboral", # MADE UP
    mod_ultrarbittemp_al    = "Modificación sobre si las partes se someterán a un arbitraje obligatorio por Autoridad laboral", # MADE UP
    mod_ultrarbitdt_al      = "Fecha de la Modificación sobre si las partes se someterán a un arbitraje obligatorio por Autoridad laboral", # MADE UP

    # URL change flag
    churl                   = "Cambio de la URL de la Publicación por Autoridad laboral" # MADE UP (not in 01 FIRM)
)
