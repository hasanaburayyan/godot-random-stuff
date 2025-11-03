extends CharacterBody2D


const SPEED = 300.0
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var mini_viewport: SubViewport = %MiniViewport
@onready var mini_overlay: CanvasLayer = $MiniOverlay
@onready var viewport_container: SubViewportContainer = $MiniOverlay/SubViewportContainer

# Drag state vars
var is_dragging: bool = false
var drag_offset: Vector2 = Vector2.ZERO


func _process(_delta: float) -> void:
	var move_vec = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	if move_vec != Vector2.ZERO:
		animated_sprite_2d.play()
	else:
		animated_sprite_2d.pause()
	velocity = move_vec * 200
	move_and_slide()
	

var game_launched = false

func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_action_pressed("launch_minigame"):
		if !game_launched:
			var scene := load("uid://dkw3rdnohglau")
			launch_minigame(scene)
			game_launched = true
		else:
			mini_overlay.visible = !mini_overlay.visible

func launch_minigame(mini_game_scene: PackedScene):	
	for child in mini_viewport.get_children():
		child.queue_free()
	
	# Get viewport size
	var viewport_size = mini_viewport.size
	var scale_factor = 0.5  # Scale down to 50% - adjust this value (0.3 = 30%, 0.4 = 40%, etc.)
	
	# Create a Control node to scale everything down
	var scale_container = Control.new()
	# Size needs to be larger to fill viewport after scaling
	# If viewport is 512x512 and scale is 0.5, container should be 1024x1024 to fill it
	var container_size = viewport_size / scale_factor
	scale_container.size = container_size
	scale_container.position = Vector2.ZERO
	# Apply scale - this will make the 1024x1024 content appear as 512x512
	scale_container.scale = Vector2(scale_factor, scale_factor)
	
	var mini_game_instance = mini_game_scene.instantiate()
	scale_container.add_child(mini_game_instance)
	
	# Make the game instance fill the scale container properly
	if mini_game_instance is Control:
		mini_game_instance.set_anchors_preset(Control.PRESET_FULL_RECT)
		mini_game_instance.size = container_size
	
	mini_viewport.add_child(scale_container)
	
	# Wait a frame to ensure layout is complete
	await get_tree().process_frame
	
	mini_overlay.visible = true
