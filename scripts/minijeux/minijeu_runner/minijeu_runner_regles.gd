extends Node
# RÈGLES — RUNNER UNE TOUCHE
# Sauter par-dessus les obstacles, attraper les bonus en l'air.
# Obstacle touché : une vie en moins. Bonus touché : +1 point.

@export var obstacle: PackedScene
@export var bonus: PackedScene
## Part des bonus parmi les objets (0 à 1).
@export var part_bonus := 0.3
## Délai entre deux apparitions : au départ, puis au minimum.
@export var delai_depart := 1.5
@export var delai_min := 0.9
## Vitesse de défilement au départ, puis gain à chaque apparition.
@export var vitesse_depart := 340.0
@export var gain_vitesse := 4.0
## Hauteur du sol et hauteur des bonus (en pixels depuis le haut).
@export var hauteur_sol := 680.0
@export var hauteur_bonus := 530.0

@onready var main = get_parent()
var vitesse := 0.0


func _ready():
	vitesse = vitesse_depart
	$Apparition.wait_time = delai_depart
	$Apparition.timeout.connect(faire_apparaitre)
	$Apparition.start()


func faire_apparaitre():
	var est_bonus = randf() < part_bonus
	var e = (bonus if est_bonus else obstacle).instantiate()
	var y = hauteur_bonus if est_bonus else hauteur_sol - 65
	e.position = Vector2(1300, y)
	e.direction = Vector2.LEFT
	e.vitesse = vitesse
	e.contact.connect(_on_contact.bind(est_bonus))
	main.get_node("Elements").add_child(e)
	# La difficulté augmente peu à peu.
	vitesse += gain_vitesse
	$Apparition.wait_time = max(delai_min, $Apparition.wait_time - 0.03)


func _on_contact(e, est_bonus):
	if est_bonus:
		main.gagner(1, e.position)
	else:
		main.perdre_vie(e.position)
	e.queue_free()
