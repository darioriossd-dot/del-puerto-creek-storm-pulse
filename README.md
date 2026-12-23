# Storm Pulse Routing in the Del Puerto Creek Watershed

### A Reproducible GIS and Hydrological Analysis of the December 2014 Storm Event

**Author:** Dario Rios  
**Institution:** San Diego State University  
**Department:** Geography  
**Course:** GEOG 576 | Fall 2026 | Final Project  

## Project Overview

This project integrates geographic information systems (GIS), observed hydrological data, PRISM precipitation data, and R programming to investigate storm-pulse propagation through the Del Puerto Creek watershed in California.

A DEM-derived synthetic stream network was characterized using reach length, Strahler stream order, channel slope, and network connectivity. A simplified length-based travel-time model was developed to illustrate downstream propagation of effective precipitation during the December 11–12, 2014 storm event.

The final animation synchronizes modeled storm-pulse propagation, hourly precipitation, and observed stream discharge at USGS gage 11274630.

## Key Results

| **Metric** | **Result** |
|---|---:|
| Watershed drainage area | 188.0 km² |
| USGS gage | 11274630 |
| Full-event precipitation | 74.2 mm |
| Animation-window precipitation | 74.2 mm |
| Maximum hourly precipitation | 8.89 mm/hr |
| Observed runoff ratio | 1.52% |
| Assumed runoff coefficient | 3.00% |
| Peak observed discharge | 15.9 m³/s |
| Synthetic stream reaches | 8,650 |
| Longest connected flow path | 44.87 km |
| Assumed routing velocity | 0.57 m/s |
| Maximum modeled travel time | 22 hours |
| Travel-time coefficient | 0.000490296 hr/m |
| Animation window | 48 hours |
| Animation frames | 48 |

## Storm Pulse Animation

The final visualization focuses on the December 11–12, 2014 UTC storm window.

- Blue: modeled lagged effective precipitation.
- Gray: stream reaches without an active pulse.
- Hydrograph: observed USGS discharge.
- Hyetograph: hourly PRISM precipitation.
- Red marker: USGS gage location.

The animation represents an illustrative length-based routing model rather than a calibrated hydraulic simulation.

![Del Puerto Creek storm-pulse animation](del_puerto_creek_three_panel_animation.gif)

## Software and Tools

- ArcGIS Pro
- RStudio
- Quarto
- `sf`
- `dplyr`
- `lubridate`
- `igraph`
- `ggplot2`
- `gganimate`
- `viridis`

## Repository Contents

| **File or directory** | **Contents** |
|---|---|
| `index.qmd` | Quarto report source |
| `index.html` | Rendered HTML report |
| `styles.css` | Quarto report styling |
| `del_puerto_creek_three_panel_animation.gif` | Final storm-pulse animation |
| `del_puerto_creek_storm_hydrograph_dec11_dec12.png` | Observed discharge hydrograph |
| `del_puerto_creek_storm_hyetograph_dec11_dec12.png` | Hourly precipitation hyetograph |
| `README.md` | Project documentation |
| GitHub Releases | Required geodatabase ZIP file |

## Analytical Workflow

1. Process the DEM in ArcGIS Pro.
2. Delineate the Del Puerto Creek watershed.
3. Snap the USGS gage to the downstream stream outlet.
4. Generate and export the synthetic stream network.
5. Calculate reach length, slope, and Strahler order.
6. Verify stream-network connectivity.
7. Prepare USGS discharge and PRISM precipitation data.
8. Calculate effective precipitation and runoff metrics.
9. Estimate reach travel times using a calibrated alpha value.
10. Create the synchronized storm-pulse animation.
11. Document the workflow using Quarto.

## Reproducibility

The GIS processing was completed in ArcGIS Pro. Hydrological calculations, network routing, travel-time estimation, and visualization were completed in RStudio.

The required geodatabase is available from the repository's **Releases** page because the ZIP file exceeds GitHub's regular upload limit.

## Data Sources

- [USGS Gage 11274630](https://waterdata.usgs.gov/monitoring-location/11274630/)
- [PRISM Climate Group](https://prism.oregonstate.edu/)
- [USGS National Map](https://www.usgs.gov/programs/national-geospatial-program/national-map)

## Project Links

- [Scientific Report](https://darioriossd-dot.github.io/del-puerto-creek-storm-pulse/)
- [GitHub Research Repository](https://github.com/darioriossd-dot/del-puerto-creek-storm-pulse)
- [Final Storm Pulse Animation](https://darioriossd-dot.github.io/del-puerto-creek-storm-pulse/del_puerto_creek_three_panel_animation.gif)
- [Zenodo Archive & DOI](PASTE-YOUR-PUBLISHED-ZENODO-LINK-HERE)

## Assumptions and Limitations

The model assumes a constant effective routing velocity, a spatially simplified precipitation forcing, and a constant runoff coefficient.

The visualization does not explicitly simulate channel storage, hydraulic conditions, contributing-area-weighted discharge, or spatial variations in rainfall. It illustrates the timing and movement of an effective precipitation signal through the synthetic stream network.

## Acknowledgments

This project was developed as a final project for GEOG 576 in the Department of Geography at San Diego State University.
