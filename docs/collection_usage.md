# Collection Usage in Arangodot

## Overview

The Arangodot plugin provides a seamless interface for interacting with ArangoDB collections within the Godot engine. This document outlines how to use the collection features of the plugin, including creating, reading, updating, and deleting documents in a collection.

## Getting Started

To use collections in Arangodot, you first need to establish a connection to your ArangoDB instance using the `ArangoClient` class. The following examples show how to interact with collections and documents using the recommended API.

### Establishing a Connection

```gdscript
Dotenv.load_('res://.env', false, false)
var host = OS.get_environment("HOST")
var username = OS.get_environment("USERNAME")
var password = OS.get_environment("PASSWORD")
var database = OS.get_environment("DATABASE")

var http_req = HTTPRequest.new()
add_child(http_req)
var client = await ArangoClient.new(host, username, password, http_req)
var success = client.connection.is_authenticated()
if success:
	print("Connected successfully!")
```

### Creating a Collection

To create a new collection, use the `create_collection` method on the database object:

```gdscript
var db = client.use_database(database)
# Create a vertex/document collection (if it does not exist yet)
var person_collection_result = await db.create_collection("persons", false)  # false = Document/Vertex Collection
print("Persons collection created/opened: ", person_collection_result)
# Create an edge collection
var friendship_collection_result = await db.create_collection("friendships", true)  # true = Edge Collection
print("Friendship edge collection created/opened: ", friendship_collection_result)
```

### Adding Documents

You can add documents (vertices) to your collection using the `create_vertex` method on the client:

```gdscript
var alice_data = {
	"name": "Alice",
	"age": 30,
	"hobbies": ["Reading", "Programming"]
}

var bob_data = {
	"name": "Bob",
	"age": 32,
	"hobbies": ["Sports", "Cooking"]
}

var alice = await client.create_vertex("persons", alice_data)
var bob = await client.create_vertex("persons", bob_data)
print("Alice created: ", alice)
print("Bob created: ", bob)
```

### Retrieving Documents

To retrieve all documents (vertices) from a collection, use the `get_vertices` method:

```gdscript
var all_persons = await client.get_vertices("persons")
print("All persons:")
for person in all_persons:
	print(person)
```

### Updating Documents

document.set_data({"_key": "document_key", "name": "Jane Doe", "age": 31})
To update an existing document, use the `update_vertex` method:

```gdscript
alice_data["age"] = 31
var updated_alice = await client.update_vertex("persons", alice["_key"], alice_data)
print("Alice updated: ", updated_alice)
```

### Deleting Documents

To delete a document from a collection, use the `delete_vertex` method:

```gdscript
var delete_result = await client.delete_vertex("persons", alice["_key"])
print("Alice deleted: ", delete_result)
```

## Conclusion

The Arangodot plugin simplifies the process of managing collections in ArangoDB from within Godot. By following the examples provided, you can easily create, read, update, and delete documents in your collections. For more advanced usage, refer to the other documentation sections on graphs and error handling.
