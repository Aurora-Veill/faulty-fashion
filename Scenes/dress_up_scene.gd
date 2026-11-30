extends Node2D


var explainerOn = false
var clothingOn : Dictionary[String, clothingBase] = {"Hat" : null, "Top" : null, "Bottoms" : null, "Shoes" : null, "Accessory" : null}
var scene = 0
@export var clothes : Array[clothingBase]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$"Dress-up/Mood Explainer".position = get_viewport().get_mouse_position() + Vector2(0, 30)
	$"Dress-up/Mood Explainer".visible = explainerOn

func clothing_item_clicked(clothing : clothingBase):
#	returns if outside of the dressing up scene
	if (!scene == 0):
		return
	if (clothing.onBody):
		clothing.position = clothing.startingPos
		clothing.onBody = false
		clothingOn[clothing.clothingType] = null
		return
	if (clothingOn[clothing.clothingType]):
		clothingOn[clothing.clothingType].onBody = false
		clothingOn[clothing.clothingType].position = clothingOn[clothing.clothingType].startingPos
	clothing.position = clothing.onBodyPos
	clothingOn[clothing.clothingType] = clothing
	clothing.onBody = true
	
func start_runway():
	scene = 1
	for i in $"Dress-up".get_children():
		i.visible = false
	for i in clothes:
		i.visible = i.onBody


func _on_label_mouse_entered() -> void:
	explainerOn = true


func _on_mood_label_mouse_exited() -> void:
	explainerOn = false
