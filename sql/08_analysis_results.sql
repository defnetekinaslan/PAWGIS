-- Query 1: Facility distribution by province

SELECT
    province_name,
    shelter_count,
    veterinary_count
FROM analysis.province_service_summary
ORDER BY shelter_count DESC;


-- Query 2: Facilities per 100,000 inhabitants

SELECT
    province_name,
    population_2025,
    ROUND(
        shelter_count * 100000.0 /
        NULLIF(population_2025, 0), 2
    ) AS shelters_per_100k,
    ROUND(
        veterinary_count * 100000.0 /
        NULLIF(population_2025, 0), 2
    ) AS veterinarians_per_100k
FROM analysis.province_service_summary
ORDER BY shelters_per_100k;


-- Query 3: Provinces without mapped shelters

SELECT
    province_name,
    population_2025,
    shelter_count
FROM analysis.province_service_summary
WHERE shelter_count = 0
ORDER BY population_2025 DESC;


-- Query 4: District accessibility

SELECT
    province_name,
    district_name,
    shelter_distance_km,
    veterinary_distance_km
FROM analysis.district_accessibility
WHERE shelter_distance_km IS NOT NULL
ORDER BY shelter_distance_km DESC
LIMIT 20;


-- Query 5: Best candidate locations

SELECT
    province_name,
    district_name,
    current_distance_km,
    newly_covered_districts
FROM analysis.shelter_candidate_scores
ORDER BY newly_covered_districts DESC,
         current_distance_km DESC,
         area_id
LIMIT 10;


-- Query 6: Coverage improvement

WITH best AS (
    SELECT *
    FROM analysis.shelter_candidate_scores
    ORDER BY newly_covered_districts DESC,
             current_distance_km DESC,
             area_id
    LIMIT 1
),

stats AS (
    SELECT
        COUNT(shelter_distance_km) AS total,
        COUNT(*) FILTER (
            WHERE shelter_distance_km <= 50
        ) AS covered_before
    FROM analysis.district_accessibility
)

SELECT
    province_name,
    district_name,
    total,
    covered_before,
    newly_covered_districts,
    covered_before + newly_covered_districts
        AS covered_after,
    ROUND(
        100.0 * covered_before /
        NULLIF(total, 0), 2
    ) AS coverage_before_pct,
    ROUND(
        100.0 *
        (covered_before + newly_covered_districts) /
        NULLIF(total, 0), 2
    ) AS coverage_after_pct
FROM stats
CROSS JOIN best;


-- Query 7: Synthetic service and observation records

SELECT
    s.service_id,
    u.username,
    f.facility_name,
    o.species,
    o.animal_count,
    s.service_type,
    s.status,
    s.data_origin
FROM test_data.service_records s
JOIN test_data.users u
    ON s.user_id = u.user_id
JOIN test_data.facilities f
    ON s.facility_id = f.facility_id
LEFT JOIN test_data.animal_observations o
    ON s.observation_id = o.observation_id
ORDER BY s.service_id;