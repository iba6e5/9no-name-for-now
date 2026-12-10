extends Node2D


var TheDiamondFalls = false



func _on_area_2d_body_entered(body: Node2D):
	if body.is_in_group("Ball"):
		TheDiamondFalls = true
		$Area2D.queue_free()
		create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS).tween_property($Diamond, "position", Vector2(-311, 115), 0.5).set_trans(Tween.TRANS_EXPO).set_ease(Tween.EASE_OUT)


func _on_area_2d_2_body_entered(body: Node2D):
	if body.is_in_group("Ball") and TheDiamondFalls == true:
		create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS).tween_property($Walls/Wall2, "position", Vector2(0, -50), 0.5)
		$Area2D2.queue_free()
	
