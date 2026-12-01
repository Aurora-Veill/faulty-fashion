extends Label

var cur = 0
var visGoal = 50
var countUpGoal = 0
var counterA = 0
var counterB = 0
var money = 0
var moneyUpGoal = 0
signal doneCounting
signal doneMoney
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	counterA += 1
	if counterA > counterB:
		counterA = 0
	if counterA != counterB:
		return
	counterA = 0
	if cur < countUpGoal:
		cur += 1
	if cur == countUpGoal:
		doneCounting.emit()
	if money < moneyUpGoal:
		money += 1
	if money == moneyUpGoal:
		doneMoney.emit()
	
	text = "Points Needed: "+ str(cur) + "/" + str(visGoal) + "\n$" + str(money)

func countUp(toNum : int):
	countUpGoal = cur + toNum
	counterB = 60/(countUpGoal - cur)
	
func countUpMoney(toNum : int):
	moneyUpGoal = money + toNum
	counterB = 6
