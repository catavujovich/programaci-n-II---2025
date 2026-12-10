## code to prepare `DATASET` dataset goes here

usethis::use_data(DATASET, overwrite = TRUE)

download.file(
  "https://raw.githubusercontent.com/rse-r/intro-programacion/main/datos/metadatos_completos.csv",
  "data-raw/metadatos_completos.csv"
)

download.file(
  "https://raw.githubusercontent.com/rse-r/intro-programacion/main/datos/NH0472.csv",
  "data-raw/NH0472.csv"
)

download.file(
  "https://raw.githubusercontent.com/rse-r/intro-programacion/main/datos/NH0910.csv",
  "data-raw/NH0910.csv"
)

download.file(
  "https://raw.githubusercontent.com/rse-r/intro-programacion/main/datos/NH0046.csv",
  "data-raw/NH0046.csv"
)

download.file(
  "https://raw.githubusercontent.com/rse-r/intro-programacion/main/datos/NH0098.csv",
  "data-raw/NH0098.csv"
)

download.file(
  "https://raw.githubusercontent.com/rse-r/intro-programacion/main/datos/NH0437.csv",
  "data-raw/NH0437.csv"
)