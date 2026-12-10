#' Leer datos de una estacion meteorologica
#'
#' Descarga y lee los datos de una estacion meteorologica del INTA.
#' Si el archivo ya existe en la ruta indicada, lo lee directamente.
#' Si la carpeta no existe, la crea automaticamente.
#'
#' @param id_estacion Cadena de caracteres que identifica la estacion
#'   meteorologica. Los valores disponibles son NH0472, NH0910,
#'   NH0046, NH0098 y NH0437.
#' @param ruta Cadena de caracteres que indica la ruta donde
#'   se guardara el archivo CSV.
#'
#' @return Un tibble con los datos de la estacion meteorologica.
#'
#' @export
#'
#' @examples
#' \dontrun{
#' leer_estacion("NH0437", "data-raw/NH0437.csv")
#' leer_estacion("NH0472", "data-raw/NH0472.csv")
#' }

leer_estacion <- function(id_estacion, ruta) {
  
  # Lista de URLs disponibles
  urls <- list(
    NH0472 = "https://raw.githubusercontent.com/rse-r/intro-programacion/main/datos/NH0472.csv",
    NH0910 = "https://raw.githubusercontent.com/rse-r/intro-programacion/main/datos/NH0910.csv",
    NH0046 = "https://raw.githubusercontent.com/rse-r/intro-programacion/main/datos/NH0046.csv",
    NH0098 = "https://raw.githubusercontent.com/rse-r/intro-programacion/main/datos/NH0098.csv",
    NH0437 = "https://raw.githubusercontent.com/rse-r/intro-programacion/main/datos/NH0437.csv"
  )
  
  # Validacion del ID
  if (!id_estacion %in% names(urls)) {
    cli::cli_abort("El id de estacion '{id_estacion}' no es valido. Usa uno de: {toString(names(urls))}")
  }
  
  # URL correspondiente a la estacion
  url <- urls[[id_estacion]]
  
  # Carpeta donde se guarda
  directorio <- dirname(ruta)
  
  # Crear carpeta si no existe
  if (!dir.exists(directorio)) {
    cli::cli_inform("La carpeta '{directorio}' no existe. Se procede a crearla")
    dir.create(directorio, recursive = TRUE)
    cli::cli_inform("Carpeta '{directorio}' creada.")
  }
  
  # Descarga del archivo si no existe
  if (!file.exists(ruta)) {
    cli::cli_inform("El archivo no existe en la ruta indicada. Descargando datos de la estacion {id_estacion}")
    utils::download.file(url, ruta, mode = "wb")
    cli::cli_inform("Descarga completada en '{ruta}'.")
  } else {
    cli::cli_inform("El archivo ya existe en la ruta indicada. Leyendo archivo '{ruta}")
  }
  
  # Lectura del archivo (sin mostrar mensajes molestos)
  datos <- suppressWarnings(
    suppressMessages(
      readr::read_csv(
        ruta,
        show_col_types = FALSE,
        progress = FALSE
      )
    )
  )
  
  cli::cli_inform(
    "Lectura completada. El dataset de la estacion {id_estacion} tiene {nrow(datos)} filas y {ncol(datos)} columnas."
  )
  
  return(datos)
}