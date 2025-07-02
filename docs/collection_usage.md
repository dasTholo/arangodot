# Collection Usage in Arangodot

## Overview

The Arangodot plugin provides a seamless interface for interacting with ArangoDB collections within the Godot engine. This document outlines how to use the collection features of the plugin, including creating, reading, updating, and deleting documents in a collection.

## Getting Started

To use collections in Arangodot, you first need to establish a connection to your ArangoDB instance. Ensure that you have the `ArangoConnection` and `ArangoDatabase` classes set up correctly.

### Establishing a Connection

```gdscript
var connection = ArangoConnection.new()
connection.set_host("http://localhost:8529")
connection.set_database("your_database_name")
connection.set_credentials("username", "password")

if connection.arangodb_connect():
	print("Connected to ArangoDB")
else:
	print("Connection failed")
```

### Creating a Collection

To create a new collection, you can use the `ArangoCollection` class.

```gdscript
var collection = ArangoCollection.new()
collection.set_name("my_collection")

if collection.create(connection):
	print("Collection created successfully")
else:
	print("Failed to create collection")
```

### Adding Documents

You can add documents to your collection using the `ArangoDocument` class.

```gdscript
var document = ArangoDocument.new()
document.set_data({"name": "John Doe", "age": 30})

if document.save(collection):
	print("Document added successfully")
else:
	print("Failed to add document")
```

### Retrieving Documents

To retrieve documents from a collection, you can use the `ArangoQuery` class.

```gdscript
var query = ArangoQuery.new()
query.set_query("FOR doc IN my_collection RETURN doc")

var results = query.execute(connection)
for result in results:
	print(result)
```

### Updating Documents

To update an existing document, you can modify its data and save it again.

```gdscript
document.set_data({"_key": "document_key", "name": "Jane Doe", "age": 31})

if document.update(collection):
	print("Document updated successfully")
else:
	print("Failed to update document")
```

### Deleting Documents

To delete a document from a collection, use the `delete` method.

```gdscript
if document.delete(collection):
	print("Document deleted successfully")
else:
	print("Failed to delete document")
```

## Conclusion

The Arangodot plugin simplifies the process of managing collections in ArangoDB from within Godot. By following the examples provided, you can easily create, read, update, and delete documents in your collections. For more advanced usage, refer to the other documentation sections on graphs and error handling.
