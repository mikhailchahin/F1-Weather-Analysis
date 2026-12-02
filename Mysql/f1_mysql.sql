-- ============================================================
-- PROYECTO: ANALISIS METEOROLOGICO DE FORMULA 1 (2018-2023)
-- BASE DE DATOS: f1_analisis
-- ============================================================

USE f1_analisis;

-- ============================================================
-- FASE 1: VALIDACION Y CALIDAD DE DATOS
-- ============================================================

-- 1. AÑOS DISPONIBLES EN EL DATASET
-- Identificar las temporadas incluidas.

SELECT DISTINCT Year
FROM f1_weather_2018_2023
ORDER BY Year;


-- 2. CANTIDAD DE REGISTROS POR AÑO
-- Comparar el volumen de observaciones por temporada.

SELECT
    Year,
    COUNT(*) AS total_registros
FROM f1_weather_2018_2023
GROUP BY Year
ORDER BY Year;


-- 3. ESTADISTICAS GENERALES DE TEMPERATURA AMBIENTE
-- Obtener promedio, mínimo y máximo.

SELECT
    ROUND(AVG(AirTemp), 2) AS temperatura_promedio,
    ROUND(MIN(AirTemp), 2) AS temperatura_minima,
    ROUND(MAX(AirTemp), 2) AS temperatura_maxima
FROM f1_weather_2018_2023;


-- 4. VALORES NULL POR COLUMNA
-- Identificar valores faltantes explícitamente representados como NULL.

SELECT
    SUM(CASE WHEN `Time` IS NULL THEN 1 ELSE 0 END) AS time_null,
    SUM(CASE WHEN AirTemp IS NULL THEN 1 ELSE 0 END) AS airtemp_null,
    SUM(CASE WHEN Humidity IS NULL THEN 1 ELSE 0 END) AS humidity_null,
    SUM(CASE WHEN Pressure IS NULL THEN 1 ELSE 0 END) AS pressure_null,
    SUM(CASE WHEN Rainfall IS NULL THEN 1 ELSE 0 END) AS rainfall_null,
    SUM(CASE WHEN TrackTemp IS NULL THEN 1 ELSE 0 END) AS tracktemp_null,
    SUM(CASE WHEN WindDirection IS NULL THEN 1 ELSE 0 END) AS winddirection_null,
    SUM(CASE WHEN WindSpeed IS NULL THEN 1 ELSE 0 END) AS windspeed_null,
    SUM(CASE WHEN `Round Number` IS NULL THEN 1 ELSE 0 END) AS round_null,
    SUM(CASE WHEN Year IS NULL THEN 1 ELSE 0 END) AS year_null
FROM f1_weather_2018_2023;


-- 5. IDENTIFICACION DE GRUPOS DUPLICADOS
-- Agrupar usando todas las columnas para detectar registros idénticos.

SELECT
    COUNT(*) AS grupos_duplicados,
    SUM(cantidad) AS registros_en_grupos_duplicados
FROM (
    SELECT
        `Time`,
        AirTemp,
        Humidity,
        Pressure,
        Rainfall,
        TrackTemp,
        WindDirection,
        WindSpeed,
        `Round Number`,
        Year,
        COUNT(*) AS cantidad
    FROM f1_weather_2018_2023
    GROUP BY
        `Time`,
        AirTemp,
        Humidity,
        Pressure,
        Rainfall,
        TrackTemp,
        WindDirection,
        WindSpeed,
        `Round Number`,
        Year
    HAVING COUNT(*) > 1
) AS duplicados;


-- 6. FRECUENCIA DE LOS GRUPOS DUPLICADOS
-- Comprobar cuántas veces aparece cada combinación duplicada.

SELECT
    cantidad,
    COUNT(*) AS numero_de_grupos
FROM (
    SELECT
        `Time`,
        AirTemp,
        Humidity,
        Pressure,
        Rainfall,
        TrackTemp,
        WindDirection,
        WindSpeed,
        `Round Number`,
        Year,
        COUNT(*) AS cantidad
    FROM f1_weather_2018_2023
    GROUP BY
        `Time`,
        AirTemp,
        Humidity,
        Pressure,
        Rainfall,
        TrackTemp,
        WindDirection,
        WindSpeed,
        `Round Number`,
        Year
    HAVING COUNT(*) > 1
) AS duplicados
GROUP BY cantidad
ORDER BY cantidad;


-- ============================================================
-- FASE 2: ANALISIS EXPLORATORIO (EDA)
-- ============================================================

-- 7. TEMPERATURA AMBIENTE PROMEDIO POR AÑO
-- Comparar temporadas y calcular la variación interanual.

WITH temperaturas_anuales AS (
    SELECT
        Year,
        ROUND(AVG(AirTemp), 2) AS temperatura_promedio
    FROM f1_weather_2018_2023
    GROUP BY Year
),

comparacion_anual AS (
    SELECT
        Year,
        temperatura_promedio,
        LAG(temperatura_promedio) OVER (ORDER BY Year)
            AS temperatura_anterior
    FROM temperaturas_anuales
)

SELECT
    Year,
    temperatura_promedio,
    temperatura_anterior,
    ROUND(
        ((temperatura_promedio - temperatura_anterior)
        / temperatura_anterior) * 100,
        2
    ) AS variacion_porcentual
FROM comparacion_anual
ORDER BY Year;


-- 8. DISTRIBUCION DE REGISTROS SEGUN LLUVIA
-- Contar las observaciones con lluvia y sin lluvia.

SELECT
    Rainfall,
    COUNT(*) AS cantidad_registros
FROM f1_weather_2018_2023
GROUP BY Rainfall
ORDER BY cantidad_registros DESC;


-- 9. DISTRIBUCION PORCENTUAL SEGUN LLUVIA
-- Calcular la proporción de cada categoría sobre el total.

WITH lluvia AS (
    SELECT
        Rainfall,
        COUNT(*) AS cantidad_registros
    FROM f1_weather_2018_2023
    GROUP BY Rainfall
)

SELECT
    Rainfall,
    cantidad_registros,
    SUM(cantidad_registros) OVER() AS total_registros,
    ROUND(
        (cantidad_registros / SUM(cantidad_registros) OVER()) * 100,
        2
    ) AS porcentaje
FROM lluvia
ORDER BY cantidad_registros DESC;


-- 10. HUMEDAD PROMEDIO SEGUN CONDICION DE LLUVIA
-- Comparar la humedad promedio entre ambas categorías.

SELECT
    Rainfall,
    ROUND(AVG(Humidity), 2) AS humedad_promedio
FROM f1_weather_2018_2023
GROUP BY Rainfall;


-- 11. DIFERENCIA DE HUMEDAD ENTRE CATEGORIAS
-- Separar los promedios en columnas y calcular su diferencia.

WITH humedad AS (
    SELECT
        Rainfall,
        ROUND(AVG(Humidity), 2) AS humedad_promedio
    FROM f1_weather_2018_2023
    GROUP BY Rainfall
)

SELECT
    MAX(CASE
        WHEN Rainfall = 'True' THEN humedad_promedio
    END) AS humedad_con_lluvia,

    MAX(CASE
        WHEN Rainfall = 'False' THEN humedad_promedio
    END) AS humedad_sin_lluvia,

    ROUND(
        MAX(CASE
            WHEN Rainfall = 'True' THEN humedad_promedio
        END) -
        MAX(CASE
            WHEN Rainfall = 'False' THEN humedad_promedio
        END),
        2
    ) AS diferencia_humedad
FROM humedad;


-- ============================================================
-- FASE 3: RELACIONES ENTRE VARIABLES METEOROLOGICAS
-- ============================================================

-- 12. AIR TEMP VS TRACK TEMP
-- Comparar ambas temperaturas y calcular sus diferencias.

SELECT
    ROUND(AVG(AirTemp), 2) AS temperatura_ambiente_promedio,
    ROUND(AVG(TrackTemp), 2) AS temperatura_pista_promedio,
    ROUND(AVG(TrackTemp - AirTemp), 2) AS diferencia_promedio,
    ROUND(MIN(TrackTemp - AirTemp), 2) AS diferencia_minima,
    ROUND(MAX(TrackTemp - AirTemp), 2) AS diferencia_maxima
FROM f1_weather_2018_2023;


-- 13. CORRELACION ENTRE AIR TEMP Y TRACK TEMP
-- Calcular la correlación de Pearson mediante su fórmula matemática.

SELECT
    ROUND(
        (
            AVG(AirTemp * TrackTemp) -
            AVG(AirTemp) * AVG(TrackTemp)
        ) /
        (
            STDDEV_POP(AirTemp) *
            STDDEV_POP(TrackTemp)
        ),
        4
    ) AS correlacion_airtemp_tracktemp
FROM f1_weather_2018_2023;


-- 14. WIND SPEED VS RAINFALL
-- Comparar velocidad promedio y extremos del viento por categoría.

SELECT
    Rainfall,
    COUNT(*) AS cantidad_registros,
    ROUND(AVG(WindSpeed), 2) AS velocidad_viento_promedio,
    ROUND(MIN(WindSpeed), 2) AS velocidad_viento_minima,
    ROUND(MAX(WindSpeed), 2) AS velocidad_viento_maxima
FROM f1_weather_2018_2023
GROUP BY Rainfall
ORDER BY Rainfall;


-- 15. RAINFALL VS TRACK TEMP
-- Comparar temperatura de pista según la presencia de lluvia.

SELECT
    Rainfall,
    COUNT(*) AS cantidad_registros,
    ROUND(AVG(TrackTemp), 2) AS temperatura_pista_promedio,
    ROUND(MIN(TrackTemp), 2) AS temperatura_pista_minima,
    ROUND(MAX(TrackTemp), 2) AS temperatura_pista_maxima
FROM f1_weather_2018_2023
GROUP BY Rainfall
ORDER BY Rainfall;