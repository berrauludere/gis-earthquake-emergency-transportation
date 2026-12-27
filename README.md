# GIS-Based Emergency Transportation Network Management After Earthquakes

## Project Information

- Hacettepe University
- Department of Geomatics Engineering
- GMT352 – Geographical Information Systems
- Berra Uludere

## Project Overview

This project aims to design a GIS-based decision support system for emergency transportation management after earthquakes.

The system focuses on identifying damaged roads, analyzing transportation accessibility and determining alternative routes for emergency response teams.

## Sustainable Development Goals

- SDG 3 – Good Health and Well-being
- SDG 9 – Industry, Innovation and Infrastructure
- SDG 11 – Sustainable Cities and Communities

## Project Objectives

- Identify damaged and blocked roads.
- Manage road conditions using a spatial database.
- Determine alternative routes for emergency vehicles.
- Analyze accessibility to hospitals and affected areas.
- Support disaster response coordination.

## Final Project Implementation

The project was implemented using QGIS, PostgreSQL and PostGIS. Antakya, Hatay, was selected as the pilot study area.

### Completed Tasks

- Spatial data collection and preparation using OpenStreetMap
- Entity Relationship Diagram and three UML diagrams
- Spatial database implementation
- Synthetic disaster data generation
- Five SQL analysis queries
- Emergency transportation network visualization
- Alternative route analysis under simulated road closure conditions

### Database Summary

| Entity | Number of Records |
|---|---:|
| Road Nodes | 6,402 |
| Road Segments | 7,373 |
| Hospitals | 5 |
| Emergency Stations | 3 |
| Emergency Vehicles | 10 |
| Incidents | 100 |
| Damage Reports | 120 |
| Earthquakes | 1 |

A total of 237 synthetic records were generated for academic simulation.

### Route Analysis Results

| Parameter | Baseline Route | Alternative Route |
|---|---:|---:|
| Distance (m) | 876.99 | 887.63 |
| Estimated Time (min) | 1.3149 | 1.3309 |
| Road Segments | 29 | 33 |

The alternative route increased the travel distance by 10.64 meters and the estimated travel time by approximately 1.21%.

### Repository Structure

- `01_Diagrams`: ERD and UML diagrams
- `02_Spatial_Data`: GeoPackage files and QGIS project
- `03_Database`: PostgreSQL backup and SQL queries
- `04_Query_Results`: Database and query result screenshots
- `05_Maps_and_Analysis`: Spatial visualization and route analysis

All implementation files are located in the [Antakya_Final_Project](./Antakya_Final_Project) folder.

### Limitations

This project is an academic prototype. Disaster conditions, additional hospital locations and travel speeds are simulated. The results should not be used for real emergency operations without further validation.

### Data Attribution

Road and original hospital data: © OpenStreetMap contributors.

https://www.openstreetmap.org/copyright

### Project Status

Completed – December 2026.
