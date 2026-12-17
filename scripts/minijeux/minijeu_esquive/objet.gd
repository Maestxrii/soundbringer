extends Area2D
# OBJET — se déplace en ligne droite et prévient quand il touche le joueur.
# Utilisé pour les obstacles et les bonus.

signal contact(objet)

## Vitesse de déplacement, en pixels par seconde.
@export var vitesse := 300.0
## Direction du déplacement : (0, 1) vers le bas, (-1, 0) vers la gauche.
@export var direction := Vector2.DOWN


func _ready():
	area_entered.connect(_on_contact)
	body_entered.connect(_on_contact)


func _process(delta):
	position += direction * vitesse * delta
	# Sorti de l'écran : on le supprime.
	if position.y > 800 or position.x < -100:
		queue_free()


func _on_contact(autre):
	if autre.is_in_group("joueur"):
		contact.emit(self)
