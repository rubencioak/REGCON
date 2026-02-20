# rm(list = ls())
# 
# # NOTE (MADE UP):
# # The following variable names do not exist in "01 FIRM" and were created for sheet 16 (COMUNICACIONES DE OFICIO):
# #   ref
# 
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

setwd(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/16 OFI/0.read"))
# Main_path   <- paste(computer, "Dropbox/WORK/data/REGCON", sep = "")
# raw_path	<- paste(computer, "Dropbox/WORK/data/REGCON/RAW files", sep = "")


# ------------------------------------------------------------------------------
#     Programme
# ------------------------------------------------------------------------------

    # Import and append files
    source("ofi_import.R")

    # Rename variables
    source("ofi_rename.R")

    # redefine variables
    source("ofi_redefine.R")

    # lable values
    source("ofi_valuelab.R")

    # Label variables
    source("ofi_varlable.R")

# ------------------------------------------------------------------------------
#     Save
# ------------------------------------------------------------------------------
# 
# save(REGCON_OFI, file = paste(Main_path, "/Files/16 OFI/read/regconofi_read.R", sep = ""))
# save(REGCON_OFI, file = paste(Main_path, "/Files/00 GENERAL/regconofi_read.R", sep = ""))
# write.xlsx(REGCON_OFI,'regcon_appended.xlsx')
