extends TextureButton


func _ready() -> void:
	if not connect("mouse_entered", _on_hover) == OK: return
	if not connect("mouse_exited", _on_unhover) == OK: return
	if not connect("pressed", _on_press) == OK: return


func _on_hover() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1.4, 1.4), 0.075).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(self, "scale", Vector2(1.2, 1.2), 0.075).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)


func _on_unhover() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "scale", Vector2(0.8, 0.8), 0.075).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(self, "scale", Vector2.ONE, 0.075).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)


func _on_press() -> void:
	var tween: Tween = create_tween()
	tween.tween_property(self, "scale", Vector2(0.75, 0.75), 0.075).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
	tween.tween_property(self, "scale", Vector2(1.1, 1.1), 0.075).set_ease(Tween.EASE_OUT).set_trans(Tween.TRANS_CUBIC)
