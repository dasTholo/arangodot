extends Node

# Diese Demo zeigt die Funktionalität des Arangodot-Plugins mit der neuen API-Struktur

func _ready():
	print("Starte ArangoDB Demo Pull...")
	
	# Hole den existierenden HTTPRequest-Node
	
	# Initialisiere den ArangoDB-Client und stelle eine Verbindung her
	Dotenv.load_('res://.env', false, false)
	var host = OS.get_environment("HOST")
	var username = OS.get_environment("USERNAME")
	var password = OS.get_environment("PASSWORD")
	var database = OS.get_environment("DATABASE")

	
	var http_req = HTTPRequest.new()
	add_child(http_req)
	var client = await ArangoClient.new(host, username, password, http_req)
	var sucess = client.connection.is_authenticated()
	if sucess:
		print("juhuu")
	
	# Eine Datenbank auswählen
	var db = client.use_database(database)
	
	# Eine Vertex-Collection erstellen (falls sie noch nicht existiert)
	var person_collection_result = await db.create_collection("persons", false)  # false = Dokument/Vertex-Collection
	print("Persons Collection erstellt/geöffnet: ", person_collection_result)
	
	# Eine Edge-Collection erstellen
	var friendship_collection_result = await db.create_collection("friendships", true)  # true = Edge-Collection
	print("Friendship Edge-Collection erstellt/geöffnet: ", friendship_collection_result)
	
	# Vertex-Daten erstellen
	var alice_data = {
		"name": "Alice",
		"age": 30,
		"hobbies": ["Lesen", "Programmieren"]
	}
	
	var bob_data = {
		"name": "Bob",
		"age": 32,
		"hobbies": ["Sport", "Kochen"]
	}
	
	# Vertices in die Collection einfügen
	var alice = await client.create_vertex("persons", alice_data)
	var bob = await client.create_vertex("persons", bob_data)
	
	print("Alice erstellt: ", alice)
	print("Bob erstellt: ", bob)
	
	# Erstelle einen ArangoVertex für einfacheren Zugriff
	var alice_vertex = ArangoVertex.new("persons", alice)
	var bob_vertex = ArangoVertex.new("persons", bob)
	
	print("Alice-Key: ", alice_vertex.get_key())
	print("Bob-Key: ", bob_vertex.get_key())
	# Eine Kante zwischen den Vertices erstellen
	var friendship = {
		"since": 2023,
		"strength": "strong"
	}
	
	var edge_result = await client.create_edge(
		"friendships", 
		"persons/" + alice["_key"], 
		"persons/" + bob["_key"], 
		friendship
	)
	print("Freundschaft erstellt: ", edge_result)
	
	# Einige Abfragen durchführen
	
	# Alle Personen abfragen
	var all_persons = await client.get_vertices("persons")
	print("Alle Personen:")
	for person in all_persons:
		print(person)
	
	# change database
	var md_t = client.use_database("medictask")

	var person_collection_mdt = await md_t.create_collection("persons", false)
	
	var alice_data_mdt = {
		"name": "Alice",
		"age": 30,
		"hobbies": ["Lesen", "Programmieren"]
	}
	
	var bob_data_mdt = {
		"name": "Bob",
		"age": 32,
		"hobbies": ["Sport", "Kochen"]
	}
	var alice_mdt = await client.create_vertex("persons", alice_data)
	var bob_mdt = await client.create_vertex("persons", bob_data)
	print("Alice erstellt: ", alice_mdt)
	print("Bob erstellt: ", bob_mdt)
