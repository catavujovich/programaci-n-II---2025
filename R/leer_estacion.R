leer_estacion <- function(id, ruta) {
  
  url <- paste0(
    "https://raw.githubusercontent.com/rse-r/intro-programacion/main/datos/",
    id,
    ".csv"
  )
  
  download.file(url, destfile = ruta)
  
  datos <- readr::read_csv(ruta)
  
  return(datos)
}