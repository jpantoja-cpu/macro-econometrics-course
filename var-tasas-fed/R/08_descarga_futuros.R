# 08_descarga_futuros.R -------------------------------------------------
# SE CORRE EN LA PC DE LA OFICINA (Terminal Bloomberg abierta y con sesión).
# Descarga los futuros de fed funds a 30 días (genéricos FF1 a FF12). FF1-FF4 son la base de las
# sorpresas de política monetaria (Kuttner 2001; Gürkaynak, Sack y Swanson 2005); FF5-FF12 dan la
# trayectoria esperada de la EFFR a un año para los escenarios (mecanismo-transmision).
#
# Cómo correrlo: abre este archivo en RStudio y presiona "Source". Al final copia
# los comandos de Git que imprime.
# Salida: data/raw/bloomberg_futuros.csv (fecha, ticker, var, nombre, valor, fecha_descarga)
#         data/raw/log_tickers_futuros.csv

local({
  # Busca el utils.R de ESTA carpeta (var-tasas-fed), sin importar dónde esté parado RStudio
  cand <- c(if (file.exists("var-tasas-fed.Rproj")) "R/utils.R", "var-tasas-fed/R/utils.R", "../var-tasas-fed/R/utils.R",
            "C:/Users/jpantoja/Documents/macro-econometrics-course/var-tasas-fed/R/utils.R")
  source(cand[file.exists(cand)][1])
})
if (!requireNamespace("Rblpapi", quietly = TRUE)) install.packages("Rblpapi")
library(Rblpapi)

tickers <- data.frame(ticker = paste0("FF", 1:12, " Comdty"), var = paste0("ff", 1:12),
                      stringsAsFactors = FALSE)
con <- blpConnect()

val <- do.call(rbind, lapply(tickers$ticker, function(t)
  tryCatch(bdp(t, "NAME"), error = function(e) data.frame(NAME = NA_character_, row.names = t))))
tickers$nombre <- val[tickers$ticker, "NAME"]
tickers$estado <- ifelse(is.na(tickers$nombre) | tickers$nombre == "", "FALLA", "OK")
print(tickers, row.names = FALSE)
write.csv(tickers, ruta("data", "raw", "log_tickers_futuros.csv"), row.names = FALSE)

opt <- c("periodicitySelection" = "DAILY", "nonTradingDayFillOption" = "ACTIVE_DAYS_ONLY")
datos <- do.call(rbind, lapply(seq_len(nrow(tickers)), function(i) {
  t <- tickers[i, ]; if (t$estado != "OK") return(NULL)
  message("  bdh: ", t$ticker)
  d <- tryCatch(bdh(t$ticker, "PX_LAST", start.date = as.Date("1988-01-01"), end.date = Sys.Date(), options = opt),
                error = function(e) { message("    error: ", conditionMessage(e)); NULL })
  if (is.null(d) || !nrow(d)) return(NULL)
  data.frame(fecha = as.Date(d$date), ticker = t$ticker, var = t$var, nombre = t$nombre,
             valor = as.numeric(d$PX_LAST), fecha_descarga = as.character(Sys.Date()))
}))
datos <- datos[!is.na(datos$valor), ]
archivo <- ruta("data", "raw", "bloomberg_futuros.csv")
write.csv(datos, archivo, row.names = FALSE)

print(do.call(rbind, lapply(split(datos, datos$var), function(d)
  data.frame(var = d$var[1], n = nrow(d), desde = min(d$fecha), hasta = max(d$fecha), ultimo = tail(d$valor, 1)))),
  row.names = FALSE)
blpDisconnect(con)

# Mensaje final (se omite cuando corre dentro de actualizar_datos.R)
if (!isTRUE(getOption("vtf_lote")))
  cat("\nListo. Datos guardados en data/raw/.\n",
      "Para subirlos a GitHub: doble clic en subir_datos.bat (carpeta var-tasas-fed).\n\n", sep = "")
