
# F1 Weather Analysis | 2018–2023

## Sobre el proyecto

¿Qué nos pueden decir las condiciones meteorológicas sobre el entorno en el que se desarrolla una carrera de Fórmula 1?

Este proyecto analiza 18.214 observaciones meteorológicas de las temporadas 2018–2023 para explorar patrones de temperatura, humedad, lluvia y condiciones de pista.

El objetivo fue transformar datos históricos en información comprensible, combinando análisis técnico con una perspectiva orientada al negocio del motorsport.

## Comprensión del negocio

En Fórmula 1, las condiciones meteorológicas forman parte del contexto operativo de cada evento. La temperatura ambiente, la temperatura de pista, la humedad y la lluvia son variables relevantes para comprender ese entorno.

El análisis se enfocó en preguntas concretas:

- ¿Cómo evolucionó la temperatura entre temporadas?
- ¿Qué diferencias existen entre condiciones lluviosas y secas?
- ¿Cómo se relacionan la humedad y la temperatura de pista?
- ¿Qué patrones pueden identificarse en los datos?

## Preparación e importación de datos

El proceso comenzó con un dataset meteorológico en formato CSV, revisado mediante Excel. Posteriormente, los datos se incorporaron a MySQL para realizar el análisis.

El proceso incluyó:

1. Revisión de la estructura y las columnas del archivo CSV.
2. Creación de la base de datos `f1_analisis`.
3. Creación de la tabla `f1_weather_2018_2023`.
4. Importación mediante `LOAD DATA LOCAL INFILE`.
5. Configuración de `local_infile` para habilitar la importación local.
6. Verificación de los registros mediante consultas SQL.

También se realizaron controles de calidad para identificar valores NULL y registros duplicados.

## Herramientas y habilidades

- **SQL / MySQL:** consultas, agregaciones, CTEs, funciones de ventana y validación de datos.
- **Power BI / DAX:** creación de métricas y dashboards interactivos.
- **Data Analysis:** análisis exploratorio, comparación de variables y correlaciones.
- **Business Understanding:** comprensión del contexto del motorsport y formulación de preguntas analíticas.
- **Comunicación:** interpretación de resultados, visualización de información y Data Storytelling.

## Principales hallazgos

- 18.214 observaciones analizadas.
- 7,39% de los registros correspondieron a condiciones de lluvia.
- Humedad promedio: 78,28 durante observaciones con lluvia vs. 52,56 sin lluvia.
- Temperatura promedio de pista: 24,27 °C con lluvia vs. 36,25 °C sin lluvia.
- Correlación positiva de 0,6534 entre temperatura ambiente y temperatura de pista.

Los porcentajes corresponden a observaciones individuales, no a carreras completas. Los resultados son descriptivos y no demuestran causalidad.

## Dashboards de Power BI

### Weather Overview

Visión general de las temporadas, indicadores meteorológicos y tendencias de temperatura.

![Weather Overview](Imagenes/Weather%20Overview.png)

### Rain & Weather Conditions

Comparación de condiciones lluviosas y secas, humedad y temperatura de pista.

![Rain & Weather Conditions](Imagenes/Rain%20%26%20Weather%20Conditions.png)

## Tecnologías

`MySQL` `SQL` `Power BI` `DAX` `EDA` `Data Visualization`

---

**Enfoque profesional:** Data Analytics · Business Understanding · Communication

**Dominio:** Motorsport Analytics | Formula 1
