@tool
extends VBoxContainer

var button: PackedScene = preload("res://Scenes/ListButton.tscn")
var buttons: Array[Node] = get_children()
var list_size := 10
var tween: Tween


func _ready() -> void:
	set_buttons()


func set_buttons() -> void:
	buttons = get_children()
	for i in list_size:
		var new_btn = button.instantiate()
		add_child(new_btn, true)
