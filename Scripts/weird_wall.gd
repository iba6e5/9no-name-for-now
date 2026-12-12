@tool
extends StaticBody2D

@export var WallSize = Vector2(40,40)
@export var solid = true

var WallTween: Tween


func WallUpdate():
	$Visuals/ColorRect.size = WallSize
	$Visuals/ColorRect.position = -WallSize / 2
	
	$CollisionShape2D.shape.size = WallSize
	$CollisionShape2D.set_deferred("disabled" , not solid)
	


func toggle():
	solid = not solid
	
	if WallTween != null:
		WallTween.kill()
		
	
	if solid == true:
		WallTween = create_tween() 
		WallTween.set_parallel(true)
		
		WallTween.tween_property($Visuals , "scale" , Vector2(1,1), 0.8).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		WallTween.tween_property($Visuals , "modulate:a" , 1.0 , 0.8).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	
	elif solid == false:
		WallTween = create_tween()
		WallTween.set_parallel(true)
		
		WallTween.tween_property($Visuals , "scale" , Vector2(0.8 , 0.8) , 0.8).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
		WallTween.tween_property($Visuals , "modulate:a" , 0.5 , 0.8).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	
	
	WallUpdate()

func _ready():
	WallUpdate()
	VisbleTween()

func _physics_process(_delta: float):
	if Engine.is_editor_hint():
		WallUpdate()
		VisbleTween()

func VisbleTween():
	if solid == true:
		$Visuals.scale = Vector2(1,1)
		$Visuals.modulate.a = 1.0
	
	elif solid == false:
		$Visuals.scale = Vector2(0.8 , 0.8)
		$Visuals.modulate.a = 0.5
