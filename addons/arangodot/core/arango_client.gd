extends RefCounted

class_name ArangoClient

var connection: ArangoConnection
var database: ArangoDatabase

# Initialisiere nur mit der Connection
func _init(url: String = "", username: String = "", password: String = "", http_request: HTTPRequest = null):
	if url != "" and http_request != null:
		self.connection = ArangoConnection.new(url, username, password, http_request)
		var sucess = await self.connection.authenticate()
		if sucess:
			print("Connection to ArangoDB etablished")
			var response = await self.connection.send_request("/_api/version", "GET")
			print("Server-Version: ", response)
		else:
			push_error("Connections failed")
	else:
		push_error("Can't init ArangoClient")


func use_database(database_name: String) -> ArangoDatabase:
	self.database = ArangoDatabase.new(self.connection, database_name)
	self.database.set_client(self)
	return self.database

# Führt eine rohe AQL-Anfrage aus
func execute_raw_query(query: String, bind_vars: Dictionary = {}) -> Dictionary:
	return await self.connection.send_request("/_api/cursor", "POST", {
		"query": query,
		"bindVars": bind_vars
	})

# Erstellt einen neuen Vertex in der angegebenen Collection
func create_vertex(collection_name: String, vertex_data: Dictionary) -> Dictionary:
	var url = "/_api/document/" + collection_name
	return await self.connection.send_request(url, "POST", vertex_data)

# Holt einen Vertex aus der angegebenen Collection
func get_vertex(collection_name: String, vertex_key: String) -> Dictionary:
	var url = "/_api/document/" + collection_name + "/" + vertex_key
	return await self.connection.send_request(url, "GET")

# Aktualisiert einen Vertex in der angegebenen Collection
func update_vertex(collection_name: String, vertex_key: String, vertex_data: Dictionary) -> Dictionary:
	var url = "/_api/document/" + collection_name + "/" + vertex_key
	return await self.connection.send_request(url, "PATCH", vertex_data)

# Ersetzt einen Vertex in der angegebenen Collection
func replace_vertex(collection_name: String, vertex_key: String, vertex_data: Dictionary) -> Dictionary:
	var url = "/_api/document/" + collection_name + "/" + vertex_key
	return await self.connection.send_request(url, "PUT", vertex_data)

# Löscht einen Vertex aus der angegebenen Collection
func delete_vertex(collection_name: String, vertex_key: String) -> Dictionary:
	var url = "/_api/document/" + collection_name + "/" + vertex_key
	return await self.connection.send_request(url, "DELETE")

# Erstellt eine neue Kante in der angegebenen Edge Collection
func create_edge(edge_collection_name: String, from_vertex: String, to_vertex: String, edge_data: Dictionary = {}) -> Dictionary:
	var data = edge_data.duplicate()
	data["_from"] = from_vertex
	data["_to"] = to_vertex
	var url = "/_api/document/" + edge_collection_name
	return await self.connection.send_request(url, "POST", data)

# Holt alle Vertices aus der angegebenen Collection
func get_vertices(collection_name: String, limit: int = 100, skip: int = 0) -> Array:
	var query = "FOR doc IN @@collection LIMIT @skip, @limit RETURN doc"
	var bind_vars = {
		"@collection": collection_name,
		"skip": skip,
		"limit": limit
	}
	var result = await execute_raw_query(query, bind_vars)
	if result.has("result"):
		return result["result"]
	return []
	if result.has("result"):
		return result["result"]
	return []

# Holt alle Kanten aus der angegebenen Edge Collection
func get_edges(edge_collection_name: String, limit: int = 100, skip: int = 0) -> Array:
	var query = "FOR edge IN @@collection LIMIT @skip, @limit RETURN edge"
	var bind_vars = {
		"@collection": edge_collection_name,
		"skip": skip,
		"limit": limit
	}
	var result = await execute_raw_query(query, bind_vars)
	if result.has("result"):
		return result["result"]
	return []

# Holt alle ausgehenden Kanten für einen Vertex
func get_outbound_edges(vertex_id: String, edge_collection_name: String) -> Array:
	var query = "FOR edge IN @@collection FILTER edge._from == @vertex RETURN edge"
	var bind_vars = {
		"@collection": edge_collection_name,
		"vertex": vertex_id
	}
	var result = await execute_raw_query(query, bind_vars)
	if result.has("result"):
		return result["result"]
	return []

# Holt alle eingehenden Kanten für einen Vertex
func get_inbound_edges(vertex_id: String, edge_collection_name: String) -> Array:
	var query = "FOR edge IN @@collection FILTER edge._to == @vertex RETURN edge"
	var bind_vars = {
		"@collection": edge_collection_name,
		"vertex": vertex_id
	}
	var result = await execute_raw_query(query, bind_vars)
	if result.has("result"):
		return result["result"]
	return []
