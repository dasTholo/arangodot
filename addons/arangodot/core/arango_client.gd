extends RefCounted

class_name ArangoClient


var connection: ArangoConnection
var database: ArangoDatabase

# Initialize only with the connection
func _init(url: String = "", username: String = "", password: String = "", http_request: HTTPRequest = null):
	if url != "" and http_request != null:
		self.connection = ArangoConnection.new(url, username, password, http_request)
		var success = await self.connection.authenticate()
		if success:
			print("Connection to ArangoDB established")
		else:
			push_error("Connection failed")
	else:
		push_error("Can't initialize ArangoClient")



func use_database(database_name: String) -> ArangoDatabase:
	self.database = ArangoDatabase.new(self.connection, database_name)
	self.database.set_client(self)
	return self.database


# Executes a raw AQL query
func execute_raw_query(query: String, bind_vars: Dictionary = {}) -> Dictionary:
	return await self.connection.send_request("/_api/cursor", "POST", {
		"query": query,
		"bindVars": bind_vars
	})


# Creates a new vertex in the specified collection
func create_vertex(collection_name: String, vertex_data: Dictionary) -> Dictionary:
	var url = "/_api/document/" + collection_name
	return await self.connection.send_request(url, "POST", vertex_data)


# Retrieves a vertex from the specified collection
func get_vertex(collection_name: String, vertex_key: String) -> Dictionary:
	var url = "/_api/document/" + collection_name + "/" + vertex_key
	return await self.connection.send_request(url, "GET")


# Updates a vertex in the specified collection
func update_vertex(collection_name: String, vertex_key: String, vertex_data: Dictionary) -> Dictionary:
	var url = "/_api/document/" + collection_name + "/" + vertex_key
	return await self.connection.send_request(url, "PATCH", vertex_data)


# Replaces a vertex in the specified collection
func replace_vertex(collection_name: String, vertex_key: String, vertex_data: Dictionary) -> Dictionary:
	var url = "/_api/document/" + collection_name + "/" + vertex_key
	return await self.connection.send_request(url, "PUT", vertex_data)


# Deletes a vertex from the specified collection
func delete_vertex(collection_name: String, vertex_key: String) -> Dictionary:
	var url = "/_api/document/" + collection_name + "/" + vertex_key
	return await self.connection.send_request(url, "DELETE")


# Creates a new edge in the specified edge collection
func create_edge(edge_collection_name: String, from_vertex: String, to_vertex: String, edge_data: Dictionary = {}) -> Dictionary:
	var data = edge_data.duplicate()
	data["_from"] = from_vertex
	data["_to"] = to_vertex
	var url = "/_api/document/" + edge_collection_name
	return await self.connection.send_request(url, "POST", data)


# Retrieves all vertices from the specified collection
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


# Retrieves all edges from the specified edge collection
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


# Retrieves all outbound edges for a vertex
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


# Retrieves all inbound edges for a vertex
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
