extends Resource

class_name ArangoSchema

var collections: Dictionary = {}
var edges: Dictionary = {}

func _init():
    # Initialize the schema with default values
    collections = {
        "users": {
            "type": "document",
            "properties": {
                "name": "string",
                "email": "string",
                "age": "int"
            }
        },
        "products": {
            "type": "document",
            "properties": {
                "title": "string",
                "price": "float",
                "stock": "int"
            }
        }
    }
    
    edges = {
        "user_product": {
            "type": "edge",
            "properties": {
                "user_id": "string",
                "product_id": "string",
                "purchased_at": "datetime"
            }
        }
    }

func add_collection(name: String, schema: Dictionary) -> void:
    collections[name] = schema

func add_edge(name: String, schema: Dictionary) -> void:
    edges[name] = schema

func get_collection_schema(name: String) -> Dictionary:
    return collections.get(name, null)

func get_edge_schema(name: String) -> Dictionary:
    return edges.get(name, null)

func validate_document(collection_name: String, document: Dictionary) -> bool:
    var schema = get_collection_schema(collection_name)
    if schema == null:
        return false
    
    for property in schema.properties.keys():
        if not document.has(property):
            return false
        # Additional type validation can be added here
    
    return true

func validate_edge(edge_name: String, edge_data: Dictionary) -> bool:
    var schema = get_edge_schema(edge_name)
    if schema == null:
        return false
    
    for property in schema.properties.keys():
        if not edge_data.has(property):
            return false
        # Additional type validation can be added here
    
    return true