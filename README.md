# Análisis del comportamiento de los delitos informáticos en Bogotá (2015–2025)

Proyecto de grado — Especialización en Analítica de Datos (CUN), línea de profundización en Responsabilidad Social.

**Autoras:** Magaly Camargo Forigua y Allison María Ramírez Fierro.

## Fuente oficial de datos
- Portal: Datos Abiertos Colombia — Ministerio de Defensa Nacional (`4v6r-wu98`)
- Enlace: https://www.datos.gov.co/Seguridad-y-Defensa/DELITOS-INFORM-TICOS/4v6r-wu98
- Universo analizado: Bogotá (`COD_MUNI = 11001`), periodo 2015–2025 (`137.069` filas crudas, **`138.095` denuncias reales** consolidadas en `20.486` registros).

## Estructura del repositorio
- `etl_delitos_bogota.ktr`: flujo ETL en Pentaho Data Integration (`Sort rows` + `Group by` con `SUM(CANTIDAD)`).
- `01_modelo_estrella.sql`: creación del esquema estrella en MySQL 8.0 (`dim_tipologia_1273` y `fact_delitos_bogota`).
- `02_consultas_caracterizacion.sql`: consultas de validación y caracterización descriptiva.
- `fact_delitos_bogota.csv`: tabla de hechos consolidada exportada desde MySQL (`20.486` filas, `138.095` denuncias).
- `analisis_estadistico_ciberdelitos.R`: script en R base (`R 4.6.0`, RStudio) para pruebas Shapiro-Wilk, Kruskal-Wallis, U de Mann-Whitney con corrección de Bonferroni (`α = 0,0167`) y generación de gráfico.
- `boxplot_hitos_bogota.png`: diagrama de cajas y bigotes por periodo hito.

## Reproducción rápida
1. Ejecutar `etl_delitos_bogota.ktr` en Pentaho PDI sobre el archivo descargado de Datos Abiertos.
2. Ejecutar `01_modelo_estrella.sql` y `02_consultas_caracterizacion.sql` en MySQL 8.0.
3. Abrir `analisis_estadistico_ciberdelitos.R` en RStudio (sin paquetes externos) apuntando a `fact_delitos_bogota.csv` y ejecutar el script completo.
