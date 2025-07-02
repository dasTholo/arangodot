extends Resource

class_name ArangoCollectionResource

var collection_name: String
var schema: Dictionary

func _init():
    collection_name = ""
    schema = {}

func set_collection_name(name: String) -> void:
    collection_name = name

func get_collection_name() -> String:
    return collection_name

func set_schema(new_schema: Dictionary) -> void:
    schema = new_schema

func get_schema() -> Dictionary:
    return schema

func validate_data(data: Dictionary) -> bool:
    # Implement validation logic based on the schema
    return true

func to_json() -> String:
    return JSON.stringify({
        "collection_name": collection_name,
        "schema": schema
    })

func from_json(json_data: String) -> void:
    var data = JSON.parse_string(json_data)
    if data.error == OK:
        collection_name = data.result["collection_name"]
        schema = data.result["schema"]