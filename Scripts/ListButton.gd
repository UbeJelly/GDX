extends TextureButton


@onready var slider: TextureProgressBar = $Slider
@onready var scroll: ScrollContainer = $Scroll
@onready var _title: RichTextLabel = $Scroll/Title


func set_title(title: String) -> void:
	_title.text = title


func set_artist(artist: String) -> void:
	$Artist.text = artist


func _process(_delta: float) -> void:
	scroll.scroll_horizontal += 1
	if scroll.scroll_horizontal >= _title.size.x - scroll.size.x:
		scroll.scroll_horizontal = 0


func set_duration(time: float) -> void:
	slider.max_value = time
	slider.show()


func set_time(time: float) -> void:
	slider.value = time


func reset_slider() -> void:
	slider.max_value = 0.0
	slider.value = 0.0
	slider.hide()
