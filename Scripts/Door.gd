@tool
extends AnimatableBody2D

@export var DoorSize = Vector2(20,20)
@export var MovingOffist = Vector2(0,120)
@export var MovingTime = 1.0

var opening = false 

func DoorUpdate():
	$ColorRect.size = DoorSize
	$ColorRect.position = -DoorSize / 2
	
	$ColorRect2.size = DoorSize - Vector2(10,10)
	$ColorRect2.position = -$ColorRect2.size / 2
	
	$CollisionShape2D.shape.size = DoorSize

func open():
	if opening == false:
		opening = true
		
		create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS).tween_property(self, "position", position + MovingOffist, MovingTime)

func  _ready() -> void:
	DoorUpdate()

func _physics_process(delta: float):
	if Engine.is_editor_hint():
		DoorUpdate()
