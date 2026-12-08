class_name WordBankPanel
extends NinePatchRect

@export var word_chip_scene: PackedScene
@export var search_bar: LineEdit
@export var word_column_width: float = 120.0

@onready var known_zone: HFlowContainer = %KnownBankZone
@onready var unknown_zone: HFlowContainer = %UnknownBankZone
@onready var all_zone: HFlowContainer = get_node_or_null("%AllBankZone")

var _all_known_words: Dictionary = {}
var _all_unknown_words: Dictionary = {}
var _current_query: String = ""


func _ready() -> void:
	if search_bar == null:
		search_bar = get_node_or_null("%SearchBar")
	if search_bar != null:
		search_bar.placeholder_text = "Search word or definition..."
		search_bar.clear_button_enabled = true
		search_bar.text_changed.connect(_on_search_text_changed)


func populate(known_words: Dictionary, unknown_words: Dictionary) -> void:
	_all_known_words = known_words.duplicate()
	_all_unknown_words = unknown_words.duplicate()
	
	_current_query = ""
	if search_bar != null:
		search_bar.text = ""
	
	_refresh_lists()


func _on_search_text_changed(new_text: String) -> void:
	_current_query = new_text.strip_edges().to_lower()
	_refresh_lists()


func _refresh_lists() -> void:
	clear_all()
	if known_zone.size.x <= 0:
		await get_tree().process_frame
	
	_populate_row_zone(known_zone, _all_known_words)
	_populate_unknown_zone(_all_unknown_words)
	
	if all_zone != null:
		var combined := _all_known_words.duplicate()
		combined.merge(_all_unknown_words)
		_populate_row_zone(all_zone, combined)


func _populate_row_zone(zone: HFlowContainer, words: Dictionary) -> void:
	var sorted_ids := words.keys()
	sorted_ids.sort_custom(func(a: String, b: String) -> bool:
		return str(words[a]).naturalnocasecmp_to(str(words[b])) < 0
	)
	
	var zone_width: float = zone.size.x if zone.size.x > 0 else known_zone.size.x
	var row_width: float = max(zone_width - 16.0, word_column_width + 80.0)
	
	for word_id in sorted_ids:
		var word_text := str(words[word_id])
		var definition := Lexicon.get_definition(word_id)
		
		if _current_query != "":
			var matches_word := _current_query in word_text.to_lower()
			var matches_def := definition != "???" and (_current_query in definition.to_lower())
			if not matches_word and not matches_def:
				continue
		
		var row := HBoxContainer.new()
		row.custom_minimum_size.x = row_width
		row.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		zone.add_child(row)
		
		var left_col := HBoxContainer.new()
		left_col.custom_minimum_size.x = word_column_width
		row.add_child(left_col)
		
		var chip := word_chip_scene.instantiate()
		left_col.add_child(chip)
		chip.setup(word_id, word_text, zone)
		
		var def_label := Label.new()
		def_label.text = definition
		def_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		def_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		def_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		def_label.custom_minimum_size.x = 10
		def_label.modulate = Color(1.0, 0.85, 0.4) if definition == "???" else Color(0.85, 0.85, 0.85)
		row.add_child(def_label)


func _populate_unknown_zone(words: Dictionary) -> void:
	var sorted_ids := words.keys()
	sorted_ids.sort_custom(func(a: String, b: String) -> bool:
		return str(words[a]).naturalnocasecmp_to(str(words[b])) < 0
	)
	
	for word_id in sorted_ids:
		var word_text := str(words[word_id])
		
		if _current_query != "" and not (_current_query in word_text.to_lower()):
			continue
		
		var chip := word_chip_scene.instantiate()
		unknown_zone.add_child(chip)
		chip.setup(word_id, word_text, unknown_zone)


func return_chip(chip: Control) -> void:
	if is_instance_valid(chip):
		chip.queue_free()


func clear_all() -> void:
	for child in known_zone.get_children():
		child.queue_free()
	for child in unknown_zone.get_children():
		child.queue_free()
	if all_zone != null:
		for child in all_zone.get_children():
			child.queue_free()
