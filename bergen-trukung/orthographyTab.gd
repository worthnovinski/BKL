extends NinePatchRect


func _ready() -> void:
	hide()

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("Orthography"):
		visible = !visible
