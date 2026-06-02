WITH source AS (
    SELECT * FROM {{ source('raw', 'asian_countries') }}
),

cleaned AS (
    SELECT
        id,
        UPPER(name)                              AS country_name,
        population,
        area,
        subregion,
        capital,
        ROUND(population / 1000000.0, 2)         AS population_millions,
        ROUND(area / 1000.0, 2)                  AS area_thousands_km2
    FROM source
    WHERE population > 0
)

SELECT * FROM cleaned