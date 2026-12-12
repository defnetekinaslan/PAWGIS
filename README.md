
# PawGIS
## Smart GIS-Based Campus Stray Animal Support System

### Project Information

- University: Hacettepe University
- Department: Geomatics Engineering
- Course: GMT 352 - Geographical Information Systems
- Instructor: Dr. Berk Anbaroğlu
- Student: Defne Tekinaslan
- Study Area: Beytepe Campus
- Academic Year: 2026-2027

## 1. Project Overview

PawGIS is a GIS-based decision support system designed to support the welfare of stray animals on the Hacettepe University Beytepe Campus.

The system aims to manage animal observations, feeding stations, water stations, shelters, volunteers, and maintenance activities through a spatial database.

## 2. Problem Definition

Stray animals need regular access to food, clean water, and suitable shelter. Without an organized spatial information system, identifying areas with insufficient resources and coordinating maintenance activities can be difficult.

PawGIS aims to address this problem by integrating geographical data and animal welfare information into a centralized spatial database.

## 3. Project Objectives

- Identify areas with frequent animal observations.
- Map feeding stations, water stations, and shelters.
- Analyze the spatial distribution of animal support resources.
- Identify areas with insufficient resource coverage.
- Support volunteer and maintenance activities.
- Provide spatial information for campus management.

## 4. UN Sustainable Development Goals

### SDG 11 - Sustainable Cities and Communities

The project supports sustainable campus management by improving resource planning and promoting responsible coexistence between humans and animals.

### SDG 15 - Life on Land

The project indirectly supports responsible management of terrestrial environments by considering animal welfare, environmental cleanliness, and interactions with local wildlife.

## 5. SDG Indicators

The following project-specific indicators will be used:

- Percentage of animal observations within 100 meters of feeding stations.
- Percentage of animal observations within 100 meters of water stations.
- Percentage of campus area covered by animal support resources.
- Number of areas requiring additional resources.
- Percentage of completed maintenance activities.

These are local project indicators, not official UN SDG indicators.

The spatial analysis can indirectly support Target 11.7 by providing information for public-space management. Official Indicator 11.7.1 requires additional information about built-up areas and public open spaces.

## 6. Legal Aspects

The project will consider applicable Turkish legislation, including Animal Protection Law No. 5199 and Personal Data Protection Law No. 6698.

Data collection and publication will respect institutional permissions, dataset licenses, and personal privacy.

Any proposed animal support locations must be evaluated by the responsible authorities before implementation.

## 7. Ethical Aspects

- Animal welfare must be respected.
- Animals must not be disturbed during data collection.
- Personal information must be protected.
- Sensitive animal locations must not be publicly disclosed.
- Artificial data must be clearly identified.
- Environmental and public health impacts must be considered.

## 8. Mini-World Definition

The mini-world of PawGIS is limited to the Hacettepe University Beytepe Campus.

It includes:

- Campus areas
- Animal observations
- Feeding stations
- Water stations
- Shelters
- Volunteers
- Maintenance records

The system will represent spatial locations and relationships between these entities.

The project does not involve real-time animal tracking or physical sensor installation.

## 9. Actors and Stakeholders

### Students

Submit animal observations and report resource needs.

### Volunteers

Monitor feeding stations, provide resources, and record maintenance activities.

### Campus Management

Evaluate resource distribution and plan suitable support locations.

### Veterinarians

Review relevant animal welfare observations.

### System Administrator

Manage the spatial database and maintain data quality.

## 10. Functional Requirements

- FR01: Store animal observation records.
- FR02: Manage feeding station information.
- FR03: Manage water station information.
- FR04: Manage shelter information.
- FR05: Store volunteer records.
- FR06: Record maintenance activities.
- FR07: Identify the nearest support stations.
- FR08: Analyze resource coverage areas.
- FR09: Identify underserved areas.
- FR10: Generate spatial query results.

## 11. Non-Functional Requirements

- NFR01: The database must maintain data integrity.
- NFR02: Spatial data must use a consistent coordinate reference system.
- NFR03: Personal information must be protected.
- NFR04: Artificial data must be distinguishable from real data.
- NFR05: The system must support spatial SQL queries.
- NFR06: Project documentation must be accessible through GitHub.

## 12. Planned Technologies

- QGIS
- PostgreSQL
- PostGIS
- GeoPackage
- DBeaver
- Draw.io
- GitHub

## 13. Planned Database Design

The database will initially include seven entities:

1. Campus Areas
2. Animal Observations
3. Feeding Stations
4. Water Stations
5. Shelters
6. Volunteers
7. Maintenance Records

At least 200 artificial records per table will be generated for database testing, in accordance with the project grading rubric.

Real-life geographical data will also be integrated into the system.

## 14. Planned Spatial Queries

1. Find the nearest feeding station.
2. Identify animal observations without nearby water stations.
3. Calculate animal observation density by campus area.
4. Generate feeding station coverage areas.
5. Identify areas requiring additional support resources.
6. Identify stations requiring maintenance.

## 15. Project Schedule

| Date | Milestone |
| --- | --- |
| 8 December 2026 | Project definition and requirements I |
| 15 December 2026 | Requirements II and system diagrams |
| 22 December 2026 | Database implementation and queries |
| 27 December 2026 | Final report submission |

## 16. Project Status

The project is currently in the requirements and system design phase.

## 17. References

- United Nations Sustainable Development Goals: https://sdgs.un.org/goals
- SDG 11: https://sdgs.un.org/goals/goal11
- SDG 15: https://sdgs.un.org/goals/goal15
- GMT 352 Final Project Guidelines
