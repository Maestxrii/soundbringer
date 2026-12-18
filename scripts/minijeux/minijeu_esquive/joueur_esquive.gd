extends Joueur


func _physics_process(_delta: float) -> void:
	if Dialogue.actif or Transition.occupe:
		velocity = Vector2.ZERO
	else:
		velocity = Vector2(0.0, Input.get_axis("haut", "bas") * vitesse)
	_update_animation()
	move_and_slide()
	position.y = clampf(position.y, 100.0, 680.0)
