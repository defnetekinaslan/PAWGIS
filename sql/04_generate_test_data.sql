BEGIN;

-- Create synthetic test tables

CREATE TABLE IF NOT EXISTS test_data.administrative_areas (
    LIKE analysis.administrative_areas
    INCLUDING CONSTRAINTS INCLUDING INDEXES,
    FOREIGN KEY (parent_area_id)
        REFERENCES test_data.administrative_areas(area_id)
);

CREATE TABLE IF NOT EXISTS test_data.users (
    LIKE analysis.users
    INCLUDING CONSTRAINTS INCLUDING INDEXES
);

CREATE TABLE IF NOT EXISTS test_data.facilities (
    LIKE analysis.facilities
    INCLUDING CONSTRAINTS INCLUDING INDEXES,
    FOREIGN KEY (area_id)
        REFERENCES test_data.administrative_areas(area_id)
);

CREATE TABLE IF NOT EXISTS test_data.animal_observations (
    LIKE analysis.animal_observations
    INCLUDING CONSTRAINTS INCLUDING INDEXES,
    FOREIGN KEY (area_id)
        REFERENCES test_data.administrative_areas(area_id),
    FOREIGN KEY (user_id)
        REFERENCES test_data.users(user_id)
);

CREATE TABLE IF NOT EXISTS test_data.service_records (
    LIKE analysis.service_records
    INCLUDING CONSTRAINTS INCLUDING INDEXES,
    FOREIGN KEY (facility_id)
        REFERENCES test_data.facilities(facility_id),
    FOREIGN KEY (user_id)
        REFERENCES test_data.users(user_id),
    FOREIGN KEY (observation_id)
        REFERENCES test_data.animal_observations(observation_id)
);

-- Generate 20 synthetic provinces

INSERT INTO test_data.administrative_areas (
    area_id, area_name, area_level, province_code,
    source_id, population_2025, reference_year,
    data_origin, geom
)
SELECT
    i,
    'Test Province ' || i,
    'province',
    'TEST-' || LPAD(i::TEXT, 2, '0'),
    'SYN-P-' || i,
    100000 + i * 25000,
    2026,
    'synthetic',
    ST_Multi(ST_MakeEnvelope(
        28 + ((i-1)%5)*0.6,
        38 + ((i-1)/5)*0.6,
        28 + ((i-1)%5)*0.6 + 0.6,
        38 + ((i-1)/5)*0.6 + 0.6,
        4326
    ))
FROM generate_series(1,20) AS g(i)
ON CONFLICT DO NOTHING;

-- Generate 180 synthetic districts

INSERT INTO test_data.administrative_areas (
    area_id, parent_area_id, area_name, area_level,
    province_code, source_id, reference_year,
    data_origin, geom
)
SELECT
    20 + (p.area_id-1)*9 + s,
    p.area_id,
    'Test District ' || ((p.area_id-1)*9+s),
    'district',
    p.province_code,
    'SYN-D-' || ((p.area_id-1)*9+s),
    2026,
    'synthetic',
    ST_Multi(ST_MakeEnvelope(
        ST_XMin(p.geom) + ((s-1)%3)*0.2,
        ST_YMin(p.geom) + ((s-1)/3)*0.2,
        ST_XMin(p.geom) + ((s-1)%3)*0.2 + 0.2,
        ST_YMin(p.geom) + ((s-1)/3)*0.2 + 0.2,
        4326
    ))
FROM test_data.administrative_areas p
CROSS JOIN generate_series(1,9) AS g(s)
WHERE p.area_level = 'province'
ON CONFLICT DO NOTHING;

-- Generate 200 users

INSERT INTO test_data.users (
    user_id, username, user_role,
    registration_date, is_active, data_origin
)
SELECT
    i,
    'test_user_' || i,
    CASE WHEN i%2=0 THEN 'veterinarian'
         ELSE 'citizen' END,
    DATE '2026-01-01' + (i%300),
    TRUE,
    'synthetic'
FROM generate_series(1,200) AS g(i)
ON CONFLICT DO NOTHING;

-- Generate 200 facilities

INSERT INTO test_data.facilities (
    facility_id, area_id, facility_name,
    facility_type, source_id, capacity,
    capacity_source, data_origin, source_date, geom
)
SELECT
    i,
    a.area_id,
    'Test Facility ' || i,
    CASE WHEN i%2=0 THEN 'animal_shelter'
         ELSE 'veterinary_clinic' END,
    'SYN-F-' || i,
    CASE WHEN i%2=0 THEN 20+i%80
         ELSE NULL END,
    CASE WHEN i%2=0 THEN 'synthetic'
         ELSE NULL END,
    'synthetic',
    DATE '2026-12-22',
    ST_Translate(ST_Centroid(a.geom), -0.02, -0.02)
FROM generate_series(1,200) AS g(i)
JOIN test_data.administrative_areas a
    ON a.area_id = 21 + ((i-1)%180)
ON CONFLICT DO NOTHING;

-- Generate 200 animal observations

INSERT INTO test_data.animal_observations (
    observation_id, area_id, user_id, species,
    animal_count, health_status, observation_date,
    data_origin, geom
)
SELECT
    i,
    a.area_id,
    i,
    CASE WHEN i%2=0 THEN 'dog' ELSE 'cat' END,
    1+i%5,
    CASE WHEN i%3=0 THEN 'needs_care'
         ELSE 'healthy' END,
    TIMESTAMP '2026-12-01' + (i%20)*INTERVAL '1 day',
    'synthetic',
    ST_Translate(ST_Centroid(a.geom), 0.02, 0.02)
FROM generate_series(1,200) AS g(i)
JOIN test_data.administrative_areas a
    ON a.area_id = 21 + ((i-1)%180)
ON CONFLICT DO NOTHING;

-- Generate 200 service records

INSERT INTO test_data.service_records (
    service_id, facility_id, user_id, observation_id,
    service_type, service_date, status,
    description, data_origin
)
SELECT
    i,
    i,
    2*((i-1)%100+1),
    i,
    CASE WHEN i%2=0 THEN 'care'
         ELSE 'veterinary_examination' END,
    TIMESTAMP '2026-12-02' + (i%20)*INTERVAL '1 day',
    CASE WHEN i%4=0 THEN 'pending'
         ELSE 'completed' END,
    'Synthetic service record ' || i,
    'synthetic'
FROM generate_series(1,200) AS g(i)
ON CONFLICT DO NOTHING;

COMMIT;