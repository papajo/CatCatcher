extends Node
## AudioManager - Optional sound effects. Add .wav/.ogg files to assets/audio/ to enable.
## Game runs fine without any audio files.

var catch_sound: AudioStream
var miss_sound: AudioStream
var push_sound: AudioStream
var game_over_sound: AudioStream
var bgm: AudioStream

var _catch_player: AudioStreamPlayer
var _miss_player: AudioStreamPlayer
var _push_player: AudioStreamPlayer
var _game_over_player: AudioStreamPlayer
var _bgm_player: AudioStreamPlayer


func _ready() -> void:
	# Try to load sounds (optional - game works without them)
	catch_sound = _load_audio("res://assets/audio/catch.wav")
	miss_sound = _load_audio("res://assets/audio/miss.wav")
	push_sound = _load_audio("res://assets/audio/push.wav")
	game_over_sound = _load_audio("res://assets/audio/game_over.wav")
	bgm = _load_audio("res://assets/audio/bgm.ogg")

	_create_players()


func _load_audio(path: String) -> AudioStream:
	if not FileAccess.file_exists(path):
		return null
	return load(path) as AudioStream


func _create_players() -> void:
	_catch_player = AudioStreamPlayer.new()
	_miss_player = AudioStreamPlayer.new()
	_push_player = AudioStreamPlayer.new()
	_game_over_player = AudioStreamPlayer.new()
	_bgm_player = AudioStreamPlayer.new()
	add_child(_catch_player)
	add_child(_miss_player)
	add_child(_push_player)
	add_child(_game_over_player)
	add_child(_bgm_player)


func play_catch() -> void:
	if catch_sound:
		_catch_player.stream = catch_sound
		_catch_player.play()


func play_miss() -> void:
	if miss_sound:
		_miss_player.stream = miss_sound
		_miss_player.play()


func play_push() -> void:
	if push_sound:
		_push_player.stream = push_sound
		_push_player.play()


func play_game_over() -> void:
	if game_over_sound:
		_game_over_player.stream = game_over_sound
		_game_over_player.play()


func play_bgm() -> void:
	if bgm:
		_bgm_player.stream = bgm
		_bgm_player.play()


func stop_bgm() -> void:
	_bgm_player.stop()
