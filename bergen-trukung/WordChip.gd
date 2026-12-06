extends PanelContainer

var word_id: String = ""
var display_text: String = ""
var origin_container: Node = null

func setup(id: String, text: String, origin: Node) -> void:
	word_id = id
	display_text = text
	origin_container = origin
	$Label.text = text
	mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND


func return_chip(chip: Control) -> void:
	if is_instance_valid(chip):
		chip.queue_free()


func _get_drag_data(_at_position: Vector2) -> Variant:
	var preview := Label.new()
	preview.text = display_text
	preview.modulate = Color(1, 1, 1, 0.8)
	set_drag_preview(preview)
	
	return self
