extends Node2D


var explainerOn = false
var clothingOn : Dictionary[String, clothingBase] = {"Hat" : null, "Top" : null, "Bottoms" : null, "Shoes" : null, "Accessory" : null}
var scene = 0
@onready var timer : Timer = $Timer
@export var clothes : Array[clothingBase]
var scoreTime = 0
var top = preload("res://Clothing Objs/top_hat.tscn")
var ttop = preload("res://Clothing Objs/orange_tank_top.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (get_viewport().get_mouse_position().y + $"Dress-up/Mood Explainer".size.y > 630):
		$"Dress-up/Mood Explainer".global_position = get_viewport().get_mouse_position() - Vector2(0, $"Dress-up/Mood Explainer".size.y) 
	else:
		$"Dress-up/Mood Explainer".global_position = get_viewport().get_mouse_position() + Vector2(0, 30)
	$"Dress-up/Mood Explainer".visible = explainerOn

func clothing_item_clicked(clothing : clothingBase):
#	returns if outside of the dressing up scene
	if (!scene == 0):
		return
	$AudioStreamPlayer3.play()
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
	$"Dress-up/Dress-Up Buttons/MarginContainer2".visible = false
	$"Dress-up/Dress-Up Buttons/MarginContainer/Button".visible = false
	for i in clothes:
		i.visible = i.onBody
	for i in $Scoring.get_children():
		i.visible = true
	timer.start(2)


func _on_label_mouse_entered() -> void:
	explainerOn = true


func _on_mood_label_mouse_exited() -> void:
	explainerOn = false


func _on_timer_timeout() -> void:
	$"Scoring/Score Show Label".add_theme_font_size_override("font_size", 16)
	for i in clothingOn:
		$AudioStreamPlayer.pitch_scale = 1 + ((scoreTime) * 0.125)
		$AudioStreamPlayer.play()
		$"Scoring/Score Show Label".position = clothingOn[i].onBodyPos + Vector2(100, 0)
		var scoreTemp = clothingOn[i].pointVal
		if "Formal" in clothingOn[i].tags:
			scoreTemp *= 2
		$"Scoring/Score Show Label".text = clothingOn[i].name + ": +" + str(scoreTemp)
		$Label.countUp(scoreTemp)
		await $Label.doneCounting
		scoreTime += 1
	$"Scoring/Score Show Label".add_theme_font_size_override("font_size", 32)
	$"Scoring/Score Show Label".horizontal_alignment = HorizontalAlignment.HORIZONTAL_ALIGNMENT_CENTER
	var text = "You Win!\nRound Win Money: $5\nOverflow Money (1 per 10 extra points): $" + str(floor($Label.cur - $Label.visGoal) / 10)
	$"Scoring/Score Show Label".text = text
	$"Scoring/Score Show Label".position = Vector2(1152/2 - $"Scoring/Score Show Label".size.x, 85)
	$AudioStreamPlayer.pitch_scale = 2
	$AudioStreamPlayer.play()
	$"Dress-up/Dress-Up Buttons/MarginContainer/Cashout Button".visible = true


func _on_cashout_button_pressed() -> void:
	$AudioStreamPlayer2.play()
	$Label.countUpMoney(5 + floor($Label.cur - $Label.visGoal) / 10)
	$"Dress-up/Dress-Up Buttons/MarginContainer/Cashout Button".visible = false
	await $Label.doneMoney
	for i in clothes:
		i.visible = false
	for i in $Scoring.get_children():
		i.visible = false
	$"Dress-up/Dress-Up Buttons/MarginContainer/Button2".visible = true
	$Shop/VBoxContainer.visible = true
	


func _on_button_2_pressed() -> void:
	$"Dress-up/Dress-Up Buttons/MarginContainer/Button2".visible = false
	$Shop/VBoxContainer.visible = false
	$"Dress-up/Dress-Up Buttons/MarginContainer/Button".visible = true
	$"Dress-up/Dress-Up Buttons/MarginContainer2/Mood Label".text = "Crowd Mood:\nHot Girl Summer"
	$"Dress-up/Mood Explainer".text = "Hot Girl Summer:\nA full summer\noutfit is worth\n10x points!"
	$"Dress-up/Dress-Up Buttons/MarginContainer2".visible = true
	var topHat : clothingBase = top.instantiate()
	$".".add_child(topHat)
	var tank : clothingBase = ttop.instantiate()
	$".".add_child(tank)
	for i in clothes:
		i.onBody = false
		i.position = i.startingPos
		i.visible = true
	scene = 0
