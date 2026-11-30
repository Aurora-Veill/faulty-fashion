extends Node2D
class_name clothingBase

@export var clothingName : String = "Fedora"
@export var clothingType : String = "Accessory"
@export var pointVal : int = 0
@export var tags : Array[String] = []
@export var startingPos : Vector2 = Vector2(0,0)
@export var onBodyPos : Vector2 = Vector2(0,0)
var onBody = false
var inFocus = false
@onready var explainer = $Explainer
signal clicked(clothing : clothingBase)



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	explainer.text = clothingName + ":\nType: " + clothingType + "\nPoints: " + str(pointVal) + "\nTags: " + str(tags)
	#explainer.scale = Vector2(1,1) / scale 
	explainer.top_level = true
	position = startingPos


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (!explainer):
		return
	explainer.visible = inFocus
	if (get_viewport().get_mouse_position().y + explainer.size.y > 630):
		explainer.global_position = get_viewport().get_mouse_position() - Vector2(0, explainer.size.y) 
	else:
		explainer.global_position = get_viewport().get_mouse_position() + Vector2(0, 30)



func _on_button_pressed() -> void:
	clicked.emit(self)


func _on_explainer_focus_entered() -> void:
	inFocus = true


func _on_explainer_focus_exited() -> void:
	inFocus = false
