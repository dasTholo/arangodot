# user_collection_example.gd

extends Node

# Example script demonstrating the usage of user collections with Arangodot

var arango_client: ArangoClient

func _ready():
    # Initialize and connect the client
    var http_req = HTTPRequest.new()
    add_child(http_req)
    arango_client = await ArangoClient.new("http://localhost", "username", "password", http_req)
    var success = arango_client.connection.is_authenticated()
    if success:
        print("Success!")
    
    print("Connection established")
    
    # Select the database
    var arango_database = arango_client.use_database("oepy_dialog")
    
    # Create the user collection (if it does not exist)
    var collection_result = await arango_database.create_collection("users", false)
    print("User collection created/opened: ", collection_result)
    
    # Example: Add a user document
    var user_data = {
        "name": "John Doe",
        "email": "john.doe@example.com",
        "age": 30
    }
    
    var user_doc = await arango_client.create_vertex("users", user_data)
    print("User created: ", user_doc)
    
    # Example: Using the ArangoVertex class for easier handling
    var user_vertex = ArangoVertex.new("users", user_doc)
    print("User key: ", user_vertex.get_key())
    
    # Example: Retrieve all users
    var all_users = await arango_client.get_vertices("users")
    print("\nAll users:")
    for user in all_users:
        print("- ", user["name"], " (", user["email"], ")")
    
    # Example: Update a user
    user_data["age"] = 31
    var updated_user = await arango_client.update_vertex("users", user_doc["_key"], user_data)
    print("\nUser updated: ", updated_user)
    
    # Example: Query with filter
    var query = """
        FOR u IN users
        FILTER u.age > 30
        RETURN { name: u.name, email: u.email, age: u.age }
    """
    
    var query_result = await arango_client.execute_raw_query(query)
    print("\nUsers over 30:")
    if query_result.has("result"):
        for user in query_result["result"]:
            print("- ", user["name"], " (", user["age"], ")")
    
    # Example: Delete a user
    var delete_result = await arango_client.delete_vertex("users", user_doc["_key"])
    print("\nUser deleted: ", delete_result)
    
    # Check the number of remaining users
    var count_query = """
        RETURN LENGTH(FOR u IN users RETURN u)
    """
    var count_result = await arango_client.execute_raw_query(count_query)
    print("\nNumber of remaining users: ", count_result["result"][0])
