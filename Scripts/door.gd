extends StaticBody2D

var popup_opened: bool = false
var unlocked: bool = false
@export var ID: int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$popup.visible = false
	popup_opened = false
	if ID in Manager.unlocked_doors:
		unlock()
	else:
		unlocked = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if popup_opened:
		if Input.is_action_just_pressed("one"):
			Manager.lives -= 1
			unlock()
		if Input.is_action_just_pressed("two"):
			Manager.speed *= 0.85
			unlock()
		if Input.is_action_just_pressed("three"):
			Manager.jump_velocity *= 0.8
			unlock()
			

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and not unlocked:
		$popup.visible = true
		popup_opened = true

func _on_area_2d_body_exited(body: Node2D) -> void:
	$popup.visible = false
	popup_opened = false
	
func unlock():
	if popup_opened:
		$AudioStreamPlayer2D.play(0)
	unlocked = true
	popup_opened = false
	$popup.visible = false
	$AnimatedSprite2D.frame = 1
	$CollisionShape2D.disabled = true
	Manager.unlocked_doors.append(ID)
