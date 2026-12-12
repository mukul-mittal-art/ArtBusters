extends Area2D

@onready var Sprite: CharacterBody2D = $CharacterBody2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(spritetouch)
	
func spritetouch(body: CharacterBody2D) -> void:
	if body is CharacterBody2D:
		get_tree().reload_current_scene()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
