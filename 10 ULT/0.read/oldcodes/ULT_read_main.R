# rm(list = ls())
# 
# # NOTE (MADE UP):
# # The following variable names do not exist in "01 FIRM" and were created for sheet 10 (ACUERDOS DE AMPLIACIÓN DE ULTRA-ACTIVIDAD):
# #   ref, contact, ultrasituation, reassignproc, reassignprocdt, mod_ultrasittemp, mod_ultrasitdt, mod_ultrauntiltemp, mod_ultrauntildt
# 
# # ------------------------------------------------------------------------------
# #     Libraries
# # ------------------------------------------------------------------------------
# # --- 0) Packages ------------------------------------------------------------
# # install.packages(c("readxl","dplyr","purrr","readr"))  # if needed
# 
# library("dplyr")
# library("expss")
# library("ggplot2")
# library("openxlsx")
# library("purrr")
# library("readr")
# library("readxl")
# library("stringr")
# library("strex")
# library("tidyr")
# 
# date <- "202203"
# startwave   <- 2010
# endwave     <- 2025
# 
# # ------------------------------------------------------------------------------
# #     Paths and Files
# # ------------------------------------------------------------------------------
# 
# dell <- 0 
# if (dell == 1) {
#     computer <- "C:/Users/ruben.perezs/"
# } else {
#     computer <- "C:/Users/lenovo/"
# }

setwd(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/10 ULT/0.read"))
# Main_path   <- paste(computer, "Dropbox/WORK/data/REGCON", sep = "")
# raw_path	<- paste(computer, "Dropbox/WORK/data/REGCON/RAW files", sep = "")

# ------------------------------------------------------------------------------
#     Programme
# ------------------------------------------------------------------------------

    # Import and append files
    source("ult_import.R")

    # Rename variables
    source("ult_rename.R")

    # redefine variables
    source("ult_redefine.R")

    # lable values
    source("ult_valuelab.R")

    # Label variables
    source("ult_varlable.R")

# ------------------------------------------------------------------------------
#     Save
# ------------------------------------------------------------------------------
# 
# save(REGCON_ULT, file = paste(Main_path, "/Files/10 ULT/read/regconult_read.R", sep = ""))
# save(REGCON_ULT, file = paste(Main_path, "/Files/00 GENERAL/regconult_read.R", sep = ""))
# write.xlsx(REGCON_ULT,'regcon_appended.xlsx')
