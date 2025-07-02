extends RefCounted

class_name ArangoVertex

var _key: String
var _id: String
var _rev: String
var _data: Dictionary
var _collection: String

func _init(collection: String, data: Dictionary = {}):
	_collection = collection
	_data = data.duplicate()
	if _data.has("_key"):
		_key = _data["_key"]
	if _data.has("_id"):
		_id = _data["_id"]
	if _data.has("_rev"):
		_rev = _data["_rev"]

func get_key() -> String:
	return _key

func get_id() -> String:
	return _id

func get_rev() -> String:
	return _rev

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

func save(collection_name: String, database: ArangoDatabase) -> Dictionary:
	if _key:
		return await database.client.update_vertex(collection_name, _key, _data)
	else:
		var result = await database.client.create_vertex(collection_name, _data)
		if result.has("_key"):
			_key = result["_key"]
		if result.has("_id"):
			_id = result["_id"]
		if result.has("_rev"):
			_rev = result["_rev"]
		return result

func load(collection_name: String, key: String, database: ArangoDatabase) -> bool:
	var result = await database.client.get_vertex(collection_name, key)
	if result.has("error") and result["error"]:
		return false  
		
	_data = result
	_key = result["_key"]
	_id = result["_id"]
	_rev = result["_rev"]
	return true

func delete(database: ArangoDatabase) -> bool:
	if not _key or not _collection:
		return false  
		
	var result = await database.client.delete_vertex(_collection, _key)
	if result.has("error") and result["error"]:
		return false
	return true
