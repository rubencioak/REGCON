# rm(list = ls())
# 
# # NOTE (MADE UP):
# # The following variable names do not exist in "01 FIRM" and were created for sheet 11 (ACUERDOS DERIVADOS DE CONVENIO):
# #   ref, contact, reassignproc, reassignprocdt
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

setwd(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/11 DER/0.read"))
# Main_path   <- paste(computer, "Dropbox/WORK/data/REGCON", sep = "")
# raw_path	<- paste(computer, "Dropbox/WORK/data/REGCON/RAW files", sep = "")

# ------------------------------------------------------------------------------
#     Programme
# ------------------------------------------------------------------------------

    # Import and append files
    source("der_import.R")

    # Rename variables
    source("der_rename.R")

    # redefine variables
    source("der_redefine.R")

    # lable values
    source("der_valuelab.R")

    # Label variables
    source("der_varlable.R")

# ------------------------------------------------------------------------------
#     Save
# ------------------------------------------------------------------------------
# 
# save(REGCON_DER, file = paste(Main_path, "/Files/11 DER/read/regconder_read.R", sep = ""))
# save(REGCON_DER, file = paste(Main_path, "/Files/00 GENERAL/regconder_read.R", sep = ""))
# write.xlsx(REGCON_DER,'regcon_appended.xlsx')
