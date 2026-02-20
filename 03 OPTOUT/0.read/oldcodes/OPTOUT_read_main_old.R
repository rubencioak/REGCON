# 
# rm(list = ls())
# 
# # ------------------------------------------------------------------------------
# #     Libraries
# # ------------------------------------------------------------------------------
# 
# library("dplyr")
# library("tidyr")
# library("readxl")
# library("expss")
# library("ggplot2")
# library("stringr")
# library("strex")
# 
# date <- "202203"
# startwave   <- 2012
# endwave     <- 2018
# 
# # ------------------------------------------------------------------------------
# #     Paths and Files
# # ------------------------------------------------------------------------------
# 
# dell <- 0 
# if (dell == 1) {
#     computer <- "C:/Users/jj22684/"
# } else {
#     computer <- "C:/Users/lenovo/"
# }
# 
# setwd(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/03 OPTOUT/read"))
# Main_path   <- paste(computer, "Dropbox/WORK/data/REGCON", sep = "")
# raw_path	<- paste(computer, "Dropbox/WORK/data/REGCON/RAW files", sep = "")

setwd(paste0(code_path,"/03 OPTOUT/0.read"))
# ------------------------------------------------------------------------------
#     Programme
# ------------------------------------------------------------------------------

    # Import and append files
    source("optout_import.R")
    
    # Rename variables
    source("optout_rename.R")
    
    # redefine variables
    source("optout_redefine.R")

    # Label variables
    source("optout_varlable.R")
    
    # lable values
    source("optout_valuelab.R")

# ------------------------------------------------------------------------------
#     Save
# ------------------------------------------------------------------------------
# 
# save(REGCON_OPTOUT, file = paste(Main_path, "/Files/03 OPTOUT/read/regconoptout_read.R", sep = ""))
# save(REGCON_OPTOUT, file = paste(Main_path, "/Files/00 GENERAL/regconoptout_read.R", sep = ""))
