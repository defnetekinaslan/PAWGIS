CREATE OR REPLACE VIEW analysis.selected_shelter_candidate AS

SELECT
    area_id,
    province_name,
    district_name,
    newly_covered_districts,
    geom::GEOMETRY(POINT, 4326) AS geom
FROM analysis.shelter_candidate_scores
ORDER BY newly_covered_districts DESC,
         current_distance_km DESC,
         area_id
LIMIT 1;


CREATE OR REPLACE VIEW analysis.shelter_coverage_scenario AS

SELECT
    d.area_id,
    d.province_name,
    d.district_name,
    d.shelter_distance_km,

    CASE
        WHEN d.shelter_distance_km IS NULL
            THEN 'No data'

        WHEN d.shelter_distance_km <= 50
            THEN 'Existing coverage'

        WHEN ST_DWithin(
            ST_PointOnSurface(d.geom)::GEOGRAPHY,
            c.geom::GEOGRAPHY,
            50000
        )
            THEN 'New coverage'

        ELSE 'Outside coverage'

    END AS coverage_status,

    d.geom::GEOMETRY(MULTIPOLYGON, 4326) AS geom

FROM analysis.district_accessibility d

CROSS JOIN analysis.selected_shelter_candidate c;