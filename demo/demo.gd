extends Node

# This demo shows the functionality of the Arangodot plugin with the new API structure

func _ready():
	print("Starting ArangoDB Demo Pull...")
	
	# Get the existing HTTPRequest node
	
	# Initialize the ArangoDB client and connect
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
		print("Yay!")
	
	# Select a database
	var db = client.use_database(database)
	
	# Create a vertex collection (if it does not exist yet)
	var person_collection_result = await db.create_collection("persons", false)  # false = Document/Vertex Collection
	print("Persons collection created/opened: ", person_collection_result)
	
	# Create an edge collection
	var friendship_collection_result = await db.create_collection("friendships", true)  # true = Edge Collection
	print("Friendship edge collection created/opened: ", friendship_collection_result)
	
	# Create vertex data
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
	
	# Insert vertices into the collection
	var alice = await client.create_vertex("persons", alice_data)
	var bob = await client.create_vertex("persons", bob_data)
	
	print("Alice created: ", alice)
	print("Bob created: ", bob)
	
	# Create an ArangoVertex for easier access
	var alice_vertex = ArangoVertex.new("persons", alice)
	var bob_vertex = ArangoVertex.new("persons", bob)
	
	print("Alice key: ", alice_vertex.get_key())
	print("Bob key: ", bob_vertex.get_key())
	# Create an edge between the vertices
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
	print("Friendship created: ", edge_result)
	
	# Perform some queries
	
	# Query all persons
	var all_persons = await client.get_vertices("persons")
	print("All persons:")
	for person in all_persons:
		print(person)
	
	# change database
	var md_t = client.use_database("medictask")

	var person_collection_mdt = await md_t.create_collection("persons2", false)
	

	var alice_data_mdt = {
		"name": "Alice",
		"age": 30,
		"hobbies": ["Reading", "Programming"]
	}
	
	var bob_data_mdt = {
		"name": "Bob",
		"age": 32,
		"hobbies": ["Sports", "Cooking"]
	}
	var alice_mdt = await client.create_vertex("persons2", alice_data)
	var bob_mdt = await client.create_vertex("persons2", bob_data)
	print("Alice at other DB created: ", alice_mdt)
	print("Bob at other DB created: ", bob_mdt)
