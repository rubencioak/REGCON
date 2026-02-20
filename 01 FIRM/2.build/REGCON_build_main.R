
rm(list = ls())

# ------------------------------------------------------------------------------
#     Libraries and setting
# ------------------------------------------------------------------------------

date <- "202203"
startwave   <- 2010
endwave     <- 2018

library(dplyr)
library(readr)
library(writexl)

# ------------------------------------------------------------------------------
#     Paths and Files
# ------------------------------------------------------------------------------

dell <- 0 
if (dell == 1) {
    computer <- "C:/Users/ruben.perezs/"
} else {
    computer <- "C:/Users/lenovo/"
}

setwd(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/01 FIRM/2.build"))
Main_path   <- paste(computer, "Dropbox/WORK/data/REGCON", sep = "")
raw_path    <- paste(computer, "Dropbox/WORK/data/REGCON/RAW files", sep = "")

# ------------------------------------------------------------------------------
#     Programme
# ------------------------------------------------------------------------------

load(paste(Main_path, "/Files/FIRM/cleant/regconfirm_cleant.R", sep = ""))

# Create variable fo those CA that are informed
REGCON_FIRM <- REGCON_FIRM %>% 
    mutate(informed = (!is.na(dtpubli) == 'TRUE')&(!is.na(dtstrnego) == 'TRUE'))

# Group nature into higher categories --> nature2
REGCON_FIRM$nature2 <-  case_when(
    (as.numeric(REGCON_FIRM$nature) == 1 | (as.numeric(REGCON_FIRM$nature) == 2)) ~ 1, 
    (as.numeric(REGCON_FIRM$nature) == 3 | (as.numeric(REGCON_FIRM$nature) == 4) | (as.numeric(REGCON_FIRM$nature) == 5)) ~ 2,
    (as.numeric(REGCON_FIRM$nature) == 16 | (as.numeric(REGCON_FIRM$nature) == 17)) ~ 3,
    (as.numeric(REGCON_FIRM$nature) != c(1,2,3,4,5,16,17)) ~ 4)
REGCON_FIRM['nature2'] <- lapply(REGCON_FIRM['nature2'], factor)
REGCON_FIRM$nature2 <- factor(REGCON_FIRM$nature2, levels = c("1","2","3","4"), labels = c("CA", "MA", "Limited CA", "Rest"))

# Filter nature2 to leave just 'CA'
REGCON_FIRM <- REGCON_FIRM %>%
    filter(nature2 == "CA")

# Filter 'state' to remove those 'CA' that are 'cancelled by a court rulling'
REGCON_FIRM <- REGCON_FIRM %>%
    filter(state != "Cancelled by Court Ruling")

# Remove non-informed
REGCON_FIRM <- REGCON_FIRM %>% 
    filter(informed == TRUE)

# Save to folder
save(REGCON_FIRM, file = paste(Main_path, "/Files/FIRM/built/regconfirm_built.R", sep = ""))
write_xlsx(REGCON_FIRM, 
           paste(Main_path, "/Files/FIRM/built/regconfirm_built.xlsx", sep = ""), 
           col_names=TRUE,
           format_headers = FALSE)

# Create a database of unique codca to make a script to take the NIFs
codcacsv <- REGCON_FIRM %>%
    group_by(codca) %>%
    distinct(codca)
codca <- codcacsv$codca
df <- data.frame(codca = codca)

# Save to folder
save(df, file = paste(Main_path, "/Files/FIRM/built/codcacsv.R", sep = ""))
write_xlsx(df, 
           paste(Main_path, "/Files/FIRM/built/codcacsv.xlsx", sep = ""), 
           col_names=TRUE,
           format_headers = FALSE)