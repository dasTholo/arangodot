# Arangodot

Ein GDScript Addon für Godot 4.4, welches eine Schnittstelle zwischen Godot Resourcen und der ArangoDB Datenbank darstellt.
Das Projekt orientiert sich stark an Arangodantic.


# Arangodot

Arangodot is a GDScript addon for Godot 4.4 that provides an interface between Godot resources and the ArangoDB database. This project is heavily inspired by Arangodantic and aims to facilitate seamless integration with ArangoDB, allowing developers to manage collections, documents, vertices, edges, and graphs directly within the Godot engine.

## Features

- **ArangoDB Client**: Connect to and interact with an ArangoDB server.
- **Collections**: Create, read, update, and delete documents in collections.
- **Graphs**: Manage vertices and edges, allowing for complex graph structures.
- **Error Handling**: Utility functions for managing errors related to database operations.
- **JSON Handling**: Functions for serializing and deserializing data to and from JSON format.

## Installation


1. Clone the repository or download the ZIP file.
2. Place the `arangodot` folder into the `addons` directory of your Godot project.
3. Copy the provided `.env-example` file (found in `addons/dotenv/examples/example.env`) to your project root and rename it to `.env`.
4. Fill in your ArangoDB connection details in the `.env` file. Example:

```env
HOST=http://localhost:8529
USERNAME=your_username
PASSWORD=your_password
DATABASE=your_database
```

5. Enable the plugin in the Godot editor by navigating to `Project` -> `Project Settings` -> `Plugins` and toggling the Arangodot plugin to "Active".

## Usage

### Connecting to ArangoDB

To connect to an ArangoDB instance, you can use the `ArangoClient` class. Here is a simple example:

```gdscript
var client = ArangoClient.new()
client.arangodb_connect("http://localhost:8529", "username", "password")
```

### Working with Collections

You can create and manage collections using the `ArangoCollection` class. For example:

```gdscript
var collection = ArangoCollection.new()
collection.create("my_collection")
```

### Managing Graphs

To work with graphs, utilize the `ArangoGraph` class:

```gdscript
var graph = ArangoGraph.new()
graph.create("my_graph")
```

## Documentation

For detailed usage instructions, please refer to the documentation files located in the `docs` directory:

- [Getting Started](docs/getting_started.md)
- [Collection Usage](docs/collection_usage.md)
- [Graph Usage](docs/graph_usage.md)

## Contributing

Contributions are welcome! Please feel free to submit issues or pull requests to improve the functionality and documentation of Arangodot.

## License

This project is licensed under the MIT License. See the LICENSE file for more details.
