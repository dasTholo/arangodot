extends Node

# This example demonstrates the usage of the graph functions of the Arangodot plugin.
# It shows how to create a graph, add vertices and edges, and perform queries.

var arango_client: ArangoClient
var database: ArangoDatabase

func _init() -> void:
	Dotenv.load_('res://.env', false, false)

func _ready():
	print("Starting graph example...")
	var http_req = HTTPRequest.new()
	add_child(http_req)
	var host = OS.get_environment("HOST")
	var username = OS.get_environment("USERNAME")
	var password = OS.get_environment("PASSWORD")
	var database = OS.get_environment("DATABASE")
	arango_client = await ArangoClient.new(host, username, password, http_req)
	var success = arango_client.connection.is_authenticated()
	if success:
		print("Success!")

	print("Connection established")

	# Select database
	database = arango_client.use_database(database)

	# Create collections for the graph
	var locations_result = await database.create_collection("locations", false)  # Vertex Collection
	var roads_result = await database.create_collection("roads", true)  # Edge Collection

	print("Locations collection created: ", locations_result)
	print("Roads collection created: ", roads_result)

	# Create vertices (locations)
	var berlin_data = {"name": "Berlin", "population": 3645000, "country": "Germany"}
	var munich_data = {"name": "Munich", "population": 1472000, "country": "Germany"}
	var frankfurt_data = {"name": "Frankfurt", "population": 753056, "country": "Germany"}

	var berlin = await arango_client.create_vertex("locations", berlin_data)
	var munich = await arango_client.create_vertex("locations", munich_data)
	var frankfurt = await arango_client.create_vertex("locations", frankfurt_data)

	print("Locations created:")
	print("- Berlin: ", berlin["_key"])
	print("- Munich: ", munich["_key"])
	print("- Frankfurt: ", frankfurt["_key"])

	# Create edges (road connections)
	var berlin_munich = {
		"distance": 584,
		"type": "highway"
	}

	var berlin_frankfurt = {
		"distance": 545,
		"type": "highway"
	}

	var frankfurt_munich = {
		"distance": 391,
		"type": "highway"
	}

	# Create edges
	var edge1 = await arango_client.create_edge(
		"roads",
		"locations/" + berlin["_key"],
		"locations/" + munich["_key"],
		berlin_munich
	)

	var edge2 = await arango_client.create_edge(
		"roads",
		"locations/" + berlin["_key"],
		"locations/" + frankfurt["_key"],
		berlin_frankfurt
	)

	var edge3 = await arango_client.create_edge(
		"roads",
		"locations/" + frankfurt["_key"],
		"locations/" + munich["_key"],
		frankfurt_munich
	)

	print("\nConnections created!")
	# Create graph definition
	var edge_definitions = [
		{
			"collection": "roads",
			"from": ["locations"],
			"to": ["locations"]
		}
	]

	# Create graph
	var graph_result = await database.create_graph("travel_map", edge_definitions)
	print("Graph created: ", graph_result)

	# Execute graph queries
	# Example 1: Get all connections from Berlin
	var outbound_query = """
        FOR v, e, p IN 1..1 OUTBOUND @startVertex roads
        RETURN {
            destination: v.name,
            distance: e.distance,
            type: e.type
        }
    """

	var outbound_result = await arango_client.execute_raw_query(outbound_query, {
		"startVertex": "locations/" + berlin["_key"]
	})

	print("\nConnections from Berlin:")
	if outbound_result.has("result"):
		for connection in outbound_result["result"]:
			print("- To ", connection["destination"], " (", connection["distance"], " km)")

	# Example 2: Find shortest route
	var shortest_path_query = """
        FOR v, e, p IN 1..3 OUTBOUND @startVertex roads
        OPTIONS {weightAttribute: 'distance'}
        FILTER v._key == @endVertex
        SORT p.edges[*].distance DESC
        LIMIT 1
        RETURN {
            distance: SUM(p.edges[*].distance),
            path: p.vertices[*].name
        }
    """

	var path_result = await arango_client.execute_raw_query(shortest_path_query, {
		"startVertex": "locations/" + berlin["_key"],
		"endVertex": munich["_key"]
	})

	print("\nShortest route from Berlin to Munich:")
	if path_result.has("result") and path_result["result"].size() > 0:
		var route = path_result["result"][0]
		print("Total distance: ", route["distance"], " km")
		print("Route: ", " -> ".join(route["path"]))
	else:
		print("No route found")

	print("\nGraph example completed!")
