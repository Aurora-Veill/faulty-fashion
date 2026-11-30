extends Node

var clothingOn : Dictionary[String, clothingBase] = {"hat" : null, "top" : null, "bottoms" : null, "shoes" : null, "accessory" : null}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func set_clothing(Clothing : Dictionary[String, clothingBase]):
	clothingOn = Clothing

func get_clothing() -> Dictionary[String, clothingBase]:
	return clothingOn
