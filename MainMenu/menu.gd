extends Control

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file("res://main.tscn")  # змінити на свою сцену
	
func _on_skin_pressed() -> void:
	$SkinsContainer.visible = true
	$MainOptionsContainer.visible = false
	
	if GameSettings.skin_name == "male":
		$SkinsContainer/SkinChange/femalePreview.play("female_idle")
		$SkinsContainer/SkinChange/malePreview.play("male_preview")	
	else:
		$SkinsContainer/SkinChange/femalePreview.play("female_preview")
		$SkinsContainer/SkinChange/malePreview.play("male_idle")
	
func _on_back_pressed() -> void:
	$SkinsContainer.visible = false
	$MainOptionsContainer.visible = true
	
@onready var male : AnimatedSprite2D = $SkinsContainer/SkinChange/malePreview
@onready var female : AnimatedSprite2D = $SkinsContainer/SkinChange/femalePreview

func _on_malebutton_pressed():
	male.play("male_preview")
	female.play("female_idle")
	GameSettings.skin_name = "male"

func _on_femalebutton_pressed():
	male.play("male_idle")
	female.play("female_preview")
	GameSettings.skin_name = "female"
	
func _ready():
	$"Menu-map".play("default")  # або інша назва твоєї анімації
	$SkinsContainer.visible = false
