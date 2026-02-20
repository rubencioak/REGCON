
#setwd(paste0(computer,"Dropbox/WORK/data/REGCON/Codes/02 SECTOR/2.build/map_cnae_prov"))

# Create a mapping 1:m between idca and province
# Load the province mappings
ca_prov <- read_tsv("CA_provtab.txt", col_names = FALSE, trim_ws = TRUE,locale = locale(encoding = "latin1"))
ca_multiprov <- read_tsv("CA_multiprovtab.txt", col_names = TRUE, trim_ws = TRUE,locale = locale(encoding = "latin1"))

# Clean up the CA_prov mapping
ca_prov <- ca_prov %>%
    rename(authority_code = X1, authority = X2, province_code = X3, province_name = X4) %>%
    mutate(authority = as.factor(authority))
    
ca_multiprov <- ca_multiprov %>%
    mutate(idca = as.character(idca), codca = as.character(codca)) %>%
    rename(province_code = prov, province_name = prov_name) %>%
    apply_labels( idca  = "Agreement identifier",
                  codca = "Agreement code")

# Clean up the CA_multiprov mapping
mapprov <- REGCON_SECTOR %>%
    select(idca, codca, dtstrval, dtendval, authority, region)

# Step 1: Map using CA_prov when region == 2, 4, 6
temp1 <- mapprov %>%
    filter(region %in% c("Province", "Community", "Nation Wide")) %>%
    left_join(ca_prov, by = c("authority")) %>%
    select(c("idca", "codca", "dtstrval", "dtendval", "authority", "region", "province_code", "province_name"))

# Step 2: Map using CA_multiprov when region not in 2, 4, 6
temp2 <- mapprov %>%
    filter(!region %in% c("Province", "Community", "Nation Wide")) %>%
    right_join(ca_multiprov, by = c("idca","codca")) %>%
    select(c("idca", "codca", "dtstrval", "dtendval", "authority", "region", "province_code", "province_name"))

# Combine both mappings
mapprov <- bind_rows(temp1,temp2)

# Optional: Remove duplicates
mapprov <- distinct(mapprov)

# View result
rm(ca_multiprov,ca_prov,mapping_final,mapprov2,temp1,temp2)
