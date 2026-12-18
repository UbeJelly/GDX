extends Node
## version 0.3.0

@export var files_path : String = OS.get_system_dir(OS.SYSTEM_DIR_MUSIC)
@export var is_paused := false
@export var shuffled := false
@export var loops_1 := false
@export var jump_nth: int = 4

var data : Array[Dictionary] = []
var ok_formats: PackedStringArray = ["mp3"]
var last_index: int = 0

@onready var sfx: AudioStreamPlayer = $SFX
@onready var player: AudioStreamPlayer = $Player
@onready var visualizer: Control = %Visualizer
@onready var list: VCircularContainer = $UI/List
@onready var disc: Control = $UI/Disc
@onready var cover: TextureRect = $UI/Disc/Vinyl/Mask/Cover
@onready var btn: PackedScene = preload("res://Scenes/ListButton.tscn")


func _ready() -> void:
	var error: Error = get_window().connect("files_dropped", Callable(self, "_on_files_dropped"))
	if not error == OK:
		printerr("ERROR: Connecting files_dropped signal failed.", error_string(error))
	load_library(randi_range(0, data.size() - 1), false)


func load_library(id: int, continued: bool) -> void:
	list.clear_items()
	data.clear()
	load_files(files_path)
	sort_list("reverse")
	set_buttons()
	list.selected_index = id
	last_index = id
	if not continued == true:
		list.selected_index = randi_range(0, data.size() - 1)
		last_index = list.selected_index
		play_from_file(data[list.selected_index])


## Called when files are dropped on the window.
## [param file_dir] is an array of file paths to drop on the window.
func _on_files_dropped(file_dir: PackedStringArray) -> void:
	for path in file_dir:
		var file: String = path.get_file()
		var directory := DirAccess.open(files_path)

		if not directory == null and file.get_extension().to_lower() in ok_formats:
			DirAccess.copy_absolute(path, files_path+"/"+file)

	load_library(last_index, true)


func _input(event: InputEvent) -> void:
	# Single movement
	if event.is_action_pressed("ui_down") or event.is_action_pressed("ui_right") or event is InputEventMouseButton and event.is_pressed() and event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
		list.get_selected_child().reset_slider()
		list.select_next()
		play_audio(true)
	if event.is_action_pressed("ui_up") or event.is_action_pressed("ui_left") or event is InputEventMouseButton and event.is_pressed() and event.button_index == MOUSE_BUTTON_WHEEL_UP:
		list.get_selected_child().reset_slider()
		list.select_previous()
		play_audio(true)

	# Jump to the Nth item
	if event.is_action_pressed("ui_page_down"):
		list.get_selected_child().reset_slider()
		list.jump_next(jump_nth)
		play_audio(true)
	if event.is_action_pressed("ui_page_up"):
		list.get_selected_child().reset_slider()
		list.jump_previous(jump_nth)
		play_audio(true)


func play_audio(add_sfx: bool) -> void:
	if add_sfx == true:
		sfx.play()
	play_from_file(data[list.selected_index])


func load_files(path: String) -> void:
	var dir = DirAccess.open(path)
	if dir:
		for file in dir.get_files():
			if file.get_extension().to_lower() == "mp3":

				var full = "%s/%s" % [path, file]
				var meta = MusicMetadata.new(load_audiostream(full))
				data.append({
					"path": full,
					"title": meta.title,
					"artist": meta.artist,
					"album": meta.album,
					"cover": meta.cover,
					"album_cover": meta.album_cover,
					"bps": meta.bps
				})


func sort_list(order: String) -> void:
	if order == "reverse":
		data.reverse()


func set_buttons() -> void:
	for i in data.size():
		var new_btn := btn.instantiate()
		list.add_child(new_btn, true)
		set_button_data(new_btn, data[i])


func set_button_data(button: TextureButton, meta: Dictionary) -> void:
	if meta.title.length() >= 14:
		button.set_title("%s			%s			" % [meta.title, meta.title])
	else:
		button.set_title(meta.title)
	button.set_artist(meta.artist)


func load_audiostream(path: String) -> AudioStream:
	return AudioStreamMP3.load_from_file(path)


func play_from_file(meta: Dictionary) -> void:
	player.stream = AudioStreamMP3.load_from_file(meta.path)
	cover.texture = meta.cover
	player.play()
	player.set_stream_paused(is_paused)
	list.get_selected_child().set_duration(player.stream.get_length())


func _process(_delta: float) -> void:
	list.get_selected_child().set_time(player.get_playback_position())


func _on_Play_toggled(is_playing: bool) -> void:
	is_paused = !is_playing
	player.set_stream_paused(is_paused)
	disc.allow_spin(is_playing)


func _on_Shuffle_toggled(is_shuffled: bool) -> void:
	shuffled = is_shuffled


func _on_Loop_toggled(loop_1: bool) -> void:
	loops_1 = loop_1


func _on_music_finished() -> void:
	if loops_1 == true:
		play_audio(false)
	else:
		if shuffled == true: list.select_random()
		else: list.select_next()
		play_audio(false)
