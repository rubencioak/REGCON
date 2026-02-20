# ------------------------------------------------------------------------------
#     Value Labels
# ------------------------------------------------------------------------------

REGCON_OPTOUT$authority <- factor(REGCON_OPTOUT$authority,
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

# 
# val_lab(REGCON_FIRM$authority) = num_lab("
#     1	Álava
#     2	Albacete
#     3	Alicante/Alacant
#     4	Almería
#     5	Ávila
#     6	Badajoz
#     7	Balears (Illes)
#     8	Barcelona
#     9	Burgos
#     10	Cáceres
#     11	Cádiz
#     12	Castellón/Castelló
#     13	Ciudad Real
#     14	Córdoba
#     15	Coruña (A)
#     16	Cuenca
#     17	Girona
#     18	Granada
#     19	Guadalajara
#     20	Guipúzcoa
#     21	Huelva
#     22	Huesca
#     23	Jaén
#     24	León
#     25	Lleida
#     26	Rioja (La)
#     27	Lugo
#     28	Madrid
#     29	Málaga
#     30	Murcia
#     31	Navarra
#     32	Ourense
#     33	Asturias
#     34	Palencia
#     35	Palmas (Las)
#     36	Pontevedra
#     37	Salamanca
#     38	Santa Cruz de Tenerife
#     39	Cantabria
#     40	Segovia
#     41	Sevilla
#     42	Soria
#     43	Tarragona
#     44	Teruel
#     45	Toledo
#     46	Valencia/València
#     47	Valladolid
#     48	Vizcaya
#     49	Zamora
#     50	Zaragoza
#     51	Ceuta
#     52	Melilla
#     71	Andalucía
#     72	Aragón
#     75	Canarias
#     77	Castilla-La Mancha
#     78	Castilla y León
#     79	Cataluña
#     80	Comunitat Valenciana
#     81	Extremadura
#     82	Galicia
#     86	País Vasco
#     88	INICIO NEGOCIACIONES
#     90	Estatal
#     "
#     )

REGCON_OPTOUT$proctype <- factor(REGCON_OPTOUT$proctype,
                                  levels = c(
                                      "1",
                                      "2"
                                  ),
                                  labels = c(
                                      "New Agreement",
                                      "New Text"
                                  )
)


REGCON_OPTOUT$nature <- factor(REGCON_OPTOUT$nature,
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

REGCON_OPTOUT$funcscope <- factor(REGCON_OPTOUT$funcscope,
                                   levels = c(
                                       "00",
                                       "01",
                                       "02",
                                       "03",
                                       "04",
                                       "05"
                                   ),
                                   labels = c(
                                       "Band Agreements",
                                       "One or Several Firm Establishments",
                                       "Firm or all the Establishments of the Firm ",
                                       "Enterprise Group/Linked Enterprises",
                                       "Sector Less than the Province",
                                       "Sector equal or more than the Province"
                                   )
)

REGCON_OPTOUT$state <- factor(REGCON_OPTOUT$state,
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


REGCON_OPTOUT$region <- factor(REGCON_OPTOUT$region,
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

REGCON_OPTOUT$represent <- factor(REGCON_OPTOUT$represent,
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
# REGCON_FIRM$TU <- factor(REGCON_FIRM$TU,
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

