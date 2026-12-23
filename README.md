# Storm Pulse Routing in the Del Puerto Creek Watershed

A GIS and hydrological analysis of the December 11–12, 2014 storm event in the Del Puerto Creek watershed.

**Author:** Dario Rios  
**Course:** GEOG 576 – Advanced Watershed Analysis  
**Watershed area:** 188.0 km²  
**USGS gage:** 11274630  

## Project Overview

This project models the movement of an effective precipitation pulse through a DEM-derived synthetic stream network. ArcGIS Pro was used for watershed delineation, stream-network generation, reach characterization, and map preparation. RStudio was used for storm analysis, network routing, travel-time calculations, and animation.

## Storm Event

- Event period: December 11–12, 2014 UTC
- Total rainfall: 74.2 mm
- Maximum hourly rainfall: 8.89 mm/hr
- Peak discharge: 15.9 m³/s
- Precipitation-to-discharge lag: 22 hours
- Observed runoff ratio: 1.52%
- Assumed runoff coefficient: 3.00%

## Stream-Network Model

- Number of reaches: 8,650
- Longest flow path: 44.87 km
- Maximum modeled travel time: 22 hours
- Assumed effective velocity: approximately 0.57 m/s
- Travel-time coefficient: 0.000490296 hr/m

The routing model is a simplified length-based model. It illustrates storm-pulse timing and does not represent a complete hydraulic simulation.

## Data Sources

- USGS: observed discharge at gage 11274630
- PRISM: precipitation data
- Digital elevation model: watershed and synthetic stream-network processing
- ArcGIS Pro: watershed delineation and GIS processing
- RStudio: hydrological calculations, routing, and visualization

## Project Outputs

- `index.qmd` — Quarto source document
- `index.html` — Rendered project report
- `styles.css` — Report styling
- `del_puerto_creek_three_panel_animation.gif` — Storm-pulse animation
- `del_puerto_creek_storm_hydrograph_dec11_dec12.png` — Discharge hydrograph
- `del_puerto_creek_storm_hyetograph_dec11_dec12.png` — Precipitation hyetograph

The required geodatabase is available in the repository's **Releases** section.

## Reproducibility

The analysis was completed using ArcGIS Pro and RStudio. The main R packages used include:

- `sf`
- `dplyr`
- `lubridate`
- `igraph`
- `ggplot2`
- `gganimate`

## Limitations

The model assumes a constant effective routing velocity and a constant runoff coefficient. Precipitation is represented using PRISM data, and the stream network is derived from DEM processing. The animation is intended as a conceptual visualization of storm-pulse propagation.
