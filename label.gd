extends Label

var number:int = 0
var speed:float= 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	number +=1
	if speed < 11:
		speed +=1 * delta
	else:
		speed=11

	text= "SCORE = " +str(number) + "\nSPEED = " + str(speed)
