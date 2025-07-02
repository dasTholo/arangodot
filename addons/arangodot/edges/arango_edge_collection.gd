extends Node

class_name ArangoEdgeCollection

var collection_name: String
var edges: Array = []

# Constructor to initialize the edge collection with a name
func _init(name: String):
	collection_name = name

# Method to add an edge to the collection
func add_edge(edge: Dictionary) -> void:
	edges.append(edge)

# Method to remove an edge from the collection by its ID
func remove_edge(edge_id: String) -> void:
	edges.erase(edges.find(edge_id))

# Method to get all edges in the collection
func get_edges() -> Array:
	return edges

# Method to clear all edges in the collection
func clear_edges() -> void:
	edges.clear()

# Method to serialize the edge collection to JSON format
func to_json() -> String:
	return JSON.stringify({"collection_name": collection_name, "edges": edges})

# Method to load edges from a JSON string
func from_json(json_string: String) -> void:
	var data = JSON.parse_string(json_string)
	if data.error == OK:
		collection_name = data.result["collection_name"]
		edges = data.result["edges"]
