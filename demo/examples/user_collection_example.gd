# user_collection_example.gd

extends Node

# Beispielskript zur Demonstration der Benutzung von User-Collections mit Arangodot

var arango_client: ArangoClient

func _ready():
	# Client initialisieren und verbinden
	var http_req = HTTPRequest.new()
	add_child(http_req)
	arango_client = await ArangoClient.new("http://localhost", "username", "password", http_req)
	var sucess = arango_client.connection.is_authenticated()
	if sucess:
		print("juhuu")
	
	print("Verbindung erfolgreich hergestellt")
	
	# Datenbank auswählen
	var arango_database = arango_client.use_database("oepy_dialog")
	
	# User-Collection erstellen (falls sie nicht existiert)
	var collection_result = await arango_database.create_collection("users", false)
	print("User Collection erstellt/geöffnet: ", collection_result)
	
	# Beispiel zum Hinzufügen eines Benutzerdokuments
	var user_data = {
		"name": "John Doe",
		"email": "john.doe@example.com",
		"age": 30
	}
	
	var user_doc = await arango_client.create_vertex("users", user_data)
	print("Benutzer erstellt: ", user_doc)
	
	# Beispiel für ArangoVertex-Klasse zur einfacheren Handhabung
	var user_vertex = ArangoVertex.new("users", user_doc)
	print("Benutzer-Key: ", user_vertex.get_key())
	
	# Beispiel zum Abrufen aller Benutzer
	var all_users = await arango_client.get_vertices("users")
	print("\nAlle Benutzer:")
	for user in all_users:
		print("- ", user["name"], " (", user["email"], ")")
	
	# Beispiel zum Aktualisieren eines Benutzers
	user_data["age"] = 31
	var updated_user = await arango_client.update_vertex("users", user_doc["_key"], user_data)
	print("\nBenutzer aktualisiert: ", updated_user)
	
	# Beispiel zum Abfragen mit Filter
	var query = """
        FOR u IN users
        FILTER u.age > 30
        RETURN { name: u.name, email: u.email, age: u.age }
	"""
	
	var query_result = await arango_client.execute_raw_query(query)
	print("\nBenutzer über 30:")
	if query_result.has("result"):
		for user in query_result["result"]:
			print("- ", user["name"], " (", user["age"], ")")
	
	# Beispiel zum Löschen eines Benutzers
	var delete_result = await arango_client.delete_vertex("users", user_doc["_key"])
	print("\nBenutzer gelöscht: ", delete_result)
	
	# Anzahl der verbleibenden Benutzer prüfen
	var count_query = """
        RETURN LENGTH(FOR u IN users RETURN u)
	"""
	var count_result = await arango_client.execute_raw_query(count_query)
	print("\nAnzahl verbleibender Benutzer: ", count_result["result"][0])
