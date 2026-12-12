@tool
extends AnimatableBody2D

@export var DoorSize = Vector2(20,20)
@export var MovingOffist = Vector2(0,120)
@export var MovingTime = 1.0

var opening = false 
var StartPos: Vector2


func DoorUpdate():
	$ColorRect.size = DoorSize
	$ColorRect.position = -DoorSize / 2
	
	$ColorRect2.size = DoorSize - Vector2(10,10)
	$ColorRect2.position = -$ColorRect2.size / 2
	
	$CollisionShape2D.shape.size = DoorSize

func open():
	if opening == false:
		opening = true
		
		create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS).tween_property(self, "position", StartPos + MovingOffist, MovingTime)

func close():
	if opening == true:
		opening = false
		
		create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS).tween_property(self, "position", StartPos, MovingTime)

func  _ready() -> void:
	DoorUpdate()
	
	StartPos = position

func _physics_process(delta: float):
	if Engine.is_editor_hint():
		DoorUpdate()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("Ball"):
		create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS).tween_property(self, "position", Vector2(-1400,352), 10)
		
		$"../../Area2D".queue_free()
