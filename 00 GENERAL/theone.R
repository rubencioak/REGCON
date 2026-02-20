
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

# ------------------------------------------------------------------------------
#     Paths and Files
# ------------------------------------------------------------------------------

dell <- 1
if (dell == 1) {
    computer <- "C:/Users/ruben.perezs/"
} else {
    computer <- "C:/Users/lenovo/"
}

options(REGCON.autorun = FALSE)
source(file.path(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/01 FIRM/0.read/FIRM_read_main.R")))
source(file.path(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/02 SECTOR/0.read/SECTOR_read_main.R")))
source(file.path(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/03 OPTOUT/0.read/OPTOUT_read_main.R")))

REGCON_FIRM <- firm_read_main(
    computer  = computer,
    raw_path  = "/Dropbox/WORK/data/REGCON/RAW files",
    code_path = "/Dropbox/WORK/data/REGCON/Codes/01 FIRM/0.read",
    out_path  = "/Dropbox/WORK/data/REGCON/Files/01 FIRM/read",
    save_xlsx = FALSE,     # for example
    return_to = "object"   # don’t touch GlobalEnv
)

REGCON_SECTOR <- sector_read_main(
    computer  = computer,
    raw_path  = "/Dropbox/WORK/data/REGCON/RAW files",
    code_path = "/Dropbox/WORK/data/REGCON/Codes/02 SECTOR/0.read",
    out_path  = "/Dropbox/WORK/data/REGCON/Files/02 SECTOR/read",
    save_xlsx = FALSE,     # for example
    return_to = "object"   # don’t touch GlobalEnv
)


REGCON_OPTOUT <- optout_read_main(
    computer  = computer,
    raw_path  = "/Dropbox/WORK/data/REGCON/RAW files",
    code_path = "/Dropbox/WORK/data/REGCON/Codes/03 OPTOUT/0.read",
    out_path  = "/Dropbox/WORK/data/REGCON/Files/03 OPTOUT/read",
    save_xlsx = FALSE,     # for example
    return_to = "object"   # don’t touch GlobalEnv
)

REGCON_PROM <- prom_read_main(
  computer  = computer,
  raw_path  = "/Dropbox/WORK/data/REGCON/RAW files",
  code_path = "/Dropbox/WORK/data/REGCON/Codes/04 PROM/0.read",
  out_path  = "/Dropbox/WORK/data/REGCON/Files/04 PROM/read",
  save_xlsx = FALSE,     # for example
  return_to = "object"   # don’t touch GlobalEnv
)




dell <- 0 
if (dell == 1) {
    computer <- "C:/Users/ruben.perezs/"
} else {
    computer <- "C:/Users/lenovo/"
}

setwd(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/00 GENERAL"))
code_path   <- paste(computer, "Dropbox/WORK/data/REGCON/Codes", sep = "")
file_path   <- paste(computer, "Dropbox/WORK/data/REGCON/Files", sep = "")
raw_path	<- paste(computer, "Dropbox/WORK/data/REGCON/RAW files", sep = "")

# ---- 1) Define everything once (this drives BOTH source() and saving) ----
spec <- data.frame(
    id   = sprintf("%02d", 1:16),
    name = c("FIRM","SECTOR","OPTOUT","PROM","DEN",
             "GAR","PRO","MOD","PAR","ULT","DER","COM","TRI","REC","CAL","OFI"),
    obj  = c("REGCON_FIRM","REGCON_SECTOR","REGCON_OPTOUT","REGCON_PROM","REGCON_DEN",
             "REGCON_GAR","REGCON_PRO","REGCON_MOD","REGCON_PAR","REGCON_ULT","REGCON_DER",
             "REGCON_COM","REGCON_TRI","REGCON_REC","REGCON_CAL","REGCON_OFI"),
    base = c(rep("file_path", 5), rep("Main_path", 11)),  # matches your pattern
    stringsAsFactors = FALSE
)

# File stems (keeps your naming convention: regconfirm_read, regconsector_read, etc.)
spec$stem <- paste0("regcon", tolower(spec$name), "_read")
spec$stem[spec$name == "FIRM"] <- "regconfirm_read"   # special case in your filenames

# Option: also export xlsx to GENERAL (set FALSE if you don’t want duplicates)
export_general_xlsx <- TRUE

# ---- 2) Run all main scripts (source) ----
for (i in seq_len(nrow(spec))) {
    src <- file.path(code_path, paste0(spec$id[i], " ", spec$name[i]),
                     "0.read", paste0(spec$name[i], "_read_main.R"))
    source(src)
}

# ------------------------------------------------------------------------------
#     Programme
# ------------------------------------------------------------------------------

source(paste0(code_path,"/01 FIRM/0.read/FIRM_read_main.R"))
source(paste0(code_path,"/02 SECTOR/0.read/SECTOR_read_main.R"))
source(paste0(code_path,"/03 OPTOUT/0.read/OPTOUT_read_main.R"))
source(paste0(code_path,"/04 PROM/0.read/PROM_read_main.R"))
source(paste0(code_path,"/05 DEN/0.read/DEN_read_main.R"))
source(paste0(code_path,"/06 GAR/0.read/GAR_read_main.R"))
source(paste0(code_path,"/07 PRO/0.read/PRO_read_main.R"))
source(paste0(code_path,"/08 MOD/0.read/MOD_read_main.R"))
source(paste0(code_path,"/09 PAR/0.read/PAR_read_main.R"))
source(paste0(code_path,"/10 ULT/0.read/ULT_read_main.R"))
source(paste0(code_path,"/11 DER/0.read/DER_read_main.R"))
source(paste0(code_path,"/12 COM/0.read/COM_read_main.R"))
source(paste0(code_path,"/13 TRI/0.read/TRI_read_main.R"))
source(paste0(code_path,"/14 REC/0.read/REC_read_main.R"))
source(paste0(code_path,"/15 CAL/0.read/CAL_read_main.R"))
source(paste0(code_path,"/16 OFI/0.read/OFI_read_main.R"))


# ------------------------------------------------------------------------------
#     Save
# ------------------------------------------------------------------------------

save(REGCON_FIRM,   file = paste(file_path, "/Files/01 FIRM/read/regconfirm_read.R", sep = ""))
save(REGCON_SECTOR, file = paste(file_path, "/Files/02 SECTOR/read/regconsector_read.R", sep = ""))
save(REGCON_OPTOUT, file = paste(file_path, "/Files/03 OPTOUT/read/regconoptout_read.R", sep = ""))
save(REGCON_PROM,   file = paste(file_path, "/Files/04 PROM/read/regconprom_read.R", sep = ""))
save(REGCON_DEN,    file = paste(file_path, "/Files/05 DEN/read/regconden_read.R", sep = ""))
save(REGCON_GAR,    file = paste(Main_path, "/Files/06 GAR/read/regcongar_read.R", sep = ""))
save(REGCON_PRO,    file = paste(Main_path, "/Files/07 PRO/read/regconpro_read.R", sep = ""))




save(REGCON_FIRM,   file = paste(file_path, "/Files/00 GENERAL/regconfirm_read.R", sep = ""))
save(REGCON_SECTOR, file = paste(file_path, "/Files/00 GENERAL/regconsector_read.R", sep = ""))
save(REGCON_OPTOUT, file = paste(file_path, "/Files/00 GENERAL/regconoptout_read.R", sep = ""))
save(REGCON_PROM,   file = paste(file_path, "/Files/00 GENERAL/regconprom_read.R", sep = ""))
save(REGCON_DEN,    file = paste(file_path, "/Files/00 GENERAL/regconden_read.R", sep = ""))
save(REGCON_GAR,    file = paste(Main_path, "/Files/00 GENERAL/regcongar_read.R", sep = ""))
save(REGCON_PRO,    file = paste(Main_path, "/Files/00 GENERAL/regconpro_read.R", sep = ""))




write.xlsx(REGCON_FIRM, file = paste(file_path, "/Files/01 FIRM/read/regconfirm_read.xlsx", sep = ""))
write.xlsx(REGCON_PROM, file = paste(file_path, "/Files/02 SECTOR/read/regconsector_read.xlsx", sep = ""))
write.xlsx(REGCON_PROM, file = paste(file_path, "/Files/03 OPTOUT/read/regconoptout_read.xlsx", sep = ""))
write.xlsx(REGCON_PROM, file = paste(file_path, "/Files/04 PROM/read/regconprom_read.xlsx", sep = ""))
write.xlsx(REGCON_DEN,  file = paste(file_path, "/Files/05 DEN/read/regconden_read.xlsx", sep = ""))
write.xlsx(REGCON_GAR,  file = paste(Main_path, "/Files/06 GAR/read/regcongar_read.R", sep = ""))
write.xlsx(REGCON_PRO,  file = paste(Main_path, "/Files/07 PRO/read/regconpro_read.R", sep = ""))



# -----------------------------
# 2) STACK INTO ONE UNIFIED DB
# -----------------------------
core_vars <- c(
    "idca", "codca", "caname", "authority", "proctype", "nature",
    "dtpresent", "dtregis", "dtpubli",
    "state", "validity", "dtstrval", "dtendval"
)

# One "key" variable per section:
# - Each entry says: for a given SECTION, create a standardized column name
#   and pull values from the first candidate variable that exists in that DB.
# - If none exists, it becomes NA (as requested).
key_spec <- list(
    "01_FIRM"   = list(agree_type = c("agree_type")),
    "02_SECTOR" = list(agree_type = c("agree_type")),
    
    "03_OPTOUT" = list(optouttype = c("optouttype", "optout_type", "outtype")),  # adjust if needed
    "04_PROM"   = list(promtype   = c("promtype", "prom_type")),
    "05_DEN"    = list(nottype    = c("nottype", "not_type", "dentype", "den_type")), # adjust if needed
    
    "06_GAR"    = list(gartype    = c("gartype", "guartype", "guar_type", "guar_wvar_origin", "wvar")), # adjust
    "07_PRO"    = list(protype    = c("protype", "prortype", "pror_type", "wyear")),                    # adjust
    "08_MOD"    = list(modtype    = c("modtype", "mod_type")),
    "09_PAR"    = list(partype    = c("partype", "par_type")),
    "10_ULT"    = list(ulttype    = c("ulttype", "ult_type")),
    "11_DER"    = list(dertype    = c("dertype", "der_type")),
    "12_COM"    = list(comtype    = c("comtype", "com_type")),
    "13_TRI"    = list(tritype    = c("tritype", "tri_type")),
    "14_REC"    = list(rectype    = c("rectype", "rec_type")),
    "15_CAL"    = list(caltype    = c("caltype", "cal_type")),
    "16_OFI"    = list(ofitype    = c("ofitype", "ofi_type"))
)

# Collect all standardized key columns we will create
all_key_cols <- unique(unlist(lapply(key_spec, names), use.names = FALSE))

extract_first_existing <- function(df, candidates) {
    for (nm in candidates) {
        if (nm %in% names(df)) return(df[[nm]])
    }
    rep(NA, nrow(df))
}

ensure_cols <- function(df, cols) {
    missing <- setdiff(cols, names(df))
    if (length(missing) > 0) {
        for (m in missing) df[[m]] <- NA
    }
    df
}

prep_one <- function(df, source) {
    # guarantee core vars exist
    df <- ensure_cols(df, core_vars)
    
    # create all key columns as NA by default
    df <- ensure_cols(df, all_key_cols)
    
    # fill the key columns relevant for this source
    if (source %in% names(key_spec)) {
        spec <- key_spec[[source]]
        for (std_col in names(spec)) {
            df[[std_col]] <- extract_first_existing(df, spec[[std_col]])
        }
    }
    
    df %>%
        mutate(db_source = source) %>%
        select(all_of(core_vars), all_of(all_key_cols), db_source)
}

regcon_all <- imap_dfr(db_list, function(df, obj_name) {
    # obj_name is like "df_05_DEN"; extract the section code
    source <- str_replace(obj_name, "^df_", "")
    prep_one(df, source)
})

# -----------------------------
# 3) SAVE OUTPUT (optional)
# -----------------------------
# saveRDS(regcon_all, file.path(files_root, "regcon_all_stacked.rds"))
# write.csv(regcon_all, file.path(files_root, "regcon_all_stacked.csv"), row.names = FALSE)

# Done: objects in workspace + combined DB
# - Individual DBs: df_01_FIRM, df_02_SECTOR, ..., df_16_OFI
# - Combined DB: regcon_all