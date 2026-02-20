aux_cnae_alphanum <- function(df, var) {
    
    x <- suppressWarnings(as.numeric(as.character(var)))
    
    df <- df %>%
        mutate(
            cnaealph = case_when(
                x >=    1   & x <= 499   ~ "Agriculture, forestry and fishing",
                x >=  500   & x <= 999   ~ "Mining and quarrying",
                x >= 1000   & x <= 3499  ~ "Manufacturing",
                x >= 3500   & x <= 3599  ~ "Electricity, gas, steam and air conditioning supply",
                x >= 3600   & x <= 3999  ~ "Water supply; sewerage; waste managment and remediation activities",
                x >= 4000   & x <= 4499  ~ "Construction",
                x >= 4500   & x <= 4899  ~ "Wholesale and retail trade; repair of motor vehicles and motorcycles",
                x >= 4900   & x <= 5499  ~ "Transporting and storage",
                x >= 5500   & x <= 5799  ~ "Accommodation and food service activities",
                x >= 5800   & x <= 6499  ~ "Information and communication",
                x >= 6500   & x <= 6799  ~ "Financial and insurance activities",
                x >= 6800   & x <= 6899  ~ "Real estate activities",
                x >= 6900   & x <= 7699  ~ "Professional, scientific and technical activities",
                x >= 7700   & x <= 8399  ~ "Administrative and support service activities",
                x >= 8400   & x <= 8499  ~ "Public administration and defence; compulsory social security",
                x >= 8500   & x <= 8599  ~ "Education",
                x >= 8600   & x <= 8999  ~ "Human health and social work activities",
                x >= 9000   & x <= 9399  ~ "Arts, entertainment and recreation",
                x >= 9400   & x <= 9699  ~ "Other services activities",
                x >= 9700   & x <= 9899  ~ "Activities of households as employers; undifferentiated goods - and services - producing activities of households for own use",
                x >= 9900                ~ "Activities of extraterritorial organisations and bodies",
                TRUE                     ~ "N/A"
            )
        ) %>%
        mutate(cnaealph = as.factor(cnaealph)) %>%
        mutate(
            cnaealphcod = case_when(
                x >=    1   & x <= 499   ~ 1,
                x >=  500   & x <= 999   ~ 2,
                x >= 1000   & x <= 3499  ~ 3,
                x >= 3500   & x <= 3599  ~ 4,
                x >= 3600   & x <= 3999  ~ 5,
                x >= 4000   & x <= 4499  ~ 6,
                x >= 4500   & x <= 4899  ~ 7,
                x >= 4900   & x <= 5499  ~ 8,
                x >= 5500   & x <= 5799  ~ 9,
                x >= 5800   & x <= 6499  ~ 10,
                x >= 6500   & x <= 6799  ~ 11,
                x >= 6800   & x <= 6899  ~ 12,
                x >= 6900   & x <= 7699  ~ 13,
                x >= 7700   & x <= 8399  ~ 14,
                x >= 8400   & x <= 8499  ~ 15,
                x >= 8500   & x <= 8599  ~ 16,
                x >= 8600   & x <= 8999  ~ 17,
                x >= 9000   & x <= 9399  ~ 18,
                x >= 9400   & x <= 9699  ~ 19,
                x >= 9700   & x <= 9899  ~ 20,
                x >= 9900                ~ 21,
                TRUE                     ~ 0
            )
        )
    df = apply_labels(df, 
        cnaealph = "Economic activity names at 1 digit level",
        cnaealphcod = "Economic activity codes at 1 digit level")
    
    return(df)
}
