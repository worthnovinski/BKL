class_name WordBankPanel
extends PanelContainer

@export var word_chip_scene: PackedScene
@onready var known_zone: HFlowContainer = %KnownBankZone
@onready var unknown_zone: HFlowContainer = %UnknownBankZone

func populate(known_words: Dictionary, unknown_words: Dictionary) -> void:
	clear_all()
	_populate_zone(known_zone, known_words)
	_populate_zone(unknown_zone, unknown_words)

func _populate_zone(zone: HFlowContainer, words: Dictionary) -> void:
	# 1. Extract keys and sort alphabetically by display text (case-insensitive)
	var sorted_ids := words.keys()
	sorted_ids.sort_custom(func(a: String, b: String) -> bool:
		return str(words[a]).naturalnocasecmp_to(str(words[b])) < 0
	)
	
	# 2. Instantiate in sorted order
	for word_id in sorted_ids:
		var chip := word_chip_scene.instantiate()
		zone.add_child(chip)
		chip.setup(word_id, words[word_id], zone)

func return_chip(chip: Control) -> void:
	if chip.get_parent():
		chip.get_parent().remove_child(chip)
	
	# Return the chip to whichever zone originally owned it
	var target_zone: HFlowContainer = chip.origin_container if chip.origin_container else known_zone
	target_zone.add_child(chip)
	sort_zone(target_zone)

func sort_zone(zone: HFlowContainer) -> void:
	var children := zone.get_children()
	children.sort_custom(func(a: Node, b: Node) -> bool:
		return a.display_text.naturalnocasecmp_to(b.display_text) < 0
	)
	for i in range(children.size()):
		zone.move_child(children[i], i)

func clear_all() -> void:
	for child in known_zone.get_children():
		child.queue_free()
	for child in unknown_zone.get_children():
		child.queue_free()
