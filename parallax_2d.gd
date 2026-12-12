extends Parallax2D
var backgroundspeed: Vector2 = Vector2(-60.0, 0.0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	repeat_size = Vector2(1550, 0)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	scroll_offset += backgroundspeed * delta
