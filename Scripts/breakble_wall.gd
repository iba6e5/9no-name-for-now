@tool
extends StaticBody2D

#I waste so much time on that and learning it because I'm stupid


@export var WallSize = Vector2(40,40)

func WallUpdate():
	$Line2D.clear_points()
	var y = -WallSize.y / 2 + 22
	var x = 8


	$Line2D.add_point(Vector2(0, -WallSize.y / 2))
	
	while y < WallSize.y / 2 - 6:
		$Line2D.add_point(Vector2(x,y))
		y += 25 
		x = -x
	$Line2D.add_point(Vector2(0, WallSize.y / 2))
	$ColorRect.size = WallSize
	$ColorRect.position = -WallSize / 2
	$CollisionShape2D.shape.size = WallSize
	
	

func _ready():
	WallUpdate()

func _physics_process(_delta: float):
	if Engine.is_editor_hint():
		WallUpdate()
