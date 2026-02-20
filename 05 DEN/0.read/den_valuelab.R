# NOTE (MADE UP):
# The following variable names do not exist in "01 FIRM" and were created for sheet 5 (DENUNCIA):
#   dentype, dtpresent, contact, othertu_den, emorg_den

# ------------------------------------------------------------------------------
#     Value Labels
# ------------------------------------------------------------------------------

# DEN types (text)
REGCON_DEN$nottype <- factor(REGCON_DEN$nottype,
  levels = c("DENUNCIA",
             "DENUNCIA Y PROMOCIÓN DE NEGOCIACIÓN"),
  labels = c("Termination notice",
             "Termination and bargaining notice")
)

# ------------------------------------------------------------------------------

REGCON_DEN$nature <- factor(REGCON_DEN$nature,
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

REGCON_DEN$authority <- factor(REGCON_DEN$authority,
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

REGCON_DEN$region <- factor(REGCON_DEN$region,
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

REGCON_DEN$state <- factor(REGCON_DEN$state,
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

REGCON_DEN$legparty <- factor(REGCON_DEN$legparty,
  levels = c("Empresario",
             "Representación de los Trabajadores",
             "Empresario o Representación Empresarial",
             "Representación Empresarial"),
  labels = c("Employer",
             "Worker representatives",
             "Employer or employer representatives",
             "Employer representatives")
)

REGCON_DEN$represent <- factor(REGCON_DEN$represent,
                                   levels = c(
                                       "01",
                                       "02",
                                       "03",
                                       "04",
                                       "05",
                                       "06",
                                       "07",
                                       "08",
                                       "09"
                                   ),
                                   labels = c(
                                       "Personnel Delegates and Working Council",
                                       "Trade Union Section",
                                       "Interestablishment Council",
                                       "Trade Union",
                                       "Professional Associations",
                                       "Others",
                                       "Representation according to art. 41 E.T.",
                                       "Working Council",
                                       "Personnel Delegates"
                                   )
)
# 
# REGCON_DEN$TU <- factor(REGCON_DEN$TU,
#                             levels = c(
#                                 "01",
#                                 "02",
#                                 "03",
#                                 "04",
#                                 "05",
#                                 "06",
#                                 "07",
#                                 "08",
#                                 "09"
#                             ),
#                             labels = c(
#                                 "CCOO",
#                                 "UGT",
#                                 "USO",
#                                 "CIG",
#                                 "GRUPO DE TRABAJADORES INDEPENDIENTES",
#                                 "ELA",
#                                 "LAB",
#                                 "CGT",
#                                 "OTROS SINDICATOS"
#                             )
# )
