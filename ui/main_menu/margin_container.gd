extends MarginContainer

@onready var button: Button = $HBoxContainer/Button

var player_scene: PackedScene = preload("uid://mdxfrgdma3mc")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	button.pressed.connect(_do_it)


func _do_it():
	var s := player_scene.instantiate()
	get_parent().add_child(s)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
