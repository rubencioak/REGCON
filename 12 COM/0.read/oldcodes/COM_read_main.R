# # NOTE (MADE UP):
# # The following variable names do not exist in "01 FIRM" and were created for sheet 12 (ACUERDOS COMISIÓN PARITARIA):
# #   ref, contact, reassignproc, reassignprocdt
# rm(list = ls())
# 
# # ------------------------------------------------------------------------------
# #     Libraries
# # ------------------------------------------------------------------------------
# 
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

setwd(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/12 COM/0.read"))
# Main_path   <- paste(computer, "Dropbox/WORK/data/REGCON", sep = "")
# raw_path	<- paste(computer, "Dropbox/WORK/data/REGCON/RAW files", sep = "")

# ------------------------------------------------------------------------------
#     Programme
# ------------------------------------------------------------------------------

    # Import and append files
    source("com_import.R")

    # Rename variables
    source("com_rename.R")

    # redefine variables
    source("com_redefine.R")

    # lable values
    source("com_valuelab.R")

    # Label variables
    source("com_varlable.R")

# ------------------------------------------------------------------------------
#     Save
# ------------------------------------------------------------------------------
# 
# save(REGCON_COM, file = paste(Main_path, "/Files/12 COM/read/regconcom_read.R", sep = ""))
# save(REGCON_COM, file = paste(Main_path, "/Files/00 GENERAL/regconcom_read.R", sep = ""))
# write.xlsx(REGCON_COM,'regcon_appended.xlsx')
