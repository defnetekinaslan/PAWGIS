CREATE OR REPLACE VIEW analysis.province_service_summary AS
SELECT
    p.area_id,
    p.area_name AS province_name,
    p.population_2025,

    COUNT(f.facility_id) FILTER (
        WHERE f.facility_type = 'animal_shelter'
    ) AS shelter_count,

    COUNT(f.facility_id) FILTER (
        WHERE f.facility_type = 'veterinary_clinic'
    ) AS veterinary_count,

    p.geom

FROM analysis.administrative_areas p

LEFT JOIN analysis.administrative_areas a
    ON COALESCE(a.parent_area_id, a.area_id) = p.area_id

LEFT JOIN analysis.facilities f
    ON f.area_id = a.area_id

WHERE p.area_level = 'province'

GROUP BY p.area_id, p.area_name,
         p.population_2025, p.geom;