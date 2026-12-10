#' Tabla resumen de temperatura
#'
#' Genera una tabla con las medidas resumen de la temperatura de
#' abrigo a 150 cm para una o mas estaciones meteorologicas.
#' Descarga los datos si los archivos no existen y calcula las
#' medidas resumen para cada estacion.
#'
#' @param estaciones Vector de caracteres con los identificadores
#'   de las estaciones meteorologicas.
#' @param carpeta Cadena de caracteres que indica la carpeta donde
#'   se guardan los archivos CSV. Por defecto es "datos".
#'
#' @return Un tibble con la cantidad de observaciones validas,
#'   el minimo, el maximo, la media, la mediana y la desviacion
#'   estandar de la temperatura para cada estacion.
#'
#' @export
#'
#' @examples
#' \dontrun{
#' tabla_resumen_temperatura("NH0437")
#' tabla_resumen_temperatura(c("NH0437", "NH0472"))
#' tabla_resumen_temperatura(c("NH0437", "NH0472"),
#'                          carpeta = "data-raw")
#' }

tabla_resumen_temperatura <- function(estaciones, carpeta = "datos") {
  
  # Lista donde guardar los datos
  datos_lista <- list()
  
  for (id in estaciones) {
    
    ruta_archivo <- file.path(carpeta, paste0(id, ".csv"))
    datos <- leer_estacion(id, ruta_archivo)
    
    # Agrego columna con nombre de estacion
    datos$estacion <- id
    
    datos_lista[[id]] <- datos
  }
  
  # Combinar datos
  datos_combinados <- dplyr::bind_rows(datos_lista)
  
  # Transformar a formato largo
  datos_largos <- tidyr::pivot_longer(
    datos_combinados,
    cols = temperatura_abrigo_150cm,
    names_to = "variable",
    values_to = "valor"
  )
  
  # Crear tabla resumen por estacion
  resumen <- datos_largos %>%
    dplyr::group_by(estacion) %>%
    dplyr::summarise(
      n = sum(!is.na(valor)),
      minimo = min(valor, na.rm = TRUE),
      maximo = max(valor, na.rm = TRUE),
      media = mean(valor, na.rm = TRUE),
      mediana = median(valor, na.rm = TRUE),
      sd = sd(valor, na.rm = TRUE),
      .groups = "drop"
    )
  
  return(resumen)
}