
rm(list = ls())

# ------------------------------------------------------------------------------
#     Libraries
# ------------------------------------------------------------------------------
# --- 0) Packages ------------------------------------------------------------
# install.packages(c("readxl","dplyr","purrr","readr"))  # if needed

library("dplyr")
library("expss")
library("ggplot2")
library("openxlsx")
library("purrr")
library("readr")
library("readxl")
library("stringr")
library("strex")
library("tidyr")

date <- "202203"
startwave   <- 2010
endwave     <- 2018

# ------------------------------------------------------------------------------
#     Paths and Files
# ------------------------------------------------------------------------------

dell <- 0
if (dell == 1) {
    computer <- "C:/Users/ruben.perezs/"
} else {
    computer <- "C:/Users/lenovo/"
}
setwd(paste0(code_path,"/01 FIRM/0.read"))
setwd(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/01 FIRM/0.read"))
Main_path   <- paste(computer, "Dropbox/WORK/data/REGCON", sep = "")
raw_path	<- paste(computer, "Dropbox/WORK/data/REGCON/RAW files", sep = "")


# ------------------------------------------------------------------------------
#     Programme
# ------------------------------------------------------------------------------
    
    # Import and append files
    source("firm_import.R")
    
    # Rename variables
    source("firm_rename.R")
    
    # redefine variables
    source("firm_redefine.R")
    
    # lable values
    source("firm_valuelab.R")
    source("firm_valuelabcity.R")
    source("firm_valuelabcnae.R")
    
    # Label variables
    source("firm_varlable.R")
    
# ------------------------------------------------------------------------------
#     Save
# ------------------------------------------------------------------------------

save(REGCON_FIRM, file = paste(Main_path, "/Files/01 FIRM/read/regconfirm_read.R", sep = ""))
save(REGCON_FIRM, file = paste(Main_path, "/Files/00 GENERAL/regconfirm_read.R", sep = ""))
write.xlsx(REGCON_FIRM,'regcon_appended.xlsx')
