extends HFlowContainer

@export var auto_sort_alphabetically: bool = false

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	return data is Control and data.has_method("setup")

func _drop_data(at_position: Vector2, data: Variant) -> void:
	var dragged_chip: Control = data
	var chip: Control
	
	# If dragged from the WordBank, create a copy so the original stays in the bank!
	if dragged_chip.get_parent() != self:
		chip = dragged_chip.duplicate()
		add_child(chip)
		chip.setup(dragged_chip.word_id, dragged_chip.display_text, dragged_chip.origin_container)
	else:
		# Already in the drop zone: just reorder it
		chip = dragged_chip
	
	if auto_sort_alphabetically:
		var children := get_children()
		children.sort_custom(func(a: Node, b: Node) -> bool:
			return a.display_text.naturalnocasecmp_to(b.display_text) < 0
		)
		for i in range(children.size()):
			move_child(children[i], i)
	else:
		var target_index := get_child_count() - 1
		for i in range(get_child_count()):
			var child := get_child(i)
			if child != chip and at_position.x < child.position.x + (child.size.x * 0.5):
				target_index = i
				break
		move_child(chip, target_index)
