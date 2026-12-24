
extends Node2D

@onready var mole: CharacterBody2D = $mole
@onready var anim: AnimationPlayer = $mole/anim

var hole_position: int
var is_digging :bool= false


func _ready() -> void:
	hole_position = randi_range(1, 3)
	_mole_hole()


func _physics_process(delta: float) -> void:
	if mole == null:
		queue_free()
		return

	if not mole.is_on_floor():
		mole.velocity.y += 500 * delta

	mole.move_and_slide()

	if mole.is_on_floor() and not is_digging:
		mole_cycle()

	handle_animation()


func mole_cycle() -> void:
	is_digging = true

	anim.play("digging")
	await get_tree().create_timer(0.3).timeout

	anim.play("ground")
	mole.remove_from_group("animals")

	if not is_instance_valid(mole):
		return

	await get_tree().create_timer(2).timeout

	hole_position = randi_range(1, 3)
	_mole_hole()

	mole.velocity.y = -250
	mole.add_to_group("animals")

	is_digging = false


func _mole_hole() -> void:
	if hole_position == 1:
		mole.position.x = -48
	elif hole_position == 2:
		mole.position.x = 0
	elif hole_position == 3:
		mole.position.x = 48


func handle_animation() -> void:
	if is_digging:
		return

	if mole.velocity.y < 0:
		if anim.current_animation != "attack":
			anim.play("attack")

	elif mole.velocity.y > 0:
		if anim.current_animation != "fall":
			anim.play("fall")
