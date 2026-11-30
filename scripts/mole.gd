extends Node2D

@onready var mole: CharacterBody2D = $mole
@onready var anim: AnimationPlayer = $mole/anim

var hole_position

func _ready() -> void:
	hole_position = randi_range(1, 3)
	_mole_hole()


func _physics_process(_delta: float) -> void:
	if mole != null:
		handle_animation()
		
		if not mole.is_on_floor():
			mole.velocity += Vector2(0, 600) * _delta
		
		if mole.is_on_floor() and anim.current_animation != "ground":
			await get_tree().create_timer(3).timeout
			mole.velocity.y = -300
			hole_position = randi_range(1, 3)
			_mole_hole()
		
		mole.move_and_slide()
		
	else:
		queue_free()

func _mole_hole():
	if hole_position == 1:
		mole.position.x = -48
	if hole_position == 2:
		mole.position.x = 0
	if hole_position == 3:
		mole.position.x = 48

func handle_animation():
	if mole != null:
		if mole.is_on_floor():
			await get_tree().create_timer(0.01).timeout
			#if mole != null:
				#anim.play("ground")
				#mole.remove_from_group("animals")
		elif mole.velocity.y < 0:
			anim.play("attack")
			mole.is_in_group("animals")
		elif mole.velocity.y > 0:
			anim.play("fall")
