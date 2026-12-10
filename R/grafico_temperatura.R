#' Grafico de temperatura media mensual
#'
#' Genera un grafico de lineas que muestra la temperatura media
#' mensual de abrigo a 150 cm para una o mas estaciones meteorologicas.
#' Permite personalizar los colores y el titulo del grafico.
#' Los valores faltantes se reemplazan por la media mensual
#' de la estacion, cuando esta se puede calcular.
#'
#' @param datos Data.frame con los datos de una o mas estaciones
#'   meteorologicas. Debe contener las columnas id, fecha y
#'   temperatura_abrigo_150cm.
#' @param colores Vector de caracteres con los colores que se
#'   utilizaran en el grafico. Por defecto es NULL, por lo que
#'   se generan automaticamente.
#' @param titulo Cadena de caracteres que indica el titulo
#'   del grafico. Por defecto es "Temperatura".
#'
#' @return Un objeto ggplot que muestra la temperatura media
#'   mensual para cada estacion meteorologica.
#'
#' @export
#'
#' @examples
#' \dontrun{
#' datos <- leer_estacion("NH0437", "data-raw/NH0437.csv")
#'
#' grafico_temperatura_mensual(datos)
#'
#' grafico_temperatura_mensual(datos, colores = "blue")
#'
#' grafico_temperatura_mensual(
#'   datos,
#'   colores = "red",
#'   titulo = "Temperatura mensual NH0437"
#' )
#' }

grafico_temperatura_mensual <- function(datos, colores = NULL, titulo = "Temperatura") {
  
  # Asegurar formato correcto de fecha y crear Mes y Estacion
  datos <- datos %>%
    dplyr::mutate(
      fecha = as.Date(fecha),
      Mes = lubridate::floor_date(fecha, "month"),
      Estacion = id
    )
  
  # Reemplazar NA por la media mensual de la estacion
  datos <- datos %>%
    dplyr::group_by(Estacion, Mes) %>%
    dplyr::mutate(
      temperatura_abrigo_150cm = ifelse(
        is.na(temperatura_abrigo_150cm),
        mean(temperatura_abrigo_150cm, na.rm = TRUE),
        temperatura_abrigo_150cm
      )
    ) %>%
    dplyr::ungroup()
  
  # Calcular temperatura media mensual por estacion
  temp_mensual <- datos %>%
    dplyr::group_by(Estacion, Mes) %>%
    dplyr::summarise(
      `Temperatura media (deg C)` = mean(temperatura_abrigo_150cm, na.rm = TRUE),
      .groups = "drop"
    )
  
  # Si no pasan colores, generar uno por estacion
  if (is.null(colores)) {
    estaciones <- unique(temp_mensual$Estacion)
    colores <- grDevices::rainbow(length(estaciones))
  }
  
  # Crear grafico
  g <- ggplot2::ggplot(
    temp_mensual,
    ggplot2::aes(
      x = Mes,
      y = `Temperatura media (deg C)`,
      color = Estacion
    )
  ) +
    ggplot2::geom_line(linewidth = 1.1) +
    ggplot2::geom_point(size = 2) +
    ggplot2::scale_color_manual(values = colores) +
    ggplot2::labs(
      x = "Mes",
      y = "Temperatura media (deg C)",
      title = titulo,
      color = "Estacion"
    ) +
    ggplot2::theme_minimal(base_size = 12) +
    ggplot2::theme(
      plot.title = ggplot2::element_text(hjust = 0.5, face = "bold"),
      legend.position = "bottom"
    )
  
  cli::cli_inform("Grafico generado correctamente.")
  return(g)
}