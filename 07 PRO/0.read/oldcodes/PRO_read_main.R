# rm(list = ls())
# 
# # NOTE (MADE UP):
# # The following variable names do not exist in "01 FIRM" and were created for sheet 7 (PRÓRROGAS):
# #   nworkers, nworkers_men, nworkers_women, wyear, dtstrwagecond, dtendwagecond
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

setwd(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/07 PRO/0.read"))
# Main_path   <- paste(computer, "Dropbox/WORK/data/REGCON", sep = "")
# raw_path	<- paste(computer, "Dropbox/WORK/data/REGCON/RAW files", sep = "")


# ------------------------------------------------------------------------------
#     Programme
# ------------------------------------------------------------------------------

    # Import and append files
    source("pro_import.R")

    # Rename variables
    source("pro_rename.R")

    # redefine variables
    source("pro_redefine.R")

    # lable values
    source("pro_valuelab.R")

    # Label variables
    source("pro_varlable.R")

# ------------------------------------------------------------------------------
#     Save
# ------------------------------------------------------------------------------

# save(REGCON_PRO, file = paste(Main_path, "/Files/07 PRO/read/regconpro_read.R", sep = ""))
# save(REGCON_PRO, file = paste(Main_path, "/Files/00 GENERAL/regconpro_read.R", sep = ""))
# write.xlsx(REGCON_PRO,'regcon_appended.xlsx')
