extends CharacterBody2D

@export var speed: float = 140.0

func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * speed
	
	var blend_position := Vector2.ZERO
	blend_position = blend_position.lerp(direction, _delta * 8.0)
	
	# Nur ausführen, wenn ein AnimationTree vorhanden ist und "Idle" als BlendSpace2D existiert:
	if has_node("AnimationTree"):
		$AnimationTree.set("parameters/Idle/blend_position", direction.normalized())
	
	move_and_slide()
