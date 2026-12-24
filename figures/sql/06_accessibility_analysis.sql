CREATE MATERIALIZED VIEW IF NOT EXISTS
analysis.district_accessibility AS

WITH district_points AS MATERIALIZED (
    SELECT
        a.area_id,
        a.area_name AS district_name,
        p.area_name AS province_name,
        ST_PointOnSurface(a.geom) AS reference_point,
        a.geom
    FROM analysis.administrative_areas a
    JOIN analysis.administrative_areas p
        ON p.area_id = a.parent_area_id
    WHERE a.area_level = 'district'
)

SELECT
    d.area_id,
    d.district_name,
    d.province_name,

    s.facility_name AS nearest_shelter,

    ROUND(
        (s.distance_m / 1000)::NUMERIC, 2
    ) AS shelter_distance_km,

    v.facility_name AS nearest_veterinary,

    ROUND(
        (v.distance_m / 1000)::NUMERIC, 2
    ) AS veterinary_distance_km,

    d.geom

FROM district_points d

LEFT JOIN LATERAL (
    SELECT
        f.facility_name,
        ST_Distance(
            d.reference_point::GEOGRAPHY,
            f.geom::GEOGRAPHY
        ) AS distance_m
    FROM analysis.facilities f
    WHERE f.facility_type = 'animal_shelter'
    ORDER BY distance_m
    LIMIT 1
) s ON TRUE

LEFT JOIN LATERAL (
    SELECT
        f.facility_name,
        ST_Distance(
            d.reference_point::GEOGRAPHY,
            f.geom::GEOGRAPHY
        ) AS distance_m
    FROM analysis.facilities f
    WHERE f.facility_type = 'veterinary_clinic'
    ORDER BY distance_m
    LIMIT 1
) v ON TRUE;