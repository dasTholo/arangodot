# Getting Started with Arangodot

Welcome to the Arangodot plugin for Godot! This guide will help you get started with using the Arangodot plugin to connect and interact with ArangoDB.

## Prerequisites

Before you begin, ensure you have the following:

- Godot 4.4 or later installed on your machine.
- An ArangoDB server running and accessible.

## Installation

1. **Download the Plugin**: Clone or download the Arangodot repository from GitHub.

2. **Add the Plugin to Your Project**:
   - Copy the `arangodot` folder into the `addons` directory of your Godot project.

3. **Enable the Plugin**:
   - Open your Godot project.
   - Go to `Project` -> `Project Settings` -> `Plugins`.
   - Find `Arangodot` in the list and enable it.

## Configuration

To connect to your ArangoDB server, you need to configure the connection settings:

1. Open the `ArangoConnection` script located in `addons/arangodot/core/arango_connection.gd`.
2. Set the following parameters:
   - `host`: The hostname or IP address of your ArangoDB server.
   - `port`: The port number (default is 8529).
   - `database`: The name of the database you want to connect to.
   - `username`: Your ArangoDB username.
   - `password`: Your ArangoDB password.

## Basic Usage

### Connecting to ArangoDB

To establish a connection to your ArangoDB server, you can use the `ArangoClient` class:

```gdscript
var client = ArangoClient.new()
client.connect("http://localhost:8529", "username", "password")
```

### Working with Collections

You can create and manage collections using the `ArangoCollection` class. Here’s a simple example:

```gdscript
var collection = ArangoCollection.new()
collection.create("my_collection")
```

### Managing Graphs

To work with graphs, use the `ArangoGraph` class. Here’s how to create a graph:

```gdscript
var graph = ArangoGraph.new()
graph.create("my_graph")
```

## Examples

Check out the `demo/examples` directory for practical examples demonstrating how to use collections and graphs with the Arangodot plugin.

## Troubleshooting

If you encounter any issues, please refer to the `docs/collection_usage.md` and `docs/graph_usage.md` for more detailed information on using collections and graphs.

## Conclusion

You are now ready to start using the Arangodot plugin to interact with ArangoDB in your Godot projects. Happy coding!
