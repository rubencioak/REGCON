
# Merge the cnae and the prov mappings
mappriority <- inner_join(mapprov, mapcnae, by = c("idca","codca"))

# this code is just see how many duplicates we have at this point, comment for 
# debugging purposes

# 
# duplicates1 <- mappriority %>%
#     count(dtstrval, cnae4, province_name,region, n_cnae4, name = "n") %>%
#     arrange(desc(n))

# Give priority by removing duplicates
region_priority <- c(  # define region hierarchy
    "Local/county" = 1,
    "Province" = 2,
    "Multiprovince less that Community" = 3,
    "Community" = 4,
    "Nation Wide" = 5
)

mappriority <- mappriority %>%
    mutate(region_rank = region_priority[region]) %>%   # convert region to numeric rank
    group_by(dtstrval, cnae4, province_code) %>%        # group by unique key
    arrange(region_rank, n_cnae4) %>%                   # prioritize local region, fewer sectors, higher idca
    slice(1) %>%                                        # keep only best-ranked row per group
    ungroup() #%>%                                       # drop grouping
    #select(-region_rank)                                # remove helper column
