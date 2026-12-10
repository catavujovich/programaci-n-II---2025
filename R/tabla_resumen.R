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