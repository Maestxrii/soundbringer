
class_name Interactif
extends Area2D

signal active

@export var libelle := "Borne"

var proche := false

@onready var invite_animation: AnimatedSprite2D = $InviteAnimation


func _ready() -> void:
	invite_animation.visible = false
	invite_animation.play("default")


func interagir() -> void:
	active.emit()


func set_proche(valeur: bool) -> void:
	proche = valeur
	if proche:
		invite_animation.visible = true
		invite_animation.play("default")
	else:
		invite_animation.visible = false
		invite_animation.stop()
		queue_redraw()


func _draw() -> void:
	draw_rect(Rect2(-22, -22, 44, 44), Color("F5B700"))
	draw_rect(Rect2(-22, -22, 44, 44), Color("222E76"), false, 3.0)

	_dessiner_texte(libelle, Vector2(0, -42))


func _dessiner_texte(texte: String, position_texte: Vector2) -> void:
	draw_string(
		ThemeDB.get_project_theme().default_font,
		position_texte - Vector2(60, 0),
		texte,
		HORIZONTAL_ALIGNMENT_CENTER,
		120,
		18,
		Color("222E76")
	)
