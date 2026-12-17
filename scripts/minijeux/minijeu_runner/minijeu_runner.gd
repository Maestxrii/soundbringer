extends Minijeu
# MAIN — commun aux quatre genres.
# Il tient le score, les vies, le temps et la fin de partie.
# Les règles propres à votre genre sont dans regles.gd.

## Durée d'une partie, en secondes.
@export var duree_partie := 60.0
## Nombre de vies au départ.
@export var vies_depart := 3

var score := 0
var vies := 0
var _partie_terminee := false


func _ready() -> void:
	vies = vies_depart
	$Chrono.timeout.connect(fin_partie)
	$Chrono.start(duree_partie)
	maj_hud()


func _process(_delta: float) -> void:
	if _partie_terminee:
		return
	$HUD/Temps.text = str(ceili($Chrono.time_left))


# Appelée par regles.gd quand le joueur réussit.
func gagner(points: int, pos: Vector2) -> void:
	if _partie_terminee:
		return
	score += points
	maj_hud()
	retour_succes(pos)


# Appelée par regles.gd quand le joueur échoue.
func perdre_vie(pos: Vector2) -> void:
	if _partie_terminee:
		return
	vies -= 1
	maj_hud()
	retour_echec(pos)
	if vies <= 0:
		_terminer_partie(false)


func fin_partie() -> void:
	_terminer_partie(vies > 0)


func _terminer_partie(reussi: bool) -> void:
	if _partie_terminee:
		return
	_partie_terminee = true
	$Chrono.stop()
	$Regles/Apparition.stop()
	$Joueur.set_physics_process(false)
	for element in $Elements.get_children():
		element.queue_free()
	terminer(reussi, score)


func maj_hud() -> void:
	$HUD/Score.text = "Score : " + str(score)
	$HUD/Vies.text = "Vies : " + str(vies)


# ===== SÉANCE 7 — RETOURS AU JOUEUR =====
# Ajoutez ici vos sons, Tweens, « +1 » et secousses (voir séance 4).
# pos = position de l'événement à l'écran.

func retour_succes(_pos: Vector2) -> void:
	pass


func retour_echec(_pos: Vector2) -> void:
	pass
