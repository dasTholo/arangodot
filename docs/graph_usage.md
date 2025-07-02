# Graph Usage in Arangodot

## Overview

The Arangodot plugin provides a seamless interface for working with graphs in ArangoDB within the Godot engine. This document outlines how to utilize the graph-related functionalities offered by the plugin, including creating graphs, adding vertices and edges, and querying graph data.

## Creating a Graph

To create a new graph, you can use the `ArangoGraphManager` class. Here’s an example of how to create a graph:

```gdscript
var graph_manager = ArangoGraphManager.new()
var graph_name = "my_graph"
var result = graph_manager.create_graph(graph_name)

if result:
    print("Graph created successfully: ", graph_name)
else:
    print("Failed to create graph.")
```

## Adding Vertices

To add vertices to your graph, you can use the `ArangoVertex` class. Here’s how to add a vertex:

```gdscript
var vertex = ArangoVertex.new()
vertex.set_collection("my_vertex_collection")
vertex.set_data({"name": "Vertex 1", "value": 100})

var add_result = graph_manager.add_vertex(graph_name, vertex)

if add_result:
    print("Vertex added successfully.")
else:
    print("Failed to add vertex.")
```

## Adding Edges

Edges can be added to connect vertices in your graph. Use the `ArangoEdge` class for this purpose:

```gdscript
var edge = ArangoEdge.new()
edge.set_collection("my_edge_collection")
edge.set_from("my_vertex_collection/vertex_id_1")
edge.set_to("my_vertex_collection/vertex_id_2")
edge.set_data({"relationship": "connected"})

var edge_result = graph_manager.add_edge(graph_name, edge)

if edge_result:
    print("Edge added successfully.")
else:
    print("Failed to add edge.")
```

## Querying Graph Data

You can query the graph to retrieve vertices and edges. Use the `ArangoQuery` class to perform queries:

```gdscript
var query = ArangoQuery.new()
query.set_query("FOR v IN my_vertex_collection RETURN v")

var query_result = query.execute()

if query_result:
    for vertex in query_result:
        print("Vertex: ", vertex)
else:
    print("Query failed.")
```

## Conclusion

The Arangodot plugin simplifies the process of working with graphs in ArangoDB. By utilizing the provided classes and methods, you can easily create graphs, manage vertices and edges, and perform queries to retrieve graph data. For more detailed examples and advanced usage, refer to the other documentation sections.