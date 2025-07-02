extends Node

func _ready():
	print("Starting ArangoDB authentication test...")
	authenticate()

# Function to perform ArangoDB authentication
func authenticate():
	# Create HTTP request node
	var http_request = HTTPRequest.new()
	add_child(http_request)
	http_request.request_completed.connect(_on_request_completed)
	
	# Set up URL, headers and body
	var url = "http://osminog.de:8529/_open/auth"
	var headers = [
		"Accept: application/json",
		"Content-Type: application/json"
	]
	var body = JSON.stringify({
		"username": "oepy",
		"password": "ultra5OD"
	})
	
	print("Sending request to: " + url)
	print("Headers: " + str(headers))
	print("Body: " + body)
	
	# Make the request
	var error = http_request.request(url, headers, HTTPClient.METHOD_POST, body)
	if error != OK:
		push_error("An error occurred in the HTTP request: " + str(error))

# Called when the HTTP request is completed
func _on_request_completed(result, response_code, headers, body):
	if result != OK:
		print("Request failed with error: ", result)
		return
		
	print("Response code: ", response_code)
	print("Headers: ", headers)
	
	# Parse the JSON response
	var response_text = body.get_string_from_utf8()
	print("Raw response: ", response_text)
	
	var json_response = JSON.parse_string(response_text)
	if json_response == null:
		print("Failed to parse JSON response")
	else:
		print("Parsed response: ", json_response)
	
	# Check if we got a JWT token
	if json_response != null and json_response.has("jwt"):
		print("Authentication successful! JWT token received.")
	else:
		print("Authentication failed! No JWT token in response.")
