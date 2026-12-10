## code to prepare `datos_meteorologicos` dataset goes here

usethis::use_data(datos_meteorologicos, overwrite = TRUE)
NH0472 <- readr::read_csv("data-raw/NH0472.csv")
NH0910 <- readr::read_csv("data-raw/NH0910.csv")
NH0046 <- readr::read_csv("data-raw/NH0046.csv")
NH0098 <- readr::read_csv("data-raw/NH0098.csv")
NH0437 <- readr::read_csv("data-raw/NH0437.csv")

datos_meteorologicos <- dplyr::bind_rows(
  NH0472,
  NH0910,
  NH0046,
  NH0098,
  NH0437
)

usethis::use_data(datos_meteorologicos, overwrite = TRUE)