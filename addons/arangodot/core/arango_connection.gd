extends RefCounted  # Ändere zu RefCounted, da wir keinen eigenen Node mehr erstellen

class_name ArangoConnection

signal authentication_completed(success: bool)

# Vorschlag: Konstanten für wiederverwendete Strings und Mappings.
const _CONTENT_TYPE_JSON := "Content-Type: application/json"
const _HTTP_METHODS := {
	"GET": HTTPClient.METHOD_GET,
	"POST": HTTPClient.METHOD_POST,
	"PUT": HTTPClient.METHOD_PUT,
	"DELETE": HTTPClient.METHOD_DELETE,
	"PATCH": HTTPClient.METHOD_PATCH,
}

var base_url: String
var username: String
var password: String
var database: String = "_system"
var auth_token: String = ""
var http_client: HTTPRequest # must be at scene tree
var _is_authenticating: bool = false
var _is_authenticated: bool = false
var _request_in_progress: bool = false

func _init(url: String, username: String, password: String, request_node: HTTPRequest = null):
	self.base_url = url
	self.username = username
	self.password = password
	self.http_client = request_node

func authenticate() -> bool:
	if http_client == null:
		push_error("ArangoConnection: HTTPRequest node not set. Cannot authenticate.")
		return false
	
	if _is_authenticated:
		return true
		
	if _is_authenticating:
		var success = await authentication_completed
		return success

	_is_authenticating = true
	
	var auth_url = self.base_url + "/_open/auth"
	var headers = ["Content-Type: application/json", "accept: application/json"]

	var body = JSON.stringify({
		"username": self.username,
		"password": self.password
	})

	# Perform POST request
	var error = self.http_client.request(auth_url, headers, HTTPClient.METHOD_POST, body)

	if error != OK:
		push_error("ArangoDB authentication request failed with error: " + str(error))
		_is_authenticating = false
		return false

	var response_array = await self.http_client.request_completed
	var result = response_array[0]
	var response_code = response_array[1]
	# var response_headers = response_array[2] # Unused
	var response_body = response_array[3]

	if result != OK:
		push_error("ArangoDB connection failed with result: " + str(result))
		_is_authenticating = false
		return false

	if response_code != 200:
		push_error("ArangoDB authentication failed with response code: " + str(response_code))
		_is_authenticating = false
		return false

	var response = JSON.parse_string(response_body.get_string_from_utf8())

	if response != null and response.has("jwt"):
		self.auth_token = response["jwt"]
		print("ArangoDB authentication successful")
		_is_authenticated = true
	else:
		push_error("ArangoDB authentication failed: JWT token not found in response")
		_is_authenticated = false

	_is_authenticating = false
	authentication_completed.emit(_is_authenticated)
	return _is_authenticated

func is_authenticated() -> bool:
	return _is_authenticated

func set_database(database_name: String) -> void:
	self.database = database_name

func send_request(path: String, method: String, data: Variant = null) -> Dictionary:
	while _request_in_progress:
		await Engine.get_main_loop().process_frame
	
	_request_in_progress = true
	
	if not _is_authenticated:
		if not await authenticate():
			_request_in_progress = false
			return {"error": true, "code": -1, "message": "Authentication required and failed.", "data": null}

	var url = self.base_url + "/_db/" + self.database + path
	var headers = ["Authorization: Bearer " + self.auth_token]
	
	var body := ""
	if data != null:
		headers.append(_CONTENT_TYPE_JSON)
		body = JSON.stringify(data)
	
	# Vorschlag: Verwende die Map und fange ungültige Methoden ab.
	var http_method: int = _HTTP_METHODS.get(method.to_upper(), -1)
	if http_method == -1:
		var err_msg := "Unsupported HTTP method: %s" % method
		push_error(err_msg)
		_request_in_progress = false
		return {"error": true, "code": -1, "message": err_msg, "data": null}
	
	var request_data = ""
	if data != null:
		request_data = JSON.stringify(data)
	
	var error = self.http_client.request(url, headers, http_method, request_data)
	if error != OK:
		_request_in_progress = false
		return {"error": true, "code": error, "message": "Request failed to start."}
	
	var response_array = await self.http_client.request_completed
	_request_in_progress = false
	var result = response_array[0]
	var response_code = response_array[1]
	# var response_headers = response_array[2] # Unused for now
	var response_body = response_array[3]
	
	if result == OK and response_code >= 200 and response_code < 300:
		var parsed_body = JSON.parse_string(response_body.get_string_from_utf8())
		if parsed_body is Dictionary:
			return parsed_body
		return {"result": parsed_body}
	
	return {"error": true, "code": response_code, "message": "Request failed", "body": response_body.get_string_from_utf8()}
