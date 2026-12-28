extends Node2D

@onready var platform: CharacterBody2D = $platform
@onready var anim: AnimationPlayer = $platform/anim

var plataform_is_moving:bool = false

func _ready() -> void:
	pass

func _on_body_detector_body_entered(_body: Node2D) -> void:
	if !plataform_is_moving:
		_move_platform()

func _move_platform():
	plataform_is_moving = true
	anim.play("sway")
	await get_tree().create_timer(2).timeout

	var tween_move = create_tween()

	tween_move.tween_property(platform, "global_position:y", platform.global_position.y + 128, 0.8)
	$audio_slpash.play()
	await tween_move.finished
	await get_tree().create_timer(3).timeout

	var tween_return = create_tween()
	tween_return.tween_property(platform, "global_position:y", platform.global_position.y - 128, 0.5)
	await tween_return.finished
	plataform_is_moving = false
