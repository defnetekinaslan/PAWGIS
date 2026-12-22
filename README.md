# PawGIS
## GIS-Based Stray Animal Support and Management System in Türkiye

### Project Information

- University: Hacettepe University
- Department: Geomatics Engineering
- Course: GMT 352 - Geographical Information Systems
- Instructor: Dr. Berk Anbaroğlu
- Student: Defne Tekinaslan
- Study Area: Türkiye
- Academic Year: 2026-2027

## 1. Project Overview

PawGIS is a GIS-based decision support system designed to support stray animal welfare and the management of animal care facilities across Türkiye.

The project integrates administrative boundaries, population statistics, animal shelters, veterinary clinics, animal observations and service records into a spatial database.

The system aims to help municipalities and other stakeholders understand the spatial distribution of animal care services and identify areas that may require further investigation or additional resources.

## 2. Problem Definition

The geographical distribution of animal care facilities may vary between provinces and districts in Türkiye.

Without an integrated spatial information system, it can be difficult to compare the distribution of animal shelters and veterinary clinics across different administrative areas.

PawGIS addresses this problem by combining real geographical datasets with population statistics and synthetic operational records.

The system focuses on spatial analysis, resource planning and decision support rather than real-time animal tracking.

## 3. Project Objectives

- Map animal shelters across Türkiye.
- Map veterinary clinics.
- Analyze the distribution of facilities by province and district.
- Compare facility counts with provincial population data.
- Identify the nearest mapped animal care facility.
- Identify potential gaps in mapped service coverage.
- Manage animal observation and service records.
- Support municipal decision-making through spatial analysis.

## 4. United Nations Sustainable Development Goals

### SDG 11 - Sustainable Cities and Communities

PawGIS supports sustainable urban and regional management by providing spatial information about animal care facilities and their geographical distribution.

The project is indirectly related to Target 11.7 through the responsible management of public spaces and Target 11.3 through integrated and participatory urban planning.

### SDG 15 - Life on Land

The project indirectly supports responsible management of terrestrial environments by considering animal welfare, environmental conditions and interactions between domestic animals and wildlife.

## 5. SDG Indicators and Project Metrics

The following project-specific metrics will be calculated:

- Number of mapped animal shelters per province.
- Number of mapped veterinary clinics per province.
- Number of mapped facilities per 100,000 residents.
- Average distance from synthetic animal observations to mapped facilities.
- Percentage of synthetic observations within a selected distance of a facility.
- Percentage of completed synthetic service records.

These metrics are local project indicators and are not official United Nations SDG indicators.

PawGIS may provide supporting spatial information for the management of public spaces under Target 11.7. However, calculating official Indicator 11.7.1 would require additional built-up area and public open-space data.

The current system does not directly measure official UN SDG indicators.

## 6. Literature Review

Dias et al. (2013) investigated the size and spatial distribution of stray dog populations at the University of Sao Paulo campus in Brazil.

The researchers used geographical coordinates and spatial density analysis to study the distribution of animal observations. They identified relationships between dog sightings and food sources.

PawGIS adopts the spatial observation and proximity analysis approaches used in this study.

However, the original research findings are not assumed to represent animal populations in Türkiye.

Reference:

Dias, R. A., et al. (2013). Size and spatial distribution of stray dog population in the University of Sao Paulo campus, Brazil. Preventive Veterinary Medicine, 110(2), 263-273.

DOI:
https://doi.org/10.1016/j.prevetmed.2012.12.002

Scopus EID: 2-s2.0-84876993203

## 7. Legal Aspects

The project considers the applicable Turkish legislation, particularly:

- Animal Protection Law No. 5199, including its amendments.
- Personal Data Protection Law No. 6698.
- Municipal responsibilities regarding stray animal care.
- Geographical data licenses and usage permissions.

Any real-world animal care intervention must be evaluated by the responsible authorities.

PawGIS is an academic decision support prototype and does not authorize animal collection, relocation or facility construction.

## 8. Ethical Aspects

- Animal welfare must be respected.
- Animals must not be disturbed during data collection.
- Personal information must be protected.
- Sensitive animal locations must not be publicly disclosed.
- Real and synthetic data must be clearly distinguished.
- Missing information must not be presented as verified data.
- Environmental and public health impacts must be considered.

## 9. Mini-World Definition

The geographical scope of PawGIS covers Türkiye.

The system includes provinces, districts, animal care facilities, animal observations, users and service records.

Animal care facilities include animal shelters and veterinary clinics.

The system uses real administrative boundaries and facility locations together with synthetic operational data for testing.

Animal observations represent observation events rather than unique animals.

The project excludes real-time GPS tracking, sensor installation and physical implementation.

## 10. Actors and Stakeholders

### Citizens

Submit animal observations and view facility information.

### Volunteers

Support authorized animal care activities and report service needs.

### Veterinarians

Review animal welfare observations and record relevant veterinary services.

### Municipal Authorities

Analyze facility distribution and evaluate potential resource gaps.

### System Administrators

Manage the spatial database, access permissions and data quality.

## 11. Functional Requirements

- FR01: Store province and district information.
- FR02: Manage animal care facility locations.
- FR03: Store provincial population statistics.
- FR04: Store georeferenced animal observations.
- FR05: Manage users and user roles.
- FR06: Record animal care services.
- FR07: Find the nearest mapped facility.
- FR08: Analyze facilities by province and district.
- FR09: Calculate population-based facility indicators.
- FR10: Identify potential gaps in mapped facility coverage.
- FR11: Generate spatial query results and maps.

## 12. Non-Functional Requirements

- NFR01: Maintain database integrity using primary and foreign keys.
- NFR02: Use consistent coordinate reference systems.
- NFR03: Calculate spatial distances in meters.
- NFR04: Protect personal and sensitive information.
- NFR05: Distinguish real and synthetic records.
- NFR06: Maintain data source and license information.
- NFR07: Support reproducible spatial SQL queries.
- NFR08: Maintain project documentation through GitHub.

## 13. Database Design

The database includes five main entities:

1. administrative_areas
2. facilities
3. animal_observations
4. users
5. service_records

The administrative_areas entity includes provinces and districts with a hierarchical relationship.

The facilities entity stores animal shelters and veterinary clinics.

Unknown facility capacity values will remain NULL.

At least 200 synthetic rows per entity will be generated in
a separate testing environment in accordance with the grading
rubric. Synthetic reference areas and facilities will not be
presented as real geographical information.

## 14. Real-Life Datasets

| Dataset | Source | Raw Record Count |
| --- | --- | ---: |
| Province boundaries | geoBoundaries ADM1 | 81 |
| District boundary features | geoBoundaries ADM2 | 999 |
| Animal shelter features | OpenStreetMap | 254 |
| Veterinary clinic features | OpenStreetMap | 714 |
| Province population | TurkStat ADNKS 2025 | 81 |
| Total | | 2129 |

The OpenStreetMap datasets were extracted on 22 December 2026.

Province boundaries represent 2026, while district
boundaries represent 2021.

Population data represents 31 December 2025.

Raw record counts do not represent verified counts of
unique facilities or official administrative districts.

Data cleaning, duplicate checks, geometry validation and
administrative matching will be performed before analysis.

## 15. Data Limitations

OpenStreetMap does not provide a complete official
inventory of animal care facilities in Türkiye.

Some facility names, capacities and other attributes are missing.

Some district boundary features represent islands or have
missing administrative information.

The administrative datasets have different reference years.

Human population statistics are used for regional
comparisons and do not represent stray animal populations.

Synthetic records are used only for testing purposes.

## 16. Planned Spatial Queries

1. Count mapped animal shelters by province.
2. Count mapped veterinary clinics by district.
3. Calculate mapped facilities per 100,000 residents.
4. Find the nearest mapped facility to an animal observation.
5. Identify observations outside a selected facility buffer.
6. Identify districts without recorded facilities.
7. Analyze synthetic animal care service records.

## 17. Planned Technologies

- QGIS
- PostgreSQL
- PostGIS
- DBeaver
- GeoPackage
- OpenStreetMap
- Overpass Turbo
- Draw.io
- GitHub

## 18. System Design Diagrams

- Entity-Relationship Diagram
- Class Diagram
- Use Case Diagram
- Sequence Diagram

The diagrams are being revised to reflect the national
scope of the project.

## 19. Project Status

- [x] Project topic selection
- [x] GitHub repository creation
- [x] Literature selection
- [x] Expansion of the study area to Türkiye
- [x] Real-life data collection
- [ ] Updated system design diagrams
- [ ] Spatial data cleaning
- [ ] PostgreSQL/PostGIS database implementation
- [ ] Synthetic data generation
- [ ] Spatial SQL queries
- [ ] Results and maps
- [ ] Final report

## 20. References and Data Sources

- United Nations Sustainable Development Goals:
  https://sdgs.un.org/goals

- SDG 11:
  https://sdgs.un.org/goals/goal11

- SDG 15:
  https://sdgs.un.org/goals/goal15

- geoBoundaries:
  https://www.geoboundaries.org/

- OpenStreetMap contributors:
  https://www.openstreetmap.org/copyright

- Overpass Turbo:
  https://overpass-turbo.eu/

- TurkStat, Address Based Population Registration System, 2025:
  https://veriportali.tuik.gov.tr/tr/press/53899/metadata

- Animal Protection Law No. 5199:
  https://www.mevzuat.gov.tr/MevzuatMetin/1.5.5199.pdf

- Dias et al. (2013):
  https://doi.org/10.1016/j.prevetmed.2012.12.002

- GMT 352 Final Project Guidelines
