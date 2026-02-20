# 
# rm(list = ls())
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

setwd(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/04 PROM/0.read"))
# Main_path   <- paste(computer, "Dropbox/WORK/data/REGCON", sep = "")
# raw_path	<- paste(computer, "Dropbox/WORK/data/REGCON/RAW files", sep = "")


# ------------------------------------------------------------------------------
#     Programme
# ------------------------------------------------------------------------------
    
    # Import and append files
    source("prom_import.R")
    
    # Rename variables
    source("prom_rename.R")
    
    # redefine variables
    source("prom_redefine.R")

    # lable values
    source("prom_valuelab.R")
    
    # Label variables
    source("prom_varlable.R")
    
# ------------------------------------------------------------------------------
#     Save
# ------------------------------------------------------------------------------
# 
# save(REGCON_PROM, file = paste(Main_path, "/Files/04 PROM/read/regconprom_read.R", sep = ""))
# save(REGCON_PROM, file = paste(Main_path, "/Files/00 GENERAL/regconprom_read.R", sep = ""))
# write.xlsx(REGCON_PROM,'regcon_appended.xlsx')
