class_name Sortie
extends Area2D
## Passage vers une autre scène. Se déclenche quand le joueur entre dans la zone.
##
## destination      : scène à rejoindre (fichier .tscn)
## point_arrivee    : nom du Marker2D où apparaît le joueur dans cette scène
## drapeau_requis   : drapeau à posséder pour passer (vide = toujours ouvert)
## message_bloque   : réplique affichée quand le passage est fermé

@export_file("*.tscn") var destination := ""
@export var point_arrivee := "Depart"
@export var libelle := "Sortie"
@export var dialogue_bloque_id := ""
@export var drapeau_requis := ""
@export var message_bloque := "You can't leave from here yet."
@export var taille := Vector2(160, 160)


func _ready() -> void:
	var forme: CollisionShape2D = $Forme
	var rectangle := RectangleShape2D.new()
	rectangle.size = taille
	forme.shape = rectangle
	body_entered.connect(_on_body_entered)
	queue_redraw()


func _on_body_entered(corps: Node2D) -> void:
	if not corps.is_in_group("joueur"):
		return
	if drapeau_requis != "" and not GameState.a_drapeau(drapeau_requis):
		if dialogue_bloque_id != "":
			await Dialogue.jouer(dialogue_bloque_id)
		elif message_bloque != "":
			await Dialogue.dire("", message_bloque)
		return
	if destination == "":
		Dialogue.dire("", "Ce lieu reste à construire.")
		return
	GameState.point_arrivee = point_arrivee
	Transition.aller_vers(destination)


func _draw() -> void:
	var rect := Rect2(-taille / 2.0, taille)
	draw_rect(rect, Color(0.13, 0.18, 0.46, 0.18))
	draw_rect(rect, Color("222E76"), false, 3.0)
	draw_string(ThemeDB.get_project_theme().default_font, Vector2(-taille.x / 2.0, 0), libelle,
			HORIZONTAL_ALIGNMENT_CENTER, taille.x, 24, Color("222E76"))
