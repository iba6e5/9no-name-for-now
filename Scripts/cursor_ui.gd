extends Node2D

#Lets wast some time because I'm stuped!

var MainMousePos = Vector2.ZERO
var SecMousePos = Vector2.ZERO
var ShowBand = false
var SnapTween: Tween

func _draw():
	if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		draw_circle(MainMousePos , 9 , Color("d2d2d2"))
		
		if ShowBand == true:
			draw_arc(SecMousePos, 6.0 , 0 , TAU, 24, Color("d2d2d2"), 4.0)

func _physics_process(_delta: float):
	$DragingLine.clear_points()
	
	if ShowBand == true and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		$DragingLine.add_point(MainMousePos)
		$DragingLine.add_point(SecMousePos)
		
	
	queue_redraw()

func BackAnimation():
	if SnapTween != null:
		SnapTween.kill()
	SnapTween = create_tween()
	SnapTween.tween_property(self, "SecMousePos", MainMousePos , 0.2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	SnapTween.tween_callback(HideBand)

func HideBand():
	ShowBand = false
	
