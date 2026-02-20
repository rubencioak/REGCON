# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 8 (MODIFICACIONES):
#   modtype, contact, mod_affvaltemp, dtendval_new, nworkers, nworkers_men, nworkers_women, dtstrwagecond, dtendwagecond, reassignproc, reassignprocdt, mod_optchg_endvaltemp, mod_optchg_endvaldt, mod_dtendvaltemp, mod_dtendvaldt, mod_autoexttemp_al, mod_autoextdt_al, mod_denounce86temp_al, mod_denounce86dt_al, mod_denounce86valtemp_al, mod_denounce86valdt_al, mod_ultrarbittemp_al, mod_ultrarbitdt_al, churl

# ------------------------------------------------------------------------------
#     Value Labels
# ------------------------------------------------------------------------------

# Modification types (text)  ---- MADE UP variable name (not in 01 FIRM)
REGCON_MOD$modtype <- factor(REGCON_MOD$modtype,
  levels = c("NUEVO ACUERDO"),
  labels = c("New agreement (modification record)")
)

# Yes/No flags
yn_lab <- function(x) {
    factor(x, levels = c("S","N"), labels = c("Yes","No"))
}

REGCON_MOD$mod_affvaltemp        <- yn_lab(REGCON_MOD$mod_affvaltemp)        # MADE UP
REGCON_MOD$denounce86temp        <- yn_lab(REGCON_MOD$denounce86temp)
REGCON_MOD$ultrarbittemp         <- yn_lab(REGCON_MOD$ultrarbittemp)
REGCON_MOD$wupdttemp             <- yn_lab(REGCON_MOD$wupdttemp)
REGCON_MOD$reassignproc          <- yn_lab(REGCON_MOD$reassignproc)          # MADE UP
REGCON_MOD$mod_optchg_endvaltemp <- yn_lab(REGCON_MOD$mod_optchg_endvaltemp) # MADE UP
REGCON_MOD$mod_dtendvaltemp      <- yn_lab(REGCON_MOD$mod_dtendvaltemp)      # MADE UP
REGCON_MOD$mod_autoexttemp_al    <- yn_lab(REGCON_MOD$mod_autoexttemp_al)    # MADE UP
REGCON_MOD$mod_denounce86temp_al <- yn_lab(REGCON_MOD$mod_denounce86temp_al) # MADE UP
REGCON_MOD$mod_denounce86valtemp_al <- yn_lab(REGCON_MOD$mod_denounce86valtemp_al) # MADE UP
REGCON_MOD$mod_ultrarbittemp_al  <- yn_lab(REGCON_MOD$mod_ultrarbittemp_al)  # MADE UP
REGCON_MOD$churl                 <- yn_lab(REGCON_MOD$churl)                 # MADE UP

# Automatic extension/denunciation clause (N/S but not Yes/No)
REGCON_MOD$autoextemp <- factor(REGCON_MOD$autoextemp,
  levels = c("N","S"),
  labels = c("Automatic extension (prórroga automática)",
             "Automatic denunciation (denuncia automática)")
)

# Possible effects of the guarantee clause (retro/non-retro)
REGCON_MOD$wguaranttemp <- factor(REGCON_MOD$wguaranttemp,
  levels = c("Sólo efectos retroactivos",
             "Sólo efectos no retroactivos",
             "Efectos rectroactivos y no retroactivos"),
  labels = c("Only retroactive effects",
             "Only non-retroactive effects",
             "Retroactive and non-retroactive effects")
)

# ------------------------------------------------------------------------------

REGCON_MOD$nature <- factor(REGCON_MOD$nature,
                             levels = c(
                               "01",
                               "02",
                               "03",
                               "04",
                               "05",
                               "06",
                               "07",
                               "08",
                               "09",
                               10,
                               11,
                               12,
                               13,
                               14,
                               15,
                               16,
                               17,
                               18
                             ),
                             labels = c(
                               "1. Collective Agreement (CA)",
                               "2. Adherence to CA",
                               "3. Arbitration Ruling",
                               "4. Mediation Agreement",
                               "5. End of Strike Agreements",
                               "6. Extension of CA",
                               "7. Benchmark Agreement",
                               "8. Sectoral Agreements over Particular Topics",
                               "9. Interprofessional Agreements",
                               "10. CA in Spanish Enterprises with EU or Internat. Dimension",
                               "11. Equality Plans Agreements",
                               "12. Other Registrable Agreements",
                               "13. Civil Servant Agreement",
                               "14. CA of Civil Servant and Public Employees",
                               "15. CA for Professional Interest of Freelance Users",
                               "16. CA of Limited Efficacy",
                               "17. CA of Limited Efficacy, firm",
                               "18. Inaplicability of the Agreement"
                             )
)

REGCON_MOD$authority <- factor(REGCON_MOD$authority,
    levels = c(
        "01",
        "02",
        "03",
        "04",
        "05",
        "06",
        "07",
        "08",
        "09",
        10,
        11,
        12,
        13,
        14,
        15,
        16,
        17,
        18,
        19,
        20,
        21,
        22,
        23,
        24,
        25,
        26,
        27,
        28,
        29,
        30,
        31,
        32,
        33,
        34,
        35,
        36,
        37,
        38,
        39,
        40,
        41,
        42,
        43,
        44,
        45,
        46,
        47,
        48,
        49,
        50,
        51,
        52,
        71,
        72,
        75,
        77,
        78,
        79,
        80,
        81,
        82,
        86,
        88,
        90
    ),
    labels = c(
        "Álava",
        "Albacete",
        "Alicante/Alacant",
        "Almería",
        "Ávila",
        "Badajoz",
        "Balears (Illes)",
        "Barcelona",
        "Burgos",
        "Cáceres",
        "Cádiz",
        "Castellón/Castelló",
        "Ciudad Real",
        "Córdoba",
        "Coruña (A)",
        "Cuenca",
        "Girona",
        "Granada",
        "Guadalajara",
        "Guipúzcoa",
        "Huelva",
        "Huesca",
        "Jaén",
        "León",
        "Lleida",
        "Rioja (La)",
        "Lugo",
        "Madrid",
        "Málaga",
        "Murcia",
        "Navarra",
        "Ourense",
        "Asturias",
        "Palencia",
        "Palmas (Las)",
        "Pontevedra",
        "Salamanca",
        "Santa Cruz de Tenerife",
        "Cantabria",
        "Segovia",
        "Sevilla",
        "Soria",
        "Tarragona",
        "Teruel",
        "Toledo",
        "Valencia/València",
        "Valladolid",
        "Vizcaya",
        "Zamora",
        "Zaragoza",
        "Ceuta",
        "Melilla",
        "Andalucía",
        "Aragón",
        "Canarias",
        "Castilla-La Mancha",
        "Castilla y León",
        "Cataluña",
        "Comunitat Valenciana",
        "Extremadura",
        "Galicia",
        "País Vasco",
        "INICIO NEGOCIACIONES",
        "Estatal"
    )
)

REGCON_MOD$region <- factor(REGCON_MOD$region,
                             levels = c(
                               "01",
                               "02",
                               "03",
                               "04",
                               "05",
                               "06"
                             ),
                             labels = c(
                               "Local/county",
                               "Province",
                               "Multiprovince less that Community",
                               "Community",
                               "Multiprovince less that Community",
                               "Nation Wide"
                             )
)

REGCON_MOD$state <- factor(REGCON_MOD$state,
                               levels = c(
                                   "03",
                                   "04",
                                   10,
                                   13,
                                   14,
                                   16
                               ),
                               labels = c(
                                   "Processed and Publishing Pending",
                                   "Published",
                                   "Deposited",
                                   "Processed",
                                   "Guarantee and Automatic Revision OK",
                                   "Cancelled by Court Ruling"
                               )
)
