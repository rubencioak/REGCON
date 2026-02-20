# ------------------------------------------------------------------------------
#     Value Labels
# ------------------------------------------------------------------------------

REGCON_FIRM$authority <- factor(REGCON_FIRM$authority,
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

REGCON_FIRM$proctype <- factor(REGCON_FIRM$proctype,
                                  levels = c(
                                      "1",
                                      "2"
                                  ),
                                  labels = c(
                                      "New Agreement",
                                      "New Text"
                                  )
)


REGCON_FIRM$nature <- factor(REGCON_FIRM$nature,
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

REGCON_FIRM$funcscope <- factor(REGCON_FIRM$funcscope,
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

REGCON_FIRM$state <- factor(REGCON_FIRM$state,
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

REGCON_FIRM$validity <- factor(REGCON_FIRM$validity,
                                  levels = c(
                                      "01",
                                      "02",
                                      "04",
                                      "06"
                                  ),
                                  labels = c(
                                      "Not Denounced",
                                      "Denounced",
                                      "Text Abolished by a Posterior One",
                                      "Null by Court Ruling"
                                  )
)

REGCON_FIRM$region <- factor(REGCON_FIRM$region,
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

REGCON_FIRM$personnel <- factor(REGCON_FIRM$personnel,
                                   levels = c(
                                       "01",
                                       "02",
                                       "03",
                                       "04"
                                   ),
                                   labels = c(
                                       "All Workers",
                                       "Exception for Job or Function",
                                       "Exception for Professional Group",
                                       "Other Exceptions"
                                   )
)

REGCON_FIRM$represent <- factor(REGCON_FIRM$represent,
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

# REGCON_FIRM$firmprovince <- factor(REGCON_FIRM$firmprovince,
#                                       levels = c(
#                                           1,
#                                           2,
#                                           3,
#                                           4,
#                                           33,
#                                           5,
#                                           6,
#                                           7,
#                                           8,
#                                           9,
#                                           10,
#                                           11,
#                                           39,
#                                           12,
#                                           51,
#                                           13,
#                                           14,
#                                           15,
#                                           16,
#                                           90,
#                                           17,
#                                           18,
#                                           19,
#                                           20,
#                                           21,
#                                           22,
#                                           23,
#                                           24,
#                                           25,
#                                           27,
#                                           28,
#                                           29,
#                                           52,
#                                           30,
#                                           31,
#                                           32,
#                                           34,
#                                           35,
#                                           36,
#                                           26,
#                                           37,
#                                           38,
#                                           40,
#                                           41,
#                                           42,
#                                           43,
#                                           44,
#                                           45,
#                                           46,
#                                           47,
#                                           48,
#                                           49,
#                                           50
#                                       ),
#                                       labels = c(
#                                           "Álava",
#                                           "Albacete",
#                                           "Alicante/Alacant",
#                                           "Almería",
#                                           "Asturias",
#                                           "Ávila",
#                                           "Badajoz",
#                                           "Balears (Illes)",
#                                           "Barcelona",
#                                           "Burgos",
#                                           "Cáceres",
#                                           "Cádiz",
#                                           "Cantabria",
#                                           "Castellón/Castelló",
#                                           "Ceuta",
#                                           "Ciudad Real",
#                                           "Córdoba",
#                                           "Coruña (A)",
#                                           "Cuenca",
#                                           "ESTATAL",
#                                           "Girona",
#                                           "Granada",
#                                           "Guadalajara",
#                                           "Guipúzcoa",
#                                           "Huelva",
#                                           "Huesca",
#                                           "Jaén",
#                                           "León",
#                                           "Lleida",
#                                           "Lugo",
#                                           "Madrid",
#                                           "Málaga",
#                                           "Melilla",
#                                           "Murcia",
#                                           "Navarra",
#                                           "Ourense",
#                                           "Palencia",
#                                           "Palmas (Las)",
#                                           "Pontevedra",
#                                           "Rioja (La)",
#                                           "Salamanca",
#                                           "Santa Cruz de Tenerife",
#                                           "Segovia",
#                                           "Sevilla",
#                                           "Soria",
#                                           "Tarragona",
#                                           "Teruel",
#                                           "Toledo",
#                                           "Valencia/València",
#                                           "Valladolid",
#                                           "Vizcaya",
#                                           "Zamora",
#                                           "Zaragoza"
#                                       )
# )
# 



#     # cnae09_ca = "Economic activity at 4 digit level",



#     # autoextemp = "The agreement is automatically extended/renegotiated at the end date validity of the agreement",
#     # denounce86temp = "Complaint not according to E.T. art. 86 (1=not according) (0=according) ",
#     # denounce86val = "Clause of the complaint not according to E.T. art. 86",
#     # ultrarbittemp = "Arbitration in case end of ultraactivity without agreement",
#     # compduedt = "The complanint has been registered in the due date (for the Ministry of Labour)",
#     # Section 1: Firm info
#     # firmaddress = "1.3 Firm address (Social)",











# firmownership = "1.4 Property of the firm. Private, public or administration",
# publicowntemp = "1.4 Public entity that owns the firm. National, Comunity or local",
# eco_act = "1.5 Economic activity in text (not neccesarily related to cnae09_ca)",
# Section 2: Collective agreement info
# firmgroup = "2.2 The CA is meant for a special group within the company (related to func_scope)",
# n_affected_firms = "2.2 Number of firms affected by the agreement",
# ca_adhere = "2.3 Name of the CA to which is adhered",
# ca_extension = "2.3 Name of the CA from which is exended",
# other_nat_ca = "2.3 Text when nature of agreement is 13 or 14",
# firstcatemp = "2.5 Is the first CA signed",
# start_nego_temp = "2.6 Start date of negotiations",
# sign_ca_temp = "2.7 Signing date of CA",
# temp_scopetemp = "2.8 Temporal scope. Annual or Pluriannual",
# start_date_val_ecoeff = "2.8 Start date validity of economic effects of the agreement",
# end_date_val_ecoeff = "2.8 End date validity of economic effects of the agreement",
# optoutextemp = "2.9 Optout from extention of agreement (vble not for use)",
# size = "2.10 Firm size",
# sizem = "2.10 Number of men in the workforce",
# sizew = "2.10 Number of women in the workforce",
# Section 3: Wage info
# start_date_eco_effects = "3.1.1 Start date period of economic effects",
# end_date_eco_effects = "3.1.1 End date period of economic effects",
# GC01_wage_prev = "3.1.2 Contribution Group. Ingeneers and high graduates. Base Salary (previous year)",
# GC01_extr_prev = "3.1.2 Contribution Group. Ingeneers and high graduates. Extra Salary (previous year)",
# GC01_comp_prev = "3.1.2 Contribution Group. Ingeneers and high graduates. Complements Salary (previous year)",
# GC01_tot_prev = "3.1.2 Contribution Group. Ingeneers and high graduates. Total Salary (previous year)",
# GC02_wage_prev = "3.1.2 Contribution Group. Technical engeneers and graudates. Base Salary (previous year)",
# GC02_extr_prev = "3.1.2 Contribution Group. Technical engeneers and graudates. Extra Salary (previous year)",
# GC02_comp_prev = "3.1.2 Contribution Group. Technical engeneers and graudates. Complements Salary (previous year)",
# GC02_tot_prev = "3.1.2 Contribution Group. Technical engeneers and graudates. Total Salary (previous year)",
# GC03_wage_prev = "3.1.2 Contribution Group. Administrative and workshop managers. Base Salary (previous year)",
# GC03_extr_prev = "3.1.2 Contribution Group. Administrative and workshop managers. Extra Salary (previous year)",
# GC03_comp_prev = "3.1.2 Contribution Group. Administrative and workshop managers. Complements Salary (previous year)",
# GC03_tot_prev = "3.1.2 Contribution Group. Administrative and workshop managers. Total Salary (previous year)",
# GC04_wage_prev = "3.1.2 Contribution Group. Non-graduate assistants. Base Salary (previous year)",
# GC04_extr_prev = "3.1.2 Contribution Group. Non-graduate assistants. Extra Salary (previous year)",
# GC04_comp_prev = "3.1.2 Contribution Group. Non-graduate assistants. Complements Salary (previous year)",
# GC04_tot_prev = "3.1.2 Contribution Group. Non-graduate assistants. Total Salary (previous year)",
# GC05_wage_prev = "3.1.2 Contribution Group. Administrative officials. Base Salary (previous year)",
# GC05_extr_prev = "3.1.2 Contribution Group. Administrative officials. Extra Salary (previous year)",
# GC05_comp_prev = "3.1.2 Contribution Group. Administrative officials. Complements Salary (previous year)",
# GC05_tot_prev = "3.1.2 Contribution Group. Administrative officials. Base Salary (previous year)",
# GC06_wage_prev = "3.1.2 Contribution Group. Subordinates. Base Salary (previous year)",
# GC06_extr_prev = "3.1.2 Contribution Group. Subordinates. Extra Salary (previous year)",
# GC06_comp_prev = "3.1.2 Contribution Group. Subordinates. Complements Salary (previous year)",
# GC06_tot_prev = "3.1.2 Contribution Group. Subordinates. Total Salary (previous year)",
# GC07_wage_prev = "3.1.2 Contribution Group. Administrative auxiliaries. Base Salary (previous year)",
# GC07_extr_prev = "3.1.2 Contribution Group. Administrative auxiliaries. Extra Salary (previous year)",
# GC07_comp_prev = "3.1.2 Contribution Group. Administrative auxiliaries. Complements Salary (previous year)",
# GC07_tot_prev = "3.1.2 Contribution Group. Administrative auxiliaries. Total Salary (previous year)",
# GC08_wage_prev = "3.1.2 Contribution Group. Officials 1st and 2nd. Base Salary (previous year)",
# GC08_extr_prev = "3.1.2 Contribution Group. Officials 1st and 2nd. Extra Salary (previous year)",
# GC08_comp_prev = "3.1.2 Contribution Group. Officials 1st and 2nd. Complements Salary (previous year)",
# GC08_tot_prev = "3.1.2 Contribution Group. Officials 1st and 2nd. Total Salary (previous year)",
# GC09_wage_prev = "3.1.2 Contribution Group. Officials 3rd and specialists. Base Salary (previous year)",
# GC09_extr_prev = "3.1.2 Contribution Group. Officials 3rd and specialists. Extra Salary (previous year)",
# GC09_comp_prev = "3.1.2 Contribution Group. Officials 3rd and specialists. Complemments Salary (previous year)",
# GC09_tot_prev = "3.1.2 Contribution Group. Officials 3rd and specialists. Total Salary (previous year)",
# GC10_wage_prev = "3.1.2 Contribution Group. Workman and assimilated. Base Salary (previous year)",
# GC10_extr_prev = "3.1.2 Contribution Group. Workman and assimilated. Extra Salary (previous year)",
# GC10_comp_prev = "3.1.2 Contribution Group. Workman and assimilated. Complements Salary (previous year)",
# GC10_tot_prev = "3.1.2 Contribution Group. Workman and assimilated. Total Salary (previous year)",
# GC11_wage_prev = "3.1.2 Contribution Group. Workers less than 18-year-old. Base Salary (previous year)",
# GC11_extr_prev = "3.1.2 Contribution Group. Workers less than 18-year-old. Extra Salary (previous year)",
# GC11_comp_prev = "3.1.2 Contribution Group. Workers less than 18-year-old. Complements Salary (previous year)",
# GC11_tot_prev = "3.1.2 Contribution Group. Workers less than 18-year-old. Total Salary (previous year)",
# GC01_wage_curr = "3.1.2 Contribution Group. Ingeneers and high graduates. Base Salary (previous year)",
# GC01_extr_curr = "3.1.2 Contribution Group. Ingeneers and high graduates. Extra Salary (previous year)",
# GC01_comp_curr = "3.1.2 Contribution Group. Ingeneers and high graduates. Complemments Salary (previous year)",
# GC01_tot_curr = "3.1.2 Contribution Group. Ingeneers and high graduates. Total Salary (previous year)",
# GC01_aff_curr = "3.1.2 Contribution Group. Ingeneers and high graduates. Affected workers (previous year)",
# GC02_wage_curr = "3.1.2 Contribution Group. Technical engeneers and graudates. Base Salary (current year)",
# GC02_extr_curr = "3.1.2 Contribution Group. Technical engeneers and graudates. Extra Salary (current year)",
# GC02_comp_curr = "3.1.2 Contribution Group. Technical engeneers and graudates. Complemments Salary (current year)",
# GC02_tot_curr = "3.1.2 Contribution Group. Technical engeneers and graudates. Total Salary (current year)",
# GC02_aff_curr = "3.1.2 Contribution Group. Technical engeneers and graudates. Affected workers (current year)",
# GC03_wage_curr = "3.1.2 Contribution Group. Administrative and workshop managers. Base Salary (current year)",
# GC03_extr_curr = "3.1.2 Contribution Group. Administrative and workshop managers. Extra Salary (current year)",
# GC03_comp_curr = "3.1.2 Contribution Group. Administrative and workshop managers. Complements Salary (current year)",
# GC03_tot_curr = "3.1.2 Contribution Group. Administrative and workshop managers. Total Salary (current year)",
# GC03_aff_curr = "3.1.2 Contribution Group. Administrative and workshop managers. Affected workers (current year)",
# GC04_wage_curr = "3.1.2 Contribution Group. Non-graduate assistants. Base Salary (current year)",
# GC04_extr_curr = "3.1.2 Contribution Group. Non-graduate assistants. Extra Salary (current year)",
# GC04_comp_curr = "3.1.2 Contribution Group. Non-graduate assistants. Complemments Salary (current year)",
# GC04_tot_curr = "3.1.2 Contribution Group. Non-graduate assistants. Total Salary (current year)",
# GC04_aff_curr = "3.1.2 Contribution Group. Non-graduate assistants. Affected workers (current year)",
# GC05_wage_curr = "3.1.2 Contribution Group. Administrative officials. Base Salary (current year)",
# GC05_extr_curr = "3.1.2 Contribution Group. Administrative officials. Extra Salary (current year)",
# GC05_comp_curr = "3.1.2 Contribution Group. Administrative officials. Complemments Salary (current year)",
# GC05_tot_curr = "3.1.2 Contribution Group. Administrative officials. Total Salary (current year)",
# GC05_aff_curr = "3.1.2 Contribution Group. Administrative officials. Affected workers (current year)",
# GC06_wage_curr = "3.1.2 Contribution Group. Subordinates. Base Salary (current year)",
# GC06_extr_curr = "3.1.2 Contribution Group. Subordinates. Extra Salary (current year)",
# GC06_comp_curr = "3.1.2 Contribution Group. Subordinates. Complemments Salary (current year)",
# GC06_tot_curr = "3.1.2 Contribution Group. Subordinates. Total Salary (current year)",
# GC06_aff_curr = "3.1.2 Contribution Group. Subordinates. Affected workers (current year)",
# GC07_wage_curr = "3.1.2 Contribution Group. Administrative auxiliaries. Base Salary (current year)",
# GC07_extr_curr = "3.1.2 Contribution Group. Administrative auxiliaries. Extra Salary (current year)",
# GC07_comp_curr = "3.1.2 Contribution Group. Administrative auxiliaries. Complemments Salary (current year)",
# GC07_tot_curr = "3.1.2 Contribution Group. Administrative auxiliaries. Total Salary (current year)",
# GC07_aff_curr = "3.1.2 Contribution Group. Administrative auxiliaries. Affected workers (current year)",
# GC08_wage_curr = "3.1.2 Contribution Group. Officials 1st and 2nd. Base Salary (current year)",
# GC08_extr_curr = "3.1.2 Contribution Group. Officials 1st and 2nd. Extra Salary (current year)",
# GC08_comp_curr = "3.1.2 Contribution Group. Officials 1st and 2nd. Complemments Salary (current year)",
# GC08_tot_curr = "3.1.2 Contribution Group. Officials 1st and 2nd. Total Salary (current year)",
# GC08_aff_curr = "3.1.2 Contribution Group. Officials 1st and 2nd. Affected workers (current year)",
# GC09_wage_curr = "3.1.2 Contribution Group. Officials 3rd and specialists. Base Salary (current year)",
# GC09_extr_curr = "3.1.2 Contribution Group. Officials 3rd and specialists. Extra Salary (current year)",
# GC09_comp_curr = "3.1.2 Contribution Group. Officials 3rd and specialists. Complemments Salary (current year)",
# GC09_tot_curr = "3.1.2 Contribution Group. Officials 3rd and specialists. Total Salary (current year)",
# GC09_aff_curr = "3.1.2 Contribution Group. Officials 3rd and specialists. Affected workers (current year)",
# GC10_wage_curr = "3.1.2 Contribution Group. Workman and assimilated. Base Salary (current year)",
# GC10_extr_curr = "3.1.2 Contribution Group. Workman and assimilated. Extra Salary (current year)",
# GC10_comp_curr = "3.1.2 Contribution Group. Workman and assimilated. Complemments Salary (current year)",
# GC10_tot_curr = "3.1.2 Contribution Group. Workman and assimilated. Total Salary (current year)",
# GC10_aff_curr = "3.1.2 Contribution Group. Workman and assimilated. Affected workers (current year)",
# GC11_wage_curr = "3.1.2 Contribution Group. Workers less than 18-year-old. Base Salary (current year)",
# GC11_extr_curr = "3.1.2 Contribution Group. Workers less than 18-year-old. Extra Salary (current year)",
# GC11_comp_curr = "3.1.2 Contribution Group. Workers less than 18-year-old. Complemments Salary (current year)",
# GC11_tot_curr = "3.1.2 Contribution Group. Workers less than 18-year-old. Total Salary (current year)",
# GC11_aff_curr = "3.1.2 Contribution Group. Workers less than 18-year-old. Affected workers (current year)",
# wvar = "3.1.3 Wage variation agreed",
# wupdttemp = "3.1.4 Contains revision clause of wage guarantee",
# wupdt_content = "3.1.4.1 Text of the clause of wage guarantee",
# wguaranttemp = "3.1.4.2 Posible effects of the clause of wage guarantee",
# condrevistemp = "3.1.4.2 Effects and conditions established for the revisión depending on the agreement",
# w_update_startretrodate = "3.1.4.2 Date of economic effects for retroactive effects",
# w_update_startnoretrodate = "3.1.4.2 Date of economic effects for non-retroactive effects",
# wupdtcpitemp = "3.1.4.2 It is made dependent on CPI",
# cpivalact = "3.1.4.2 Value from which the clause is activated (in %)",
# date_cpi_activ = "3.1.4.2 Starting date of activation of the CPI clause",
# date_cpi_activ_base = "3.1.4.2 Reference date of the CPI to calculate the salary increase",
# reg_scope_cpitemp = "3.1.4.2 Regional scope affected by the CPI",
# reg_scope_cpi_others = "3.1.4.2 Description of regional scope when valued as 'others'",
# w_noretribtemp = "3.1.5 No salary retribution has been agreed",
# wstructtemp = "3.2 Wage structured is established",
# wcompltemp = "3.2.1 Wage complements are established",
# wcompl_tenuretemp = "3.2.1.1 Wage complements for tenure are established",
# wcompl_otherstemp = "3.2.1.2 Other Wage complements are established",
# wcompl_postemp = "3.2.1.3 Wage complements for the position are established",
# wcompl_pos_griefingtemp = "3.2.1.3 Wage complements for griefing are established",
# wcompl_pos_dangertemp = "3.2.1.3 Wage complements for dangerousness are established",
# wcompl_pos_insalubritytemp = "3.2.1.3 Wage complements for insalubrity are established",
# wcompl_pos_polifunctemp = "3.2.1.3 Wage complements for multitasking are established",
# wcompl_pos_shifttemp = "3.2.1.3 Wage complements for shift turns are established",
# wcompl_pos_nighttemp = "3.2.1.3 Wage complements for night shifts are established",
# wcompl_pos_bankholitemp = "3.2.1.3 Wage complements for bank holidays are established",
# wcompl_pos_responstemp = "3.2.1.3 Wage complements for responsability are established",
# wcompl_absentismtemp = "3.2.1.4 Wage complements for absentism are established",
# wcompl_objtemp = "3.2.1.5 Wage complements for objectives are established",
# wcompl_resultstemp = "3.2.1.6 Wage complements for firm results are established",
# nightshifts_condtemp = "3.3 Specific condions for night shifts are established",
# Section 4: Wage info
# Section 4: Holidays and working conditions
# working_clauses = "4.0 Working conditions, holidays, and permits are agreed",
# working_weeklyhours = "4.1.1 Hours per week agreed per worker",
# working_weeklyminutes = "4.1.1 Minutes per week agreed per worker",
# working_yearlyhours = "4.1.1 Yearly hours agreed per worker",
# workingday_reduction = "4.1.2 Workday agreed is reduced with respect to the previous period",
# workingday_reduction_weeklyhours = "4.1.2 Hours per week in the workday in the previous period",
# workingday_reduction_weeklymin = "4.1.2 Minutes per week in the workday in the previous period",
# workingday_yearlyhours_previous = "4.1.2 Hours per year in the workday in the previous period",
# holiday_nat = "4.1.4 Bank holidays are agreed",
# holiday_lab = "4.1.3 Working holiday days agreed",
# labdayweek = "4.1.3 Working days per week",
# makeupdays = "4.1.4 Bank holidays are agreed.",
# nomakeupbankho = "4.1.4 Non-recoverable bank holidays",
# nomakeupother = "4.1.4 Ohter non-recoverable days",
# flexitime = "4.2 Possibility to stablish irregular workday distribution",
# flexitime_tu = "4.3 Participation of representatives in the irregular distribution is stablish",
# regday9 = "4.4 Regular workdays longer than 9 hours are agreed",
# breakday6 = "4.5 Resting period is considered worktime in workdays longer than 6 hours",
# nightshft_forbreak = "4.6 Compensation of night shifts in resting periods",
# cumbreak14 = "4.7 Accumulation of resting period in periods up to 14 days is considered",
# nightshft_regime = "4.8 Night shift regime is considered",
# familybalance = "4.9 Measures to facilitate family welfare are established",
# workingday_adapt = "4.9 Adaptation of workday",
# workingday_reduction2 = "4.9 Reduction of workday",
# paidallow_family = "4.10 Paid permits for family circumstances are considered",
# paidallow_current = "4.10 Produced over the duration of the permits",
# paidallow_new = "4.10 Produced over the inclusion of new permits",
# caring = "4.11 Family care leave measures are considered",
# breastfeeding = "4.12 Possibility to accumulate the right to breastfeeding is considered",
# Section 5: Extra time info
# overtime = "5.1 Clauses relative to overtime are agreed",
# overtime_elim = "5.1 Elimination of overtime",
# overtime_reduclegal = "5.1 Reduction with respect to the legal maximum",
# overtime_reducprev = "5.1 Reduction with respect to previous year",
# overtime_compmoney = "5.2 Overtime payment by monetary means",
# overtime_val = "5.2 Valuation higher than regular time",
# overtime_comprest = "5.3 Overtime payment compensated with resting periods",
# overtime_accum = "5.3 Can be accumulated and enjoyed in longer periods than legal",
# overtime_oblig = "5.4 Compulsory overtime",
# Section 6: Employment info
# employ = "6.1 Employment clauses are agreed",
# employinc = "6.1 Net job creation",
# employinc_retire = "6.1 Job creation because early retirement",
# employmante = "6.1 Employment maintenance",
# employ_handicap = "6.2 Jobs for workers with a disability",
# hiring = "6.3 Hiring clauses are agreed",
# hiring_permanent = "6.3.1 Change from temporary to permanent contracts is agreed",
# hiring_fix = "6.3.2 Maximum of temporary contracts is agreed",
# hiring_noseveral = "6.3.3 Chain hiring prevention clauses are agreed",
# hiring_ETT = "6.3.4 Temporal agency workers serving clauses are agreed",
# hiring_outsource = "6.3.5 Outsourcing of certain activities are agreed",
# hiring_probatdiff = "6.3.6 Trial maximum period different than art 14 of E.T.",
# hiring_probatless = "6.3.6 Less than the legal maximum",
# hiring_probatmore = "6.3.6 Higher than the legal maximum",
# workandserv = "6.3.7 Determination of activities subject to contracts for work and service",
# fixshort = "6.3.8 eventual contract clauses are agreed",
# fixshort_act = "6.3.8.1 Definition of activities to hire eventual workers",
# fixshort_n = "6.3.8.2 Rules over the number of eventual contracts are established",
# intership = "6.3.9. Training period clauses are agreed",
# intership_plus = "6.3.9.1 Higher payment than the minimum is agreed",
# hire_train = "6.3.10 Training contracts clauses are agreed",
# hire_train_nmax = "6.3.10.1 Maximum number of training contracts is established",
# hire_train_time = "6.3.10.2 Time and form dedicated to training activities are agreed",
# hire_train_plus = "6.3.10.3 Higher payments than legal are agreed",
# parttime = "6.3.11 Part time contract clauses are agreed",
# parttime_time = "6.3.11.1 The percentage of complementary hours established is increased above the E.T.",
# subrogation = "6.4 Contractual subrogation is agreed when there is a change in company",
# Section 7: Equality plans info
# equality = " 7.1 Equality plan is established",
# equality_ca = "7.1 It is regulated in the agreement of the equality plan",
# equality_sa = "7.1 It is regulated in a specific agreement",
# equality_future = "7.1 The CA refers to a future firm agreement",
# equal_opor_measures = "7.2 Measures targeted to promote equal opportunities are regulated",
# equal_opor_hiring = "7.2 Hiring to promote equal opportunities is regulated",
# equal_opor_promotion = "7.2 Promotion to promote equal opportunities is regulated",
# equal_opor_stability = "7.2 Stability at work to promote equal opportunities is regulated",
# equal_opor_training = "7.2 Formation to promote equal opportunities is regulated",
# equal_opor_salary = "7.2 Salaries are regulated to promote equal opportunities",
# pref_sex = "7.3 Preferential measures in favour of the less represented sex are regulated",
# pref_sex_hiring = "7.3 Preferential contractual measures in favour of the less represented sex are regulated",
# pref_sex_promotion = "7.3 Preferential measures of promotion in favour of the less represented sex are regulated",
# pref_sex_training = "7.3 Preferential training measures in favour of the less represented sex are regulated",
# pref_sex_adapt = "7.3 Preferential measures in the adaptation of the workday to family welfare in favour of the less represented sex are regulated",
# antiharass = "7.4 Prevention of sexual harassment measures are established",
# protect_gender_victims = "7.5 Measures to protect gender violence victims are established",
# eq_opor_rest = "7.6 Promotion of equal treatment regardless of nationality, age, religion, etc. measures are established",
# Section 8: Training info
# training = "8.1 Training clauses are agreed",
# training_course = "8.1 Training curses clauses are established",
# training_permit = "8.1 Paid payments to training clauses have been agreed",
# training_mobility = "8.1 Clauses linked to mobility or promotion processes have been agreed",
# training_repre = "8.2 Participation of worker's representatives in training is agreed",
# training_SNC = "8.3 Adaptation to the National System of Qualifications is agreed",
# Section 9: Professional classification info
# proff = "9.1 System of professional qualification is established",
# proff_cat = "9.1 System of professional qualification with professional categories is established",
# proff_groups = "9.1 System of professional qualification with professional groups is established",
# proff_vals = "9.1 System of professional qualification by means of payment values is established",
# proff_poli = "9.2 Multitasking is established",
# proff_mobility = "9.3 Functional mobility is established",
# Section 10: Retirement info
# retire = "10.1 Retirement clauses are established",
# retire_comp = "10.1.1 Forced retirement clauses are established",
# retire_estim = "10.1.2 Promotion of retirement clauses are established",
# retire_estim65plus = "10.1.2 Promotion of retirement for workers over 65-years-old or more clauses are established",
# retire_estim65minus = "10.1.2 Promotion of retirement for workers below 65-years-old clauses are established",
# retire_partial = "10.1.3 Partial retirement clauses are established",
# retire_plan = "10.1.4 Pension funds or other benefits related to retirement are established",
# Section 11: Complements for illness
# illness = "11.1 Payment complements over some social benefit are established",
# illness_com = "11.1 Payment complements over illness are established",
# accident = "11.1 Payment complements over work accidents and professional illness are established",
# illness_other = "11.1 Payment complements over other social benefit are established",
# Section 12: Health and safety measures
# HS_delegate = "12.1 Designation of prevention delegates different from the law is established",
# HS_scope = "12.1.1 Scope of selection different from the organs of personnel representation",
# HS_elect = "12.1.2 Election of prevention delegates from workers representatives is permitted",
# HS_electtype = "12.1.2 Election as prevention delegates is permitted",
# HS_credit = "12.2 Monthly credit of hours for prevention delegates is established",
# HS_prevention = "12.3 Plans and programmes of risk prevention are negotiated or established",
# HS_train = "12.4 Training contents in health and safety are established",
# HS_trainworker = "12.4 Training contents in health and safety are established for workers",
# HS_traindelegate = "12.4 Training contents in health and safety are established for worker's representatives",
# HS_outsource = "12.5 Outsourced prevention service is agreed with worker's representatives",
# HS_environment = "12.6 Environmental clauses are established",
# Section 13: Working conditions
# WC_participation = "13.1 Worker's participation in the workload organization is established",
# WC_neg = "13.2 Online work conditions are negotiated",
# WC_tech = "13.3 New technology adoption is negotiated",
# WC_RSC = "13.4 Measures of corporate social responsibility policy are adopted",
# Section 14: Trade unions
# guaranties = "14.1 Guaranties and competencies above the law are regulated",
# haccum = "14.2 Accumulation of union time in one representative is allowed",
# intercom = "14.3 The set up of an interplant working council is agreed",
# Section 15: Arbitrage
# mediation = "15.1 Procedures of mediation and/or arbitrage to solve disputes on the application of the CA are established",
# mediation_only = "15.1 Only procedures of mediation to solve disputes on the application of the CA are established",
# mediation_and = "15.1 Procedures of mediation and arbitrage to solve disputes on the application of the CA are established",
# Section 16: Negotiations
# neg_com = "16.1 The working council or the personnel delegates have negotiated",
# neg_tu = "16.2 Trade unions have negotiated",
# neg_other = "16.3 Others have negotiated",
# neg_comp = "16.4 Composition of the working council and number of representatives",
# neg_sign = "16.5 All participants in the negotiations have subscribe the agreement",
# neg_nosign = "16.5 Participants that do not subscribe the negotiation",
# Number of workers
# nVI = "Number of workers in the province of Álava",
# nAB = "Number of workers in the province of Albacete",
# nA = "Number of workers in the province of Alicante/Alacant",
# nAL = "Number of workers in the province of Almería",
# nO = "Number of workers in the province of Asturias",
# nAV = "Number of workers in the province of Ávila",
# nBA = "Number of workers in the province of Badajoz",
# nPM = "Number of workers in the province of Balears (Illes)",
# nB = "Number of workers in the province of Barcelona",
# nBU = "Number of workers in the province of Burgos",
# nCC = "Number of workers in the province of Cáceres",
# nCA = "Number of workers in the province of Cádiz",
# nS = "Number of workers in the province of Cantabria",
# nCS = "Number of workers in the province of Castellón/Castelló",
# nCE = "Number of workers in the province of Ceuta",
# nCR = "Number of workers in the province of Ciudad Real",
# nCO = "Number of workers in the province of Córdoba",
# nC = "Number of workers in the province of Coruña (A)",
# nCU = "Number of workers in the province of Cuenca",
# nGI = "Number of workers in the province of Girona",
# nGR = "Number of workers in the province of Granada",
# nGU = "Number of workers in the province of Guadalajara",
# nSS = "Number of workers in the province of Guipúzcoa",
# nH = "Number of workers in the province of Huelva",
# nHU = "Number of workers in the province of Huesca",
# nJ = "Number of workers in the province of Jaén",
# nLE = "Number of workers in the province of León",
# nL = "Number of workers in the province of Lleida",
# nLU = "Number of workers in the province of Lugo",
# nM = "Number of workers in the province of Madrid",
# nMA = "Number of workers in the province of Málaga",
# nML = "Number of workers in the province of Melilla",
# nMU = "Number of workers in the province of Murcia",
# nNA = "Number of workers in the province of Navarra",
# nOR = "Number of workers in the province of Ourense",
# nP = "Number of workers in the province of Palencia",
# nGC = "Number of workers in the province of Palmas (Las)",
# nPO = "Number of workers in the province of Pontevedra",
# nLO = "Number of workers in the province of Rioja (La)",
# nSA = "Number of workers in the province of Salamanca",
# nTF = "Number of workers in the province of Santa Cruz de Tenerife",
# nSG = "Number of workers in the province of Segovia",
# nSE = "Number of workers in the province of Sevilla",
# nSO = "Number of workers in the province of Soria",
# nT = "Number of workers in the province of Tarragona",
# nTE = "Number of workers in the province of Teruel",
# nTO = "Number of workers in the province of Toledo",
# nV = "Number of workers in the province of Valencia/València",
# nVA = "Number of workers in the province of Valladolid",
# nBI = "Number of workers in the province of Vizcaya",
# nZA = "Number of workers in the province of Zamora",
# nZ = "Number of workers in the province of Zaragoza",
# Controls for the ministry of labour
# chCNAE = "Change of CNAE by CN",
# chCNAEdt = "Date of change of CNAE by CN",
# chdenom = "Change of Agreement Name by labour authority",
# chdenomdt = "Date of change of Agreement Name by labour authority",
# chpre = "Change from without to with background by labour authority",
# chpredt = "Date of change from without to with background by labour authority",
# chend = "Change of the date of 'Validity date, Until' by labour authority",
# chenddt = "Date of change of the date of 'Validity date, Until' by labour authority",
# chprorr = "Change of clause of Automatic Denouncement of agreement by Labour authority",
# chprorrdt = "Date of change of Clause of Automatic Denouncement of agreement by Labour authority",
# chreport = "Change of Denouncement Effects of the agreement by labour authority",
# chreportdt = "Change of Denouncement Effects of the agreement by labour authority",
# chopt = "Change of the Option of Denouncement Effects by labour authority",
# choptdt = "Date of change of the Option of Denouncement Effects by labour authority",
# choblig = "Change of Compulsory Arbitrage Ruling by labour authority",
# chobligdt = "Date of Change of Compulsory Arbitrage Ruling by labour authority",
# churl = "Change of url of publication by labour authority",
# year = "year"
