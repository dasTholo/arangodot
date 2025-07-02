extends Resource

class_name ArangoResourceSerializer

# Serializes a resource to JSON format
static func serialize(resource: Dictionary) -> String:
    return JSON.stringify(resource)

# Deserializes a JSON string to a resource
static func deserialize(json_string: String) -> Dictionary:
    var result = JSON.parse_string(json_string)
    if result.error != OK:
        push_error("Failed to parse JSON: %s" % result.error_string)
        return {}
    return result.result

# Serializes an array of resources to JSON format
static func serialize_array(resources: Array) -> String:
    return JSON.stringify(resources)

# Deserializes a JSON string to an array of resources
static func deserialize_array(json_string: String) -> Array:
    var result = JSON.parse_string(json_string)
    if result.error != OK:
        push_error("Failed to parse JSON: %s" % result.error_string)
        return []
    var data_received = result.result
    if typeof(data_received) == TYPE_ARRAY:
        return data_received
    else:
        print("Unexpected data")
        return []