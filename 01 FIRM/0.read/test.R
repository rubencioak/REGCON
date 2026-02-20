
library(stringr)

REGCON_CA_FIRM <- REGCON_CA_FIRM %>%
    mutate(isprovince = ifelse(authority <= 52,1,0))

REGCON_CA_FIRM %>% 
    ggplot(aes(x = proctype, fill = proctype)) +
    geom_bar() +
    labs(y = "Frequency", x = "Procedure type")

REGCON_CA_FIRM$nature <- str_wrap(REGCON_CA_FIRM$nature, width = 60)
REGCON_CA_FIRM %>% 
    ggplot(aes(x = nature, fill = nature)) +
    geom_bar(show.legend = FALSE) +
    labs(y = "Frequency", x = "Nature of the agreement") +
    theme(axis.text.x=element_text(angle = 90, hjust = 0)) +
    coord_flip()

REGCON_CA_FIRM %>% 
    ggplot(aes(x = authority)) +
    geom_bar() +
    labs(y = "Frequency", x = "authority")