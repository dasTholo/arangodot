extends Node

class_name ArangoError

enum ErrorType {
    CONNECTION_ERROR,
    QUERY_ERROR,
    NOT_FOUND,
    INVALID_DATA,
    AUTHENTICATION_ERROR,
    UNKNOWN_ERROR
}

var error_type: ErrorType
var message: String

func _init(type: ErrorType, msg: String) -> void:
    error_type = type
    message = msg

func get_error_message() -> String:
    match error_type:
        ErrorType.CONNECTION_ERROR:
            return "Connection Error: " + message
        ErrorType.QUERY_ERROR:
            return "Query Error: " + message
        ErrorType.NOT_FOUND:
            return "Not Found: " + message
        ErrorType.INVALID_DATA:
            return "Invalid Data: " + message
        ErrorType.AUTHENTICATION_ERROR:
            return "Authentication Error: " + message
        ErrorType.UNKNOWN_ERROR:
            return "Unknown Error: " + message
        _:
            return "Unspecified Error: " + message

func is_fatal() -> bool:
    return error_type in [ErrorType.CONNECTION_ERROR, ErrorType.AUTHENTICATION_ERROR]