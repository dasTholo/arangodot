extends Node

class_name ArangoCollection

var collection_name: String
var database: ArangoDatabase
var documents: Array = []

func _init(collection_name: String, db: ArangoDatabase):
	print_debug("ArangoCollection ist not implemented yet")
	self.collection_name = collection_name
	database = db

func create_document(data: Dictionary) -> void:
	# Logic to create a document in the collection
	documents.append(data)
	# Here you would typically send a request to the ArangoDB to create the document

func read_document(document_id: String) -> Dictionary:
	# Logic to read a document from the collection
	# This is a placeholder for actual retrieval logic
	return {"_id": document_id, "data": "sample data"}

func update_document(document_id: String, data: Dictionary) -> void:
	# Logic to update a document in the collection
	# Here you would typically send a request to the ArangoDB to update the document
	pass

func delete_document(document_id: String) -> void:
	# Logic to delete a document from the collection
	# Here you would typically send a request to the ArangoDB to delete the document
	pass

func list_documents() -> Array:
	# Logic to list all documents in the collection
	return documents
