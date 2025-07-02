extends Node

class_name ArangoGraphManager

var client: ArangoClient
var database: ArangoDatabase

func _init(arango_client: ArangoClient, arango_database: ArangoDatabase):
    client = arango_client
    database = arango_database

func create_graph(graph_name: String) -> Dictionary:
    var query = {
        "name": graph_name,
        "edgeDefinitions": [],
        "orphanCollections": []
    }
    return client.execute_query("POST", "/_api/gharial", query)

func delete_graph(graph_name: String) -> Dictionary:
    return client.execute_query("DELETE", "/_api/gharial/" + graph_name)

func add_vertex_collection(graph_name: String, vertex_collection: String) -> Dictionary:
    var query = {
        "name": vertex_collection
    }
    return client.execute_query("POST", "/_api/gharial/" + graph_name + "/vertex", query)

func add_edge_collection(graph_name: String, edge_collection: String) -> Dictionary:
    var query = {
        "name": edge_collection
    }
    return client.execute_query("POST", "/_api/gharial/" + graph_name + "/edge", query)

func get_graphs() -> Array:
    return client.execute_query("GET", "/_api/gharial")["graphs"]

func get_graph(graph_name: String) -> Dictionary:
    return client.execute_query("GET", "/_api/gharial/" + graph_name)