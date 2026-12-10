
# catalinavujovich

## Descripción

El paquete `catalinavujovich` permite descargar, leer, analizar y
visualizar datos de distintas estaciones meteorológicas.

Su objetivo es facilitar el análisis de temperaturas mediante la
generación de tablas resumen y gráficos de temperatura media mensual.

## Instalación

Para instalar el paquete desde GitHub:

``` r
devtools::install_github("catavujovich/catalinavujovich")
```

## Cargar el paquete

``` r
library(catalinavujovich)
```

## Funciones principales

El paquete cuenta con tres funciones principales:

- `leer_estacion()`: descarga y lee los datos de una estación
  meteorológica.
- `tabla_resumen_temperatura()`: calcula medidas estadísticas de
  temperatura para una o más estaciones.
- `grafico_temperatura_mensual()`: genera un gráfico de temperatura
  media mensual.

## Datos incluidos

El paquete incluye el conjunto de datos `datos_meteorologicos`, que
contiene registros de cinco estaciones meteorológicas:

- NH0472
- NH0910
- NH0046
- NH0098
- NH0437

``` r
head(datos_meteorologicos)
```

    ## # A tibble: 6 × 35
    ##   id     fecha      temperatura_abrigo_150cm temperatura_abrigo_150cm_max…¹ temperatura_abrigo_1…² temperatura_intemper…³ temperatura_intemper…⁴
    ##   <chr>  <date>                        <dbl>                          <dbl>                  <dbl>                  <dbl>                  <dbl>
    ## 1 NH0472 1961-07-01                     11.1                           13.4                    8.8                     NA                     NA
    ## 2 NH0472 1961-07-02                      5.5                           10.5                    0.5                     NA                     NA
    ## 3 NH0472 1961-07-03                      6                             10.8                    1.2                     NA                     NA
    ## 4 NH0472 1961-07-04                     NA                             NA                      7                       NA                     NA
    ## 5 NH0472 1961-07-05                     12.4                           14.8                   10                       NA                     NA
    ## 6 NH0472 1961-07-06                     11                             16.5                    5.5                     NA                     NA
    ## # ℹ abbreviated names: ¹​temperatura_abrigo_150cm_maxima, ²​temperatura_abrigo_150cm_minima, ³​temperatura_intemperie_5cm_minima,
    ## #   ⁴​temperatura_intemperie_50cm_minima
    ## # ℹ 28 more variables: temperatura_suelo_5cm_media <dbl>, temperatura_suelo_10cm_media <dbl>, temperatura_inte_5cm <lgl>,
    ## #   temperatura_intemperie_150cm_minima <lgl>, humedad_suelo <lgl>, precipitacion_pluviometrica <dbl>, granizo <dbl>, nieve <dbl>,
    ## #   heliofania_efectiva <dbl>, heliofania_relativa <dbl>, tesion_vapor_media <dbl>, humedad_media <lgl>, humedad_media_8_14_20 <dbl>,
    ## #   rocio_medio <dbl>, duracion_follaje_mojado <dbl>, velocidad_viento_200cm_media <dbl>, direccion_viento_200cm <lgl>,
    ## #   velocidad_viento_1000cm_media <dbl>, direccion_viento_1000cm <chr>, velocidad_viento_maxima <lgl>, presion_media <dbl>, …

## Ejemplos de uso

### Leer datos de una estación

``` r
datos <- leer_estacion("NH0437", "datos/NH0437.csv")
head(datos)
```

### Generar una tabla resumen

``` r
tabla_resumen_temperatura(c("NH0437", "NH0472"))
```

### Generar un gráfico de temperatura mensual

``` r
grafico_temperatura_mensual(datos_meteorologicos)
```

    ## Grafico generado correctamente.

    ## Warning: Removed 1 row containing missing values or values outside the scale range (`geom_line()`).

    ## Warning: Removed 11 rows containing missing values or values outside the scale range (`geom_point()`).

![](README_files/figure-gfm/unnamed-chunk-6-1.png)<!-- -->

### Personalizar el gráfico

``` r
grafico_temperatura_mensual(
  datos_meteorologicos,
  colores = c("red", "blue", "green", "orange", "purple"),
  titulo = "Temperatura media mensual"
)
```

    ## Grafico generado correctamente.

    ## Warning: Removed 1 row containing missing values or values outside the scale range (`geom_line()`).

    ## Warning: Removed 11 rows containing missing values or values outside the scale range (`geom_point()`).

![](README_files/figure-gfm/unnamed-chunk-7-1.png)<!-- -->

## Documentación

Para consultar la documentación de las funciones:

``` r
?leer_estacion
?tabla_resumen_temperatura
?grafico_temperatura_mensual
?datos_meteorologicos
```

El paquete también cuenta con una viñeta que explica detalladamente cómo
utilizar sus funciones.

## Autora

Catalina Vujovich.

Licenciatura en Ciencia de Datos.

Universidad Austral.
