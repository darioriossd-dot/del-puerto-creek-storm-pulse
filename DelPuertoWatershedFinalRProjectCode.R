library(dplyr)
library(sf)
library(igraph)

project_folder <- "C:/Users/dario/OneDrive/SDSU/GEOG 576 - Advanced Watershed Analysis/Assignment 9 - Final Project"

network_gdb <- file.path(
  project_folder,
  "Del_Puerto_Creek_Watershed",
  "Del_Puerto_Creek_Watershed.gdb"
)

# Import the ArcGIS network
stream_network <- st_read(
  dsn = network_gdb,
  layer = "DelPuertoCreekSyntheticStreamsStrahler_ExportFeatures",
  quiet = TRUE
)

# Preserve the geometry column
geometry_column <- attr(
  stream_network,
  "sf_column"
)

# Lowercase non-geometry fields
non_geometry_fields <- setdiff(
  names(stream_network),
  geometry_column
)

names(stream_network)[
  match(non_geometry_fields, names(stream_network))
] <- tolower(non_geometry_fields)

# Restore geometry reference
attr(
  stream_network,
  "sf_column"
) <- geometry_column

# Create reach_id and travel time
stream_network <- stream_network %>%
  mutate(
    reach_id = arcid,
    travel_time_hr = 0.001 * length_m
  )

# Remove geometry for network calculations
network_table <- stream_network %>%
  st_drop_geometry() %>%
  mutate(
    from = as.character(from_node),
    to = as.character(to_node)
  )

# Create the directed network
network_graph <- graph_from_data_frame(
  network_table %>%
    select(
      from,
      to,
      travel_time_hr
    ),
  directed = TRUE
)

# Check for network cycles
if (!is_dag(network_graph)) {
  stop("The network contains a cycle and cannot be routed.")
}

# Order nodes from upstream to downstream
node_order <- topo_sort(
  network_graph,
  mode = "out"
)

# Initialize node arrival times
node_arrival_time <- setNames(
  rep(0, vcount(network_graph)),
  V(network_graph)$name
)

# Calculate downstream arrival times
for (node in as_ids(node_order)) {
  
  outgoing_edges <- incident(
    network_graph,
    node,
    mode = "out"
  )
  
  for (edge_id in outgoing_edges) {
    
    edge_ends <- ends(
      network_graph,
      edge_id
    )
    
    downstream_node <- edge_ends[2]
    
    candidate_time <-
      node_arrival_time[node] +
      E(network_graph)[edge_id]$travel_time_hr
    
    node_arrival_time[downstream_node] <-
      max(
        node_arrival_time[downstream_node],
        candidate_time
      )
  }
}

# Add cumulative travel time to each reach
network_table <- network_table %>%
  mutate(
    cumulative_travel_time_hr =
      as.numeric(node_arrival_time[from]) +
      travel_time_hr
  )

# Display results
print(
  head(
    network_table %>%
      select(
        reach_id,
        from_node,
        to_node,
        length_m,
        travel_time_hr,
        cumulative_travel_time_hr
      )
  )
)

cat(
  "\nLongest cumulative travel time:",
  max(
    network_table$cumulative_travel_time_hr,
    na.rm = TRUE
  ),
  "hours\n"
)

network_table <- network_table %>%
  mutate(
    cumulative_travel_time_hr =
      as.numeric(node_arrival_time[from]) +
      travel_time_hr
  )

print(
  head(
    network_table %>%
      select(
        reach_id,
        from_node,
        to_node,
        length_m,
        travel_time_hr,
        cumulative_travel_time_hr
      )
  )
)

cat(
  "\nLongest cumulative travel time:",
  max(
    network_table$cumulative_travel_time_hr,
    na.rm = TRUE
  ),
  "hours\n"
)

network_table <- network_table %>%
  mutate(
    cumulative_travel_time_hr =
      as.numeric(node_arrival_time[from]) +
      travel_time_hr
  )

print(
  head(
    network_table %>%
      select(
        reach_id,
        from_node,
        to_node,
        length_m,
        travel_time_hr,
        cumulative_travel_time_hr
      )
  )
)

cat(
  "\nLongest cumulative travel time:",
  max(
    network_table$cumulative_travel_time_hr,
    na.rm = TRUE
  ),
  "hours\n"
)

network_table <- network_table %>%
  mutate(
    cumulative_travel_time_hr =
      as.numeric(node_arrival_time[from]) +
      travel_time_hr
  )

print(
  head(
    network_table %>%
      select(
        reach_id,
        from_node,
        to_node,
        length_m,
        travel_time_hr,
        cumulative_travel_time_hr
      )
  )
)

cat(
  "\nLongest cumulative travel time:",
  max(
    network_table$cumulative_travel_time_hr,
    na.rm = TRUE
  ),
  "hours\n"
)

network_table <- network_table %>% mutate(cumulative_travel_time_hr = as.numeric(node_arrival_time[from]) + travel_time_hr)

print(head(network_table[, c("arcid", "from_node", "to_node", "length_m", "travel_time_hr", "cumulative_travel_time_hr")]))

cat("Longest cumulative travel time:", max(network_table$cumulative_travel_time_hr, na.rm = TRUE), "hours\n")

network_table <- network_table %>% mutate(cumulative_travel_time_hr = as.numeric(node_arrival_time[from]) + travel_time_hr)
