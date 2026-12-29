USE db_ciberdelitos_bogota;

-- 1. Verificación total 
SELECT COUNT(*) AS filas, SUM(total_casos) AS total_denuncias
FROM fact_delitos_bogota;

-- 2. Evolución anual (2015-2025)
SELECT anio, SUM(total_casos) AS denuncias
FROM fact_delitos_bogota
GROUP BY anio
ORDER BY anio;

-- 3. Tipologías Ley 1273 + Constructo (Objetivo 1)
SELECT d.cod_articulo, d.nombre_corto, d.dimension_constructo,
       SUM(f.total_casos) AS denuncias,
       ROUND(SUM(f.total_casos) * 100.0 / (SELECT SUM(total_casos) FROM fact_delitos_bogota), 2) AS porcentaje
FROM fact_delitos_bogota f
JOIN dim_tipologia_1273 d ON f.cod_articulo = d.cod_articulo
GROUP BY d.cod_articulo, d.nombre_corto, d.dimension_constructo
ORDER BY denuncias DESC;

-- 4. Estacionalidad por mes (para detectar picos anuales)
SELECT mes, SUM(total_casos) AS denuncias
FROM fact_delitos_bogota
GROUP BY mes
ORDER BY mes;
---
SELECT anio, COUNT(*) AS filas_mysql, SUM(total_casos) AS denuncias_mysql
FROM db_ciberdelitos_bogota.fact_delitos_bogota
GROUP BY anio
ORDER BY anio;