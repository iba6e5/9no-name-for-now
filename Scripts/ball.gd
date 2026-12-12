extends CharacterBody2D


var pos = Vector2.ZERO
var radius = 16
var fric = 200
var gravity = 1400
var ValBounce = 0.56

var draging = false
var MaxPower = 700
var ScalePower = 5
var Power11 = false
var Shot11 = false

@onready var AimLine: Line2D = $AimLine

var CursorPos = Vector2(640,360)
var DragingOffest = Vector2.ZERO


var LeftShots: int = 0

@export var MainZoom = Vector2(1.0,1.0)

func  _draw():
	draw_circle(pos,radius,Color("d2d2d2"))
	
	if Power11 == true:
		draw_arc(pos, radius + 6, 0, TAU, 24, Color("d2d2d2"), 5.0)

func _input(event: InputEvent) -> void:
	
	if event.is_action_pressed("LC"):
		if LeftShots > 0:
			draging = true 
			DragingOffest = Vector2.ZERO
		
			
		
		if Input.mouse_mode != Input.MOUSE_MODE_CAPTURED:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
	elif event.is_action_released("LC") and draging == true:
		draging = false 
		
		AimLine.clear_points()
		$Cursor/CursorUI.BackAnimation()
		var pull: Vector2 = -DragingOffest * ScalePower
		
		if pull.length() > 10:
			velocity = pull.limit_length(MaxPower)
			
			get_tree().call_group("WeirdWall" , "toggle")
			
			if Power11 == true and velocity.length() >= 875:
				Shot11 = true
				PowerOff()
			
			else:
				Shot11 = false
				queue_redraw()
			LeftShots -= 1
			
			Engine.time_scale = 1.0
	
	if event.is_action_pressed("Restart"):
		get_tree().reload_current_scene()
	
	if event.is_action_pressed("Pause"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	
	if event is InputEventMouseMotion:
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			if draging == true:
				DragingOffest += event.relative
			if draging == false:
				CursorPos += event.relative
				CursorPos.x = clamp(CursorPos.x , 0 , 1280)
				CursorPos.y = clamp(CursorPos.y , 0 , 720)
func _physics_process(delta: float) -> void:
	
	velocity.y += gravity * delta
	
	var collision = move_and_collide(velocity * delta)
	
	$Cursor/CursorUI.MainMousePos = CursorPos
	
	if collision:
		var BodyHit: Node2D = collision.get_collider()
		var normal = collision.get_normal()
		
		if BodyHit.is_in_group("BreakbleWall") and Shot11 == true:
			BodyHit.queue_free()
			PowerOff()
			Shot11 = false
			queue_redraw()
			
		if normal.y < -0.5 and velocity.y <= 50:
			var FloorVel = collision.get_collider_velocity()
			
			velocity.y = 0
			velocity.x = move_toward(velocity.x, 0 , fric * delta)
			move_and_collide(collision.get_remainder().slide(normal))
			
			if velocity == Vector2.ZERO:
				LeftShots = 2
				Shot11 = false
				queue_redraw()
				
			move_and_collide(Vector2(FloorVel.x , 0) * delta)
			
				
		
		
		else:
			velocity = velocity.bounce(normal) * ValBounce
	
	var cam = get_viewport().get_camera_2d()
	
	if draging == true:
		var pull = -DragingOffest * ScalePower
		var aim = pull.limit_length(MaxPower)
		var SimPos = Vector2.ZERO
		var SimVel = aim
		var step = 0.02
		
		
		AimLine.clear_points()
		
		if Power11 == true and aim.length() >= 875:
			AimLine.position = Vector2(randf_range(-3,3), randf_range(-3,3))
			$AimLine.width = 10
			cam.offset = Vector2(randf_range(-2 , 2), randf_range(-2 , 2))
			cam.zoom = cam.zoom.lerp(MainZoom * 1.04, 5 * delta)
			Engine.time_scale = 0.3
		else:
			AimLine.position = Vector2.ZERO
			AimLine.width = 8
			cam.offset = Vector2.ZERO
			cam.zoom = cam.zoom.lerp(MainZoom, 8 * delta )
			Engine.time_scale = 1.0
			
		for i in range(15):
			AimLine.add_point(SimPos)
			SimVel.y += gravity * step
			SimPos += SimVel * step
		
		if $Cursor/CursorUI.SnapTween != null:
			$Cursor/CursorUI.SnapTween.kill()
		
		$Cursor/CursorUI.ShowBand = true
		$Cursor/CursorUI.SecMousePos = CursorPos + DragingOffest.limit_length(MaxPower / ScalePower)
	
	else:
		cam.offset = Vector2.ZERO
		cam.zoom = cam.zoom.lerp(MainZoom, 8 * delta )
		
		Engine.time_scale = 1.0
	
	if LeftShots <= 0:
			modulate.a = 0.7
			$Cursor/CursorUI.modulate.a = 0.7
	else:
		modulate.a = 1.0
		$Cursor/CursorUI.modulate.a = 1.0



func PowerActive():
	Power11 = true
	MaxPower = 1000
	
	queue_redraw()

func PowerOff():
	Power11 = false
	MaxPower = 700
	
	queue_redraw()

func _ready():
	Engine.time_scale = 1.0
