# rm(list = ls())
# 
# # NOTE (MADE UP):
# # The following variable names do not exist in "01 FIRM" and were created for sheet 15 (CALENDARIOS LABORALES):
# #   ref, observations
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

setwd(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/15 CAL/0.read"))
# Main_path   <- paste(computer, "Dropbox/WORK/data/REGCON", sep = "")
# raw_path	<- paste(computer, "Dropbox/WORK/data/REGCON/RAW files", sep = "")


# ------------------------------------------------------------------------------
#     Programme
# ------------------------------------------------------------------------------

    # Import and append files
    source("cal_import.R")

    # Rename variables
    source("cal_rename.R")

    # redefine variables
    source("cal_redefine.R")

    # lable values
    source("cal_valuelab.R")

    # Label variables
    source("cal_varlable.R")

# ------------------------------------------------------------------------------
#     Save
# ------------------------------------------------------------------------------
# 
# save(REGCON_CAL, file = paste(Main_path, "/Files/15 CAL/read/regconcal_read.R", sep = ""))
# save(REGCON_CAL, file = paste(Main_path, "/Files/00 GENERAL/regconcal_read.R", sep = ""))
# write.xlsx(REGCON_CAL,'regcon_appended.xlsx')
