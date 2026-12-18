extends Interactif

@export var dialogue_id := ""
@export var nom_objet := ""


func _ready() -> void:
	super._ready()
	if GameState.a_objet(nom_objet):
		queue_free()
		return
	active.connect(_on_active)


func _draw() -> void:
	var cristal := PackedVector2Array([
		Vector2(0, -25),
		Vector2(20, -8),
		Vector2(12, 18),
		Vector2(-12, 18),
		Vector2(-20, -8),
	])
	draw_colored_polygon(cristal, Color("76B729"))
	for i in cristal.size():
		draw_line(cristal[i], cristal[(i + 1) % cristal.size()], Color("222E76"), 3.0)
	draw_line(Vector2(0, -25), Vector2(0, 18), Color("222E76"), 2.0)
	_dessiner_texte(libelle, Vector2(0, -42))


func _on_active() -> void:
	if dialogue_id == "":
		push_warning("Aucun dialogue défini pour l'objet : " + name)
		return
	await Dialogue.jouer(dialogue_id)
	if GameState.a_objet(nom_objet):
		queue_free()
