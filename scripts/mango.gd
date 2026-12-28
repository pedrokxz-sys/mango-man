extends Area2D

@onready var anim: AnimatedSprite2D = $anim
@export var item:String = ""

func _on_body_entered(body: Node2D) -> void:
	if body.name == "player":
		anim.play("collect")
		await  $collision.call_deferred("queue_free")
		if item == "mango":
			Globals.mangos += 1
		if item == "candy":
			Globals.candys += 1

func _on_anim_animation_finished() -> void:
	queue_free()
