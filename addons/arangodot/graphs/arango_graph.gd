extends Node

class_name ArangoGraph

var graph_name: String
var vertices: Array
var edges: Array

func _init(graph_name: String):
    graph_name = graph_name
    vertices = []
    edges = []

func add_vertex(vertex: Dictionary) -> void:
    if vertex not in vertices:
        vertices.append(vertex)

func remove_vertex(vertex: Dictionary) -> void:
    if vertex in vertices:
        vertices.erase(vertex)
        #edges = edges.filter((edge) -> edge.from != vertex and edge.to != vertex)

func add_edge(edge: Dictionary) -> void:
    if edge not in edges:
        edges.append(edge)

func remove_edge(edge: Dictionary) -> void:
    if edge in edges:
        edges.erase(edge)

func get_vertices() -> Array:
    return vertices

func get_edges() -> Array:
    return edges

func clear() -> void:
    vertices.clear()
    edges.clear()