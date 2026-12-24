CREATE MATERIALIZED VIEW IF NOT EXISTS
analysis.shelter_candidate_scores AS

WITH underserved AS MATERIALIZED (
    SELECT
        area_id,
        province_name,
        district_name,
        shelter_distance_km,
        ST_PointOnSurface(geom) AS point_geom
    FROM analysis.district_accessibility
    WHERE shelter_distance_km > 50
)

SELECT
    c.area_id,
    c.province_name,
    c.district_name,
    c.shelter_distance_km AS current_distance_km,
    COUNT(t.area_id) AS newly_covered_districts,
    c.point_geom AS geom

FROM underserved c

JOIN underserved t
ON ST_DWithin(
    c.point_geom::GEOGRAPHY,
    t.point_geom::GEOGRAPHY,
    50000
)

GROUP BY
    c.area_id,
    c.province_name,
    c.district_name,
    c.shelter_distance_km,
    c.point_geom;