extends Joueur
# JOUEUR — reste sur place et saute (flèche haut ou Espace).
# Le décor et les objets défilent vers la gauche.

## Vitesse verticale au moment du saut.
@export var force_saut := 620.0
## Gravité, en pixels par seconde au carré.
@export var gravite := 1600.0


func _ready() -> void:
	super._ready()
	motion_mode = CharacterBody2D.MOTION_MODE_GROUNDED


func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravite * delta
	var saut = Input.is_action_just_pressed("ui_up") or Input.is_action_just_pressed("ui_accept")
	if is_on_floor() and saut:
		velocity.y = -force_saut
	sprite.flip_h = false
	sprite.play("walk")
	move_and_slide()
