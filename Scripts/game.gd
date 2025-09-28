extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var label = $CanvasLayer/Label
	label.text = "X" + str(Manager.lives)

func _on_win_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		$Sounds/AudioStreamPlayer2D2.play()

func _on_audio_stream_player_2d_2_finished() -> void:
	get_tree().change_scene_to_file("res://Scenes/winscreen.tscn")
