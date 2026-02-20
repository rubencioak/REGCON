
rm(list = ls())

# ------------------------------------------------------------------------------
#     Libraries and setting
# ------------------------------------------------------------------------------

date <- "202203"
startwave   <- 2010
endwave     <- 2018


# ------------------------------------------------------------------------------
#     Paths and Files
# ------------------------------------------------------------------------------

dell <- 0 
if (dell == 1) {
    computer <- "C:/Users/jj22684/"
} else {
    computer <- "C:/Users/lenovo/"
}

setwd(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/02 SECTOR/0.read"))
Main_path   <- paste(computer, "Dropbox/WORK/data/REGCON", sep = "")
raw_path    <- paste(computer, "Dropbox/WORK/data/REGCON/RAW files", sep = "")

# ------------------------------------------------------------------------------
#     Programme
# ------------------------------------------------------------------------------

load(paste(Main_path, "/Files/SECTOR/read/regconsector_read.R", sep = ""))


# Fill missing values in control variables and transform them to numeric

REGCON_SECTOR <- REGCON_SECTOR %>% 
    mutate(chCNAE = (as.numeric(as.numeric(is.na(chCNAE)) == 0))) %>%
    mutate(chdenom = (as.numeric(as.numeric(is.na(chdenom)) == 0))) %>%
    mutate(chpre = (as.numeric(as.numeric(is.na(chpre)) == 0))) %>%
    mutate(chend = (as.numeric(as.numeric(is.na(chend)) == 0))) %>%
    mutate(chprorr = (as.numeric(as.numeric(is.na(chprorr)) == 0))) %>%
    mutate(chreport = (as.numeric(as.numeric(is.na(chreport)) == 0))) %>%
    mutate(chopt = (as.numeric(as.numeric(is.na(chopt)) == 0))) %>%
    mutate(choblig = (as.numeric(as.numeric(is.na(choblig)) == 0))) %>%
    mutate(churl = (as.numeric(as.numeric(is.na(churl)) == 0)))

# Main: remove duplicates
REGCON_SECTOR <- REGCON_SECTOR %>% 
    mutate(control = chCNAE + chdenom + chpre + chend + chprorr + chreport + chopt + choblig + churl)  %>% 
    arrange(idca,desc(year),desc(churl),desc(control)) %>% 
    mutate(dup = !duplicated(idca)) %>%
    filter(dup == 'TRUE') %>%
    select(-c('control','dup', "chCNAEdt", "chdenom", "chdenomdt",
              "chpre",                            "chpredt",                          "chend",
              "chenddt",                          "chprorr",                          "chprorrdt",
              "chreport",                         "chreportdt",                       "chopt",
              "choptdt",                          "choblig",                          "chobligdt",
              "churl"))

# Clean the variable: neg_nosign related to those trade unions that do not sign the agreement.
# One could work harder here, but too much the cost for little benefit
df <- REGCON_SECTOR %>%
    select(c('idca','codca','neg_nosign')) %>%
    mutate(pos1 = unlist(regexpr(pattern = '\\*', neg_nosign, min))) %>%
    mutate(ss1 = substr(neg_nosign,1,pos1-1)) %>%
    mutate(ss1.1 = gsub(" ","",paste("\\*",ss1))) %>%
    mutate(ss2 = substr(neg_nosign,pos1,1000)) %>%
    mutate(ss2.1 = str_replace_all(ss2,ss1.1,"")) %>%
    mutate(ss3 = gsub(" ","",paste(ss1,ss2.1))) %>% mutate(ss3 = na_if(ss3, "NANA")) %>%
    mutate(dum = (neg_nosign == ss3))

REGCON_SECTOR$neg_nosign <- df$ss3


# Main: Filter database
#REGCON_SECTOR <- REGCON_SECTOR %>% 
#   filter(!is.na(publi_date_temp) == 'TRUE', !is.na(start_nego_temp) == 'TRUE')

save(REGCON_SECTOR, file = paste(Main_path, "/Files/SECTOR/cleant/regconsector_cleant.R", sep = ""))


