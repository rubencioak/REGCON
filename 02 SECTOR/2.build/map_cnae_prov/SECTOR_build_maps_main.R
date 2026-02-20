
rm(list = ls())

# ------------------------------------------------------------------------------
# Libraries and setting
# ------------------------------------------------------------------------------

library(dplyr)
library(readr)
library(stringr)
library(tidyr)
library(expss)
library(writexl)
library("openxlsx")

# ------------------------------------------------------------------------------
# Paths and Files
# ------------------------------------------------------------------------------

work <- 1 
if (work == 1) {
    computer <- "C:/Users/ruben.perezs/"
} else {
    computer <- "C:/Users/lenovo/"
}

setwd(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/02 SECTOR/2.build/map_cnae_prov"))
Main_path   <- paste(computer, "Dropbox/WORK/data/REGCON", sep = "")
raw_path    <- paste(computer, "Dropbox/WORK/data/REGCON/RAW files", sep = "")

# ------------------------------------------------------------------------------
# Programme
# ------------------------------------------------------------------------------

load(paste(Main_path, "/Files/02 SECTOR/cleant/regconsector_cleant.R", sep = ""))

# Creates a map between CBA and sectors
source("mapcnae.R")

# Creates a map between CBA and provinces
source("mapprov.R")

# Merges the two previous mappings and gives priority
source("mappriority.R")


# ------------------------------------------------------------------------------
# Saving
# ------------------------------------------------------------------------------

save(mapcnae, file = paste(Main_path, "/Files/02 SECTOR/built/maps/mapcnae.R", sep = ""))
save(mapprov, file = paste(Main_path, "/Files/02 SECTOR/built/maps/mapprov.R", sep = ""))
save(mappriority, file = paste(Main_path, "/Files/02 SECTOR/built/maps/mappriority.R", sep = ""))
write.xlsx(mappriority, file = paste0(Main_path,"/Files/02 SECTOR/built/maps/mappriority.xlsx"))
write.xlsx(REGCON_SECTOR,file = paste0(Main_path,"/Files/02 SECTOR/built/maps/regconsector_built.xlsx"))

