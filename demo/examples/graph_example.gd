extends Node

# Dieses Beispiel demonstriert die Verwendung der Graph-Funktionen des Arangodot-Plugins.
# Es zeigt, wie man einen Graphen erstellt, Vertices und Edges hinzufügt und abfragt.

var arango_client: ArangoClient
var database: ArangoDatabase

func _ready():
	print("Starte Graph-Beispiel...")
	var http_req = HTTPRequest.new()
	add_child(http_req)
	arango_client = await ArangoClient.new("http://localhost", "username", "password", http_req)
	var sucess = arango_client.connection.is_authenticated()
	if sucess:
		print("juhuu")

	
	print("Verbindung erfolgreich hergestellt")
	
	# Datenbank auswählen
	database = arango_client.use_database("oepy_dialog")
	
	# Collections für den Graphen erstellen
	var locations_result = await database.create_collection("locations", false)  # Vertex Collection
	var roads_result = await database.create_collection("roads", true)  # Edge Collection
	
	print("Locations Collection erstellt: ", locations_result)
	print("Roads Collection erstellt: ", roads_result)
	
	
	# Vertices (Locations) erstellen
	var berlin_data = {"name": "Berlin", "population": 3645000, "country": "Germany"}
	var munich_data = {"name": "Munich", "population": 1472000, "country": "Germany"}
	var frankfurt_data = {"name": "Frankfurt", "population": 753056, "country": "Germany"}
	
	var berlin = await arango_client.create_vertex("locations", berlin_data)
	var munich = await arango_client.create_vertex("locations", munich_data)
	var frankfurt = await arango_client.create_vertex("locations", frankfurt_data)
	
	print("Locations erstellt:")
	print("- Berlin: ", berlin["_key"])
	print("- Munich: ", munich["_key"])
	print("- Frankfurt: ", frankfurt["_key"])
	
	# Kanten (Straßenverbindungen) erstellen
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
	
	# Edges erstellen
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
	
	print("\nVerbindungen erstellt!")
	# Graph-Definition erstellen
	var edge_definitions = [
		{
			"collection": "roads",
			"from": ["locations"],
			"to": ["locations"]
		}
	]
	
	# Graph erstellen
	var graph_result = await database.create_graph("travel_map", edge_definitions)
	print("Graph erstellt: ", graph_result)
	
	# Graph-Abfragen ausführen
	# Beispiel 1: Alle Verbindungen von Berlin abrufen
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
	
	print("\nVerbindungen von Berlin:")
	if outbound_result.has("result"):
		for connection in outbound_result["result"]:
			print("- Nach ", connection["destination"], " (", connection["distance"], " km)")
	
	# Beispiel 2: Kürzeste Route finden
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
	
	print("\nKürzeste Route von Berlin nach München:")
	if path_result.has("result") and path_result["result"].size() > 0:
		var route = path_result["result"][0]
		print("Gesamtdistanz: ", route["distance"], " km")
		print("Route: ", " -> ".join(route["path"]))
	else:
		print("Keine Route gefunden")
	
	print("\nGraph-Beispiel abgeschlossen!")
