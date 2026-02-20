
# Create a mapping 1:m between idca and cnae4
mapcnae <- REGCON_SECTOR %>%
    select(idca, codca, dtstrval, dtendval, cnae4) %>%          # Keep only idca and cnae4
    mutate(cnae4 = str_split(as.character(cnae4), "\\*")) %>%   # Split 'cnae4' by '*'
    unnest(cnae4) %>%                                           # Expand list into rows
    mutate(cnae4 = str_trim(cnae4)) %>%                         # Remove extra spaces
    distinct(idca, codca, cnae4) %>%                            # Remove any duplicate (idca, cnae4) pairs
    group_by(idca) %>%
    mutate(n_cnae4 = n()) %>%                                   # Create a new variable with the count
    ungroup()

mapcnae$cnae4cod <- factor(mapcnae$cnae4)

mapcnae = apply_labels(mapcnae,
    cnae4cod = "Economic activity at 4 digit level"
)
