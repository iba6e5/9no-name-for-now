extends Node2D


func _on_vis_toggel_body_entered(body: Node2D) -> void:
	
	if body.is_in_group("Ball"):
		create_tween().tween_property($UnvisibleThings, "position", Vector2.ZERO, 1.5).set_trans(Tween.TRANS_CUBIC).set_ease(Tween.EASE_OUT)
		$VisToggel.queue_free()
