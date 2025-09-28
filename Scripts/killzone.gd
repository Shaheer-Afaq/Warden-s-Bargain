extends Area2D

@onready var player = get_node("/root/Game/Player")  # adjust path

func _on_body_entered(body: Node2D) -> void:
	player.die()
