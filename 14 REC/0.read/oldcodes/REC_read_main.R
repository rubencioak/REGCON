# rm(list = ls())
# 
# # ------------------------------------------------------------------------------
# #     Libraries
# # ------------------------------------------------------------------------------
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

setwd(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/14 REC/0.read"))
# Main_path   <- paste(computer, "Dropbox/WORK/data/REGCON", sep = "")
# raw_path	<- paste(computer, "Dropbox/WORK/data/REGCON/RAW files", sep = "")

# ------------------------------------------------------------------------------
#     Programme
# ------------------------------------------------------------------------------

    # Import and append files
    source("rec_import.R")

    # Rename variables
    source("rec_rename.R")

    # redefine variables
    source("rec_redefine.R")

    # lable values
    source("rec_valuelab.R")

    # Label variables
    source("rec_varlable.R")

# ------------------------------------------------------------------------------
#     Save
# ------------------------------------------------------------------------------
# 
# save(REGCON_REC, file = paste(Main_path, "/Files/14 REC/read/regconrec_read.R", sep = ""))
# save(REGCON_REC, file = paste(Main_path, "/Files/00 GENERAL/regconrec_read.R", sep = ""))
# write.xlsx(REGCON_REC,'regcon_appended.xlsx')
