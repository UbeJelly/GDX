extends Control


@export var reset_speed := 359.0
@export var jump_speed := 1079.0
@export var spin_speed := 60.0

@onready var vinyl := $Vinyl
@onready var can_spin: = true : set = allow_spin


func allow_spin(allow: bool) -> void:
	can_spin = allow


func _process(delta: float) -> void:
	if can_spin:
		vinyl.rotation_degrees += spin_speed * delta


func _input(event: InputEvent) -> void:
	# Single movement
	if event.is_action_pressed("ui_down") or event.is_action_pressed("ui_right") or event is InputEventMouseButton and event.is_pressed() and event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
		rotate_disc(vinyl.rotation_degrees + reset_speed)
	if event.is_action_pressed("ui_up") or event.is_action_pressed("ui_left") or event is InputEventMouseButton and event.is_pressed() and event.button_index == MOUSE_BUTTON_WHEEL_UP:
		rotate_disc(vinyl.rotation_degrees - reset_speed)

	# Jump to the Nth item
	if event.is_action_pressed("ui_page_down"):
		rotate_disc(vinyl.rotation_degrees + jump_speed)
	if event.is_action_pressed("ui_page_up"):
		rotate_disc(vinyl.rotation_degrees - jump_speed)


func rotate_disc(vector: float) -> void:
	var tween: Tween = create_tween()
	tween.tween_property(vinyl, "rotation_degrees", vector, 0.5).set_ease(Tween.EASE_IN_OUT).set_trans(Tween.TRANS_LINEAR)
	
