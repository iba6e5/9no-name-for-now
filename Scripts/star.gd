extends Area2D

@export_file("*.tscn") var NxtLvl: String

func _on_body_entered(body: Node2D) -> void:
	
	if body.is_in_group("Ball"):
		
		if NxtLvl == "":
			get_tree().reload_current_scene.call_deferred()
		else:
			get_tree().change_scene_to_file.call_deferred(NxtLvl)
