# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 7 (PRÓRROGAS):
#   nworkers, nworkers_men, nworkers_women, wyear, dtstrwagecond, dtendwagecond

# ------------------------------------------------------------------------------
#     Value Labels
# ------------------------------------------------------------------------------

# Procedure types (text)
REGCON_PRO$proctype <- factor(REGCON_PRO$proctype,
  levels = c("PRÓRROGA"),
  labels = c("Extension (prórroga)")
)

# Yes/No flags
yn_lab <- function(x) {
    factor(x, levels = c("S","N"), labels = c("Yes","No"))
}

REGCON_PRO$wupdttemp     <- yn_lab(REGCON_PRO$wupdttemp)
REGCON_PRO$wupdtcpitemp  <- yn_lab(REGCON_PRO$wupdtcpitemp)
REGCON_PRO$makeupdays    <- yn_lab(REGCON_PRO$makeupdays)
REGCON_PRO$reassignproc  <- yn_lab(REGCON_PRO$reassignproc)

# Possible effects of the guarantee clause (text)
REGCON_PRO$wguaranttemp <- factor(REGCON_PRO$wguaranttemp,
  levels = c("Sólo efectos Positivos",
             "Efectos Positivos o Negativos"),
  labels = c("Only positive effects",
             "Positive or negative effects")
)

# CPI geographical scope (text)
REGCON_PRO$reg_scope_cpitemp <- factor(REGCON_PRO$reg_scope_cpitemp,
  levels = c("Estatal",
             "A la Comunidad Autónoma que afecta al Convenio",
             "A la Provincia a la que afecta el Convenio",
             "Otros"),
  labels = c("National",
             "Autonomous community of the agreement",
             "Province of the agreement",
             "Other")
)

# ------------------------------------------------------------------------------

REGCON_PRO$nature <- factor(REGCON_PRO$nature,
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

REGCON_PRO$authority <- factor(REGCON_PRO$authority,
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

REGCON_PRO$region <- factor(REGCON_PRO$region,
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

REGCON_PRO$state <- factor(REGCON_PRO$state,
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
