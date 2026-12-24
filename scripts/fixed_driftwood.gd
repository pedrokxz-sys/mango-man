extends Node2D

@onready var platform: CharacterBody2D = $platform
@onready var anim: AnimationPlayer = $platform/anim

func _ready() -> void:
	pass

func _on_body_detector_body_entered(_body: Node2D) -> void:
	_move_platform()

func _move_platform():
	anim.play("sway")
	await get_tree().create_timer(2).timeout

	var tween_move = create_tween()

	tween_move.tween_property(platform, "global_position:y", platform.global_position.y + 128, 0.8)
	$audio_slpash.play()
	await tween_move.finished
	await get_tree().create_timer(3).timeout

	var tween_return = create_tween()
	tween_return.tween_property(platform, "global_position:y", platform.global_position.y - 128, 0.5)
