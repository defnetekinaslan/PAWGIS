BEGIN;

-- Prevent duplicate imports
CREATE UNIQUE INDEX IF NOT EXISTS idx_area_source
ON analysis.administrative_areas (area_level, source_id);

-- Import provinces
INSERT INTO analysis.administrative_areas (
    area_name,
    area_level,
    province_code,
    source_id,
    population_2025,
    reference_year,
    data_origin,
    geom
)
SELECT
    shapename,
    'province',
    shapeiso,
    shapeid,
    turkey_population_2025_population_2025::INTEGER,
    2026,
    'geoBoundaries and TUIK',
    ST_Multi(geom)
FROM raw.provinces
ON CONFLICT (area_level, source_id) DO NOTHING;

-- Import districts
INSERT INTO analysis.administrative_areas (
    parent_area_id,
    area_name,
    area_level,
    province_code,
    source_id,
    reference_year,
    data_origin,
    geom
)
SELECT
    p.area_id,
    d.shapename,
    'district',
    p.province_code,
    d.shapeid,
    2021,
    'geoBoundaries',
    ST_Multi(d.geom)
FROM raw.districts d
JOIN analysis.administrative_areas p
    ON d.adm1_id = p.source_id
    AND p.area_level = 'province'
ON CONFLICT (area_level, source_id) DO NOTHING;

CREATE INDEX IF NOT EXISTS idx_areas_geom
ON analysis.administrative_areas
USING GIST (geom);

COMMIT;