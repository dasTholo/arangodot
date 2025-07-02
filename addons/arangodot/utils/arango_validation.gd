extends Node

class_name ArangoValidation

# Validates if the given data is a valid document for ArangoDB
static func validate_document(data: Dictionary) -> bool:
    if not data.has("key") or not data.has("value"):
        push_error("Document must contain 'key' and 'value' fields.")
        return false
    return true

# Validates if the given vertex data is valid
static func validate_vertex(data: Dictionary) -> bool:
    if not data.has("id") or not data.has("properties"):
        push_error("Vertex must contain 'id' and 'properties' fields.")
        return false
    return true

# Validates if the given edge data is valid
static func validate_edge(data: Dictionary) -> bool:
    if not data.has("from") or not data.has("to") or not data.has("properties"):
        push_error("Edge must contain 'from', 'to', and 'properties' fields.")
        return false
    return true

# Utility function to push error messages
static func push_error(message: String) -> void:
    print("Validation Error: ", message)