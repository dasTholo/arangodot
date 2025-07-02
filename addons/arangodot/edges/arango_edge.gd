extends RefCounted

class_name ArangoEdge

var _key: String
var _id: String
var _rev: String
var _from: String
var _to: String
var _data: Dictionary
var _collection: String

func _init(from_vertex: String = "", to_vertex: String = "", data: Dictionary = {}, collection: String = ""):
	_collection = collection
	_from = from_vertex
	_to = to_vertex
	_data = data.duplicate()
	
	if _data.has("_key"):
		_key = _data["_key"]
	if _data.has("_id"):
		_id = _data["_id"]
	if _data.has("_rev"):
		_rev = _data["_rev"]
	if _data.has("_from"):
		_from = _data["_from"]
	if _data.has("_to"):
		_to = _data["_to"]

func get_key() -> String:
	return _key

func get_id() -> String:
	return _id

func get_rev() -> String:
	return _rev

func get_from() -> String:
	return _from

func get_to() -> String:
	return _to

func get_data() -> Dictionary:
	return _data

func set_data(data: Dictionary) -> void:
	_data = data.duplicate()
	if _data.has("_key"):
		_key = _data["_key"]
	if _data.has("_id"):
		_id = _data["_id"]
	if _data.has("_rev"):
		_rev = _data["_rev"]
	if _data.has("_from"):
		_from = _data["_from"]
	if _data.has("_to"):
		_to = _data["_to"]

func save(edge_collection: String, database: ArangoDatabase) -> Dictionary:
	if not _from or not _to:
		push_error("Edge must have _from and _to properties")
		return {"error": true, "message": "Edge must have _from and _to properties"}
		
	var data = _data.duplicate()
	data["_from"] = _from
	data["_to"] = _to
	
	if _key:
		return await database.client.update_vertex(edge_collection, _key, data)
	else:
		var result = await database.client.create_edge(edge_collection, _from, _to, _data)
		if result.has("_key"):
			_key = result["_key"]
		if result.has("_id"):
			_id = result["_id"]
		if result.has("_rev"):
			_rev = result["_rev"]
		return result
