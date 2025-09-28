extends Area2D
@export var ID: int

var collected: bool = false

func _ready() -> void:
	modulate = "ffffff"
	if ID in Manager.checkpoints:
		modulate = "00ff69"
		collected = true
		
func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and not collected:
		collected = true
		Manager.checkpoints.append(ID)
		modulate = "00ff69"
		$sound.play()
		Manager.last_checkpoint = position
		
