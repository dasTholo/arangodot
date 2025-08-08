extends RefCounted

class_name ArangoDatabase

var client: ArangoClient
var name: String
var connection: ArangoConnection

 # Constructor to initialize the database
func _init(connection: ArangoConnection, database_name: String) -> void:
	self.connection = connection
	self.name = database_name
	self.connection.set_database(database_name)

func set_client(client: ArangoClient) -> void:
	self.client = client

 # Method to create a new collection
func create_collection(collection_name: String, edge: bool = false) -> Dictionary:
	var url = "/_api/collection"
	var data = {
		"name": collection_name,
		"type": 3 if edge else 2  # 3 = edge, 2 = document
	}
	return await self.connection.send_request(url, "POST", data)

 # Method to delete a collection
func drop_collection(collection_name: String) -> Dictionary:
	var url = "/_api/collection/" + collection_name
	return await self.connection.send_request(url, "DELETE")

 # Method to list all collections
func list_collections() -> Array:
	var url = "/_api/collection"
	var result = await self.connection.send_request(url, "GET")
	if result.has("result"):
		return result["result"]
	return []
	if result.has("result"):
		return result["result"]
	return []

 # Method to create a graph
func create_graph(graph_name: String, edge_definitions: Array) -> Dictionary:
	var url = "/_api/gharial"
	var data = {
		"name": graph_name,
		"edgeDefinitions": edge_definitions
	}
	return await self.connection.send_request(url, "POST", data)

 # Method to delete a graph
func drop_graph(graph_name: String) -> Dictionary:
	var url = "/_api/gharial/" + graph_name
	return await self.connection.send_request(url, "DELETE")

 # Method to list all graphs
func list_graphs() -> Array:
	var url = "/_api/gharial"
	var result = await self.connection.send_request(url, "GET")
	if result.has("graphs"):
		return result["graphs"]
	return []

 # Method to execute an AQL query
func query(query_str: String, bind_vars: Dictionary = {}) -> ArangoQuery:
	var query = ArangoQuery.new(self.client)
	query.set_query(query_str)
	for key in bind_vars:
		query.add_bind_var(key, bind_vars[key])
	return query
