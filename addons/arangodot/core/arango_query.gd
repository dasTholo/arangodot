extends RefCounted

class_name ArangoQuery

var query: String
var bind_vars: Dictionary
var client: ArangoClient

func _init(client = null):
	query = ""
	bind_vars = {}
	self.client = client

func set_client(client: ArangoClient) -> void:
	self.client = client

func set_query(new_query: String) -> void:
	query = new_query

func set_bind_vars(vars: Dictionary) -> void:
	bind_vars = vars

func add_bind_var(key: String, value: Variant) -> void:
	bind_vars[key] = value

func execute() -> Variant:
	if not client:
		push_error("No ArangoClient set for query execution")
		return null
	
	var result = await client.execute_raw_query(query, bind_vars)
	if result.has("result"):
		return result["result"]
	return result
