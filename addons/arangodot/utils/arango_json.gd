extends RefCounted

class_name ArangoJSON

# Utility-Funktionen für die Handhabung von JSON-Daten in ArangoDB

# Parst einen JSON-String und gibt ein Dictionary zurück
static func parse_json(json_string: String) -> Dictionary:
    var result = {}
    var json_result = JSON.parse_string(json_string)
    if json_result == null:
        print("Failed to parse JSON")
        return {}
    return json_result if json_result is Dictionary else {"result": json_result}

# Konvertiert ein Dictionary in einen JSON-String
static func to_json(data: Dictionary) -> String:
    return JSON.stringify(data)

# Führt zwei Dictionaries zusammen und gibt das Ergebnis zurück
static func merge_dicts(dict1: Dictionary, dict2: Dictionary) -> Dictionary:
    var merged = dict1.duplicate()
    for key in dict2.keys():
        merged[key] = dict2[key]
    return merged

# Hilfsfunktion zur Behandlung von JSON-Fehlern
static func push_error(message: String) -> void:
    print("ArangoJSON Error: %s" % message)