# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 9 (ACUERDOS PARCIALES):
#   valpartialtemp, ultraafftemp, ultrasituation, nworkers, nworkers_men, nworkers_women, dtstrwagecond, dtendwagecond, mod_valpartialtemp, mod_valpartialdt, mod_pervalpartialtemp, mod_pervalpartialdt, mod_ultrasittemp, mod_ultrasitdt, mod_ultrauntiltemp, mod_ultrauntildt, mod_ultrarbittemp, mod_ultrarbitdt

# ------------------------------------------------------------------------------
#     Value Labels
# ------------------------------------------------------------------------------

# Yes/No flags
yn_lab <- function(x) {
    factor(x, levels = c("S","N"), labels = c("Yes","No"))
}

REGCON_PAR$ultraafftemp          <- yn_lab(REGCON_PAR$ultraafftemp)          # MADE UP
REGCON_PAR$ultrarbittemp         <- yn_lab(REGCON_PAR$ultrarbittemp)
REGCON_PAR$wupdttemp             <- yn_lab(REGCON_PAR$wupdttemp)
REGCON_PAR$reassignproc          <- yn_lab(REGCON_PAR$reassignproc)

REGCON_PAR$mod_valpartialtemp    <- yn_lab(REGCON_PAR$mod_valpartialtemp)    # MADE UP
REGCON_PAR$mod_pervalpartialtemp <- yn_lab(REGCON_PAR$mod_pervalpartialtemp) # MADE UP
REGCON_PAR$mod_ultrasittemp      <- yn_lab(REGCON_PAR$mod_ultrasittemp)      # MADE UP
REGCON_PAR$mod_ultrauntiltemp    <- yn_lab(REGCON_PAR$mod_ultrauntiltemp)    # MADE UP
REGCON_PAR$mod_ultrarbittemp     <- yn_lab(REGCON_PAR$mod_ultrarbittemp)     # MADE UP

REGCON_PAR$churl                 <- yn_lab(REGCON_PAR$churl)

# Possible effects of the guarantee clause (retro/non-retro)
REGCON_PAR$wguaranttemp <- factor(REGCON_PAR$wguaranttemp,
  levels = c("Sólo efectos retroactivos",
             "Sólo efectos no retroactivos",
             "Efectos rectroactivos y no retroactivos"),
  labels = c("Only retroactive effects",
             "Only non-retroactive effects",
             "Retroactive and non-retroactive effects")
)

# ------------------------------------------------------------------------------

REGCON_PAR$nature <- factor(REGCON_PAR$nature,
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

REGCON_PAR$authority <- factor(REGCON_PAR$authority,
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

REGCON_PAR$region <- factor(REGCON_PAR$region,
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

REGCON_PAR$state <- factor(REGCON_PAR$state,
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
