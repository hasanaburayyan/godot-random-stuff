extends MarginContainer


@onready var retrieve_button: Button = %RetrieveInfoButton
@onready var market_address_text: TextEdit = %MarketAddressTextEdit
@onready var http_request = $HTTPRequest
@onready var game_entries: VBoxContainer = %GameEntries

var game_entry_scene: PackedScene = preload("uid://cuja7ktdfysc8")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	retrieve_button.pressed.connect(_on_retrieve)
	http_request.request_completed.connect(_on_http_request_request_completed)

func _on_retrieve():
	print("attempt to retrieve")
	var url = market_address_text.text
	var headers = ["Content-Type: application/json"]
	var err: Error = http_request.request(url, headers, HTTPClient.METHOD_GET)
	if err != Error.OK:
		print(err)
	


func _on_http_request_request_completed(_result: int, _response_code: int, _headers: PackedStringArray, body: PackedByteArray) -> void:
	print("HTTP request completed. Result: ", _result, " Response code: ", _response_code)
	
	if _result != HTTPRequest.RESULT_SUCCESS:
		print("HTTP request failed with result: ", _result)
		return
	
	var body_text = body.get_string_from_utf8()
	print("Response body length: ", body_text.length())
	print("Response body preview: ", body_text.substr(0, 200))
	
	var json = JSON.parse_string(body_text)
	if json == null:
		print("Failed to parse JSON")
		return
	
	if not json.has("available_plugins"):
		print("JSON missing 'available_plugins' key. Keys: ", json.keys())
		return
	
	var plugins = json.available_plugins
	print("Found ", plugins.size(), " plugins")
	
	if game_entries == null:
		print("ERROR: game_entries is null!")
		return
		
	for child in game_entries.get_children():
		child.queue_free()
	
	for p in plugins:
		var game_scene := game_entry_scene.instantiate() as GameEntry
		game_scene.game_name = p.Title
		game_scene.game_desc = p.Description
		game_scene.author_name = p.Author.Name
		game_scene.tags = p.Tags
		var game_files = p.Assets.game_files.url
		game_scene.download_url = game_files
		
		game_entries.add_child(game_scene)
		print("Added game entry: ", p.Title)
	
	print("Total game entries now: ", game_entries.get_child_count())
