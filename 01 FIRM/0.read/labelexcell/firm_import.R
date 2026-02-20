
# ------------------------------------------------------------------------------
#     Import and Append
# ------------------------------------------------------------------------------

REGCON_FIRM <- lapply(endwave:startwave, function(y) {
    x <- read_excel(paste0(raw_path, "/Datos_totales_", y, "_REGCON.xlsx"))
    x$year <- y
    x
}) |> bind_rows()
