extends Resource

class_name ArangoDocument

var _id: String
var _key: String
var _rev: String
var data: Dictionary

# Initializes a new ArangoDocument with the given data
func _init(data: Dictionary):
	self.data = data
	_id = data.get("_id", "")
	_key = data.get("_key", "")
	_rev = data.get("_rev", "")

# Creates a new document in the specified collection
func create(collection_name: String) -> Dictionary:
	var client = await ArangoClient.new()
	return client.create_document(collection_name, data)

# Reads a document by its ID
func read() -> Dictionary:
	var client = await ArangoClient.new()
	return client.get_document(_id)

# Updates the document with new data
func update(new_data: Dictionary) -> Dictionary:
	data = new_data
	var client = await ArangoClient.new()
	return client.update_document(_id, data)

# Deletes the document from the collection
func delete() -> bool:
	var client = await ArangoClient.new()
	return client.delete_document(_id)
