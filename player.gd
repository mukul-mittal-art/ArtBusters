extends CharacterBody2D


var SPEED = 800.0
const JUMP_VELOCITY = -450.0
var squeeze = Vector2(0.18, 0.06)
var normalsize = Vector2(0.117, 0.117)
var squeezecol = Vector2(1,0.32)
var normalsizecol = Vector2(1,1)
@onready  var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready  var collision: CollisionShape2D = $CollisionShape2D

func _physics_process(delta: float) -> void:
	SPEED += 0.25
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
		
	#controls 
	var leftpress := Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
	var rightpress := Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT)
	var middlepress := Input.is_mouse_button_pressed(MOUSE_BUTTON_MIDDLE)
	
	# Handle jump.
	if leftpress and is_on_floor():
		velocity.y = JUMP_VELOCITY
		
	if middlepress:
		velocity.x = SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		
	move_and_slide()
		
	var scaling = squeeze if rightpress else normalsize
	var scalingcol = squeezecol if rightpress else normalsizecol
	if sprite: 
		sprite.scale = scaling
	if collision:
		collision.scale = scalingcol
