class_name GameEntry

extends HBoxContainer

@export var game_name: String
@export var game_desc: String
@export var author_name: String
@export var tags: PackedStringArray
@export var download_url: String

@onready var game_name_label: Label = $GameNameLabel
@onready var game_description_label: Label = $GameDescriptionLabel
@onready var author_label: Label = $AuthorLabel
@onready var tags_label: Label = $TagsLabel
@onready var download_button: Button = $DownloadButton



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	game_name_label.text = game_name
	game_description_label.text = game_desc
	author_label.text = author_name
	tags_label.text = "%s" % tags
	download_button.pressed.connect(_on_download_button_pressed)
	
func _on_download_button_pressed():
	print("downloading game assets from: %s" % download_url)
	
