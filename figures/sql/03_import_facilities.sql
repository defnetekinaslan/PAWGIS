BEGIN;

CREATE UNIQUE INDEX IF NOT EXISTS idx_facility_source
ON analysis.facilities (facility_type, source_id);

WITH source_facilities AS (
    SELECT
        NULLIF(TRIM(name), '') AS facility_name,
        'animal_shelter' AS facility_type,
        COALESCE(NULLIF("@id", ''), id::TEXT) AS source_id,
        geom
    FROM raw.animal_shelters

    UNION ALL

    SELECT
        NULLIF(TRIM(name), '') AS facility_name,
        'veterinary_clinic' AS facility_type,
        COALESCE(NULLIF("@id", ''), id::TEXT) AS source_id,
        geom
    FROM raw.veterinary_clinics
)

INSERT INTO analysis.facilities (
    area_id,
    facility_name,
    facility_type,
    source_id,
    capacity,
    capacity_source,
    data_origin,
    source_date,
    geom
)
SELECT
    COALESCE(d.area_id, p.area_id),
    f.facility_name,
    f.facility_type,
    f.source_id,
    NULL,
    NULL,
    'OpenStreetMap',
    DATE '2026-12-22',
    f.geom
FROM source_facilities f

JOIN LATERAL (
    SELECT a.area_id
    FROM analysis.administrative_areas a
    WHERE a.area_level = 'province'
    AND ST_Covers(a.geom, f.geom)
    ORDER BY a.area_id
    LIMIT 1
) p ON TRUE

LEFT JOIN LATERAL (
    SELECT a.area_id
    FROM analysis.administrative_areas a
    WHERE a.area_level = 'district'
    AND a.parent_area_id = p.area_id
    AND ST_Covers(a.geom, f.geom)
    ORDER BY a.area_id
    LIMIT 1
) d ON TRUE

ON CONFLICT (facility_type, source_id) DO NOTHING;

CREATE INDEX IF NOT EXISTS idx_facilities_geom
ON analysis.facilities
USING GIST (geom);

COMMIT;