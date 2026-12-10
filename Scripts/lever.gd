extends Area2D

signal activated

var ThereIsBall = false
var presses = 0.0
var done = false
var DegreesAmount = 4.1

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Ball") and done == false:
		ThereIsBall = true
		$"[E]".visible = true
	


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("Ball") and done == false:
		ThereIsBall = false
		$"[E]".visible = false
		$ProgressBar.visible = false

func _input(event: InputEvent):
	if ThereIsBall == true and done == false and event.is_action_pressed("Interact"):
		presses += 1.4
		$"[E]".visible = false
		$ProgressBar.visible = true
		
		if presses >= 11:
			done = true 
			activated.emit()
			#print("11")
			$ProgressBar.visible = false
			$stick.rotation_degrees = -45

func _physics_process(delta: float):
	if done == false:
		presses = move_toward(presses ,0.0 , DegreesAmount * delta)
		$ProgressBar.value = presses
		$stick.rotation_degrees = 45.0 - (presses / 11.0) * 90.0
		pass

func _ready() -> void:
	if scale.x < 0:
		$"[E]".scale.x = -1
