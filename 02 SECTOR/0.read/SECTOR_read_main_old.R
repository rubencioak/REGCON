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
# startwave   <- 2010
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
# setwd(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/02 SECTOR/0.read"))
# Main_path   <- paste(computer, "Dropbox/WORK/data/REGCON", sep = "")
# raw_path	<- paste(computer, "Dropbox/WORK/data/REGCON/RAW files", sep = "")

setwd(paste0(code_path,"/02 SECTOR/0.read"))
# ------------------------------------------------------------------------------
#     Programme
# ------------------------------------------------------------------------------

    # Import and append files
    source("sector_import.R")
    
    # Rename variables
    source("sector_rename.R")
    
    # redefine variables
    source("sector_redefine.R")

    # Label variables
    source("sector_varlable.R")
    
    # lable values
    source("sector_valuelab.R")

# ------------------------------------------------------------------------------
#     Save
# ------------------------------------------------------------------------------
# 
# save(REGCON_SECTOR, file = paste(Main_path, "/Files/02 SECTOR/read/regconsector_read.R", sep = ""))
# save(REGCON_SECTOR, file = paste(Main_path, "/Files/00 GENERAL/regconsector_read.R", sep = ""))

