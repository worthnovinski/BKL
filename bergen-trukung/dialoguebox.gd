class_name DialogueBox
extends CanvasLayer

signal dialogue_finished

@export var sound_decoder: PanelContainer
@export var guide_portrait: Texture2D
#@export var teve_portrait: Texture2D
@export var sentence_builder: Control
@export var orthography_ui: CanvasLayer

@onready var dialogue_panel: NinePatchRect = $NinePatchRect
@onready var portrait_panel: NinePatchRect = $NinePatchRect2
@onready var name_label: Label = $NinePatchRect/NameLabel
@onready var portrait_rect: TextureRect = $NinePatchRect/Portrait
@onready var dialogue_text: RichTextLabel = $NinePatchRect/DialogueText
@onready var choices_container: VBoxContainer = $NinePatchRect/ChoicesContainer
@onready var hover_tooltip: PanelContainer = %HoverToolTip
@onready var hover_label: Label = %HoverLabel

var current_npc: NPC = null
var current_tree: Dictionary = {}
var current_node_id: String = ""
var active_builder_choice: Dictionary = {}


func _ready() -> void:
	show() 
	dialogue_panel.hide()
	hover_tooltip.hide()
	portrait_panel.hide()
	
	dialogue_text.meta_hover_started.connect(_on_word_hover_started)
	dialogue_text.meta_hover_ended.connect(_on_word_hover_ended)
	dialogue_text.meta_clicked.connect(_on_word_clicked)
	Lexicon.lexicon_updated.connect(_on_lexicon_updated)
	
	if sentence_builder != null:
		sentence_builder.hide()
		sentence_builder.statement_submitted.connect(_on_statement_submitted)
	if sound_decoder != null:
		sound_decoder.hide()
	if orthography_ui != null:
		orthography_ui.hide()


func _process(_delta: float) -> void:
	if hover_tooltip.visible:
		hover_tooltip.global_position = get_viewport().get_mouse_position() + Vector2(12, 16)


func _format_hoverable_text(text: String) -> String:
	var regex := RegEx.new()
	regex.compile("[A-Za-z'-]+")
	var result := text
	var matches := regex.search_all(text)
	
	for i in range(matches.size() - 1, -1, -1):
		var m := matches[i]
		var word := m.get_string()
		var key := word.to_lower()
		var tag := '[url="%s"]%s[/url]' % [key, word]
		if Lexicon.get_definition(key) == "???":
			tag = '[color=#ffd966][url="%s"]%s[/url][/color]' % [key, word]
		result = result.substr(0, m.get_start()) + tag + result.substr(m.get_end())
	return result


func start_dialogue(npc: NPC) -> void:
	current_npc = npc
	if current_npc.has_method("refresh_vault_state"):
		current_npc.refresh_vault_state()
	current_tree = npc.dialogue_tree
	dialogue_panel.show()
	portrait_panel.show()
	_show_node("start")


func _show_node(node_id: String) -> void:
	current_node_id = node_id
	if node_id == "" or not current_tree.has(node_id):
		close_dialogue()
		return

	var node_data: Dictionary = current_tree[node_id]
	var raw_text: String = node_data.get("text", "")
	for rule_id in node_data.get("unlock_rules", []):
		Lexicon.unlock_rule(rule_id)

	for flag_name in node_data.get("set_flags", []):
		if current_npc.has_method("set_flag"):
			current_npc.set_flag(flag_name)
		else:
			current_npc.flags[flag_name] = true

	var speaker_name: String = node_data.get("speaker", current_npc.npc_name)
	name_label.text = speaker_name
	
	var is_tivan_line: bool = node_data.get("log_lexicon", true)
	if raw_text != "":
		Lexicon.log_dialogue_line(speaker_name, raw_text, is_tivan_line)
	
	var portrait_key: String = node_data.get("portrait", "")
	if portrait_key == "guide" and guide_portrait != null:
		portrait_rect.texture = guide_portrait
	else:
		portrait_rect.texture = current_npc.get_portrait(portrait_key)
	portrait_rect.visible = portrait_rect.texture != null
	
	if is_tivan_line:
		Lexicon.record_sentence(raw_text)
		dialogue_text.text = _format_hoverable_text(raw_text)
	else:
		dialogue_text.text = raw_text

	for child in choices_container.get_children():
		child.queue_free()

	var choices: Array = node_data.get("choices", [])
	if choices.is_empty():
		_add_choice_button({ "label": "Continue", "next": "" })
	else:
		for choice in choices:
			var req: String = choice.get("requires_flag", "")
			if req != "" and not current_npc.flags.get(req, false):
				continue
			var hide_req: String = choice.get("hide_if_flag", "")
			if hide_req != "" and current_npc.flags.get(hide_req, false):
				continue
			_add_choice_button(choice)


func _add_choice_button(choice: Dictionary) -> void:
	var btn := Button.new()
	btn.text = choice.get("label", "...")
	btn.alignment = HORIZONTAL_ALIGNMENT_LEFT
	btn.pressed.connect(func(): _handle_choice(choice))
	choices_container.add_child(btn)


func _handle_choice(choice: Dictionary) -> void:
	var action: String = choice.get("action", "")
	var label_text: String = choice.get("label", "")
	
	if action == "" and label_text not in ["Continue", "Leave", "[Try again]"]:
		Lexicon.log_dialogue_line("Arthur", label_text, false)

	if action == "build_statement":
		_open_sentence_builder(choice)
	elif action == "name_word":
		_open_word_naming_box(choice)
	else:
		_show_node(choice.get("next", ""))


func _open_word_naming_box(choice: Dictionary) -> void:
	for child in choices_container.get_children():
		child.queue_free()

	if orthography_ui != null:
		orthography_ui.show()

	var row := HBoxContainer.new()
	choices_container.add_child(row)

	var line_edit := LineEdit.new()
	line_edit.placeholder_text = "Enter name (< 16 letters)..."
	line_edit.max_length = 15
	line_edit.custom_minimum_size.x = 220
	row.add_child(line_edit)

	var submit_btn := Button.new()
	submit_btn.text = "Submit"
	row.add_child(submit_btn)

	var submit_fn := func():
		var coined := line_edit.text.strip_edges().to_lower()
		if coined == "":
			return
		if orthography_ui != null:
			orthography_ui.hide()
		var definition: String = choice.get("definition", "peas")
		Lexicon.master_dictionary[coined] = definition
		Lexicon.learn_word(coined)
		if definition == "peas":
			Lexicon.coined_peas_word = coined
		elif definition == "gun":
			Lexicon.coined_guns_word = coined
		Lexicon.log_dialogue_line("Arthur", coined, true)
		_show_node(choice.get("next", ""))

	submit_btn.pressed.connect(submit_fn)
	line_edit.text_submitted.connect(func(_new_text: String): submit_fn.call())
	line_edit.grab_focus()


func _open_sentence_builder(choice: Dictionary) -> void:
	if sentence_builder == null:
		push_warning("SentenceBuilder not assigned on DialogueBox!")
		_show_node(choice.get("next_on_fail", ""))
		return
	
	active_builder_choice = choice
	choices_container.hide()
	hover_tooltip.hide()
	
	var banks := Lexicon.get_word_banks() 
	sentence_builder.open_builder(banks["known"], banks["unknown"])


func _on_statement_submitted(submitted_words: Array[String]) -> void:
	choices_container.show()
	
	if not submitted_words.is_empty():
		Lexicon.log_dialogue_line("Arthur", " ".join(submitted_words), true)
	
	var expected: Array = active_builder_choice.get("expected", [])
	var is_valid := false
	
	if expected.is_empty():
		is_valid = not submitted_words.is_empty()
	elif expected[0] is Array:
		for valid_combo in expected:
			if submitted_words == valid_combo:
				is_valid = true
				break
	else:
		is_valid = (submitted_words == expected)
	
	var next_node: String = active_builder_choice.get("next_on_success", "") if is_valid else active_builder_choice.get("next_on_fail", "")
	
	if is_valid and current_npc != null and current_npc.has_method("resolve_dynamic_node"):
		if next_node.begins_with("route_"):
			next_node = current_npc.resolve_dynamic_node(next_node, submitted_words)

	active_builder_choice = {}
	_show_node(next_node)


func _get_lexicon_words() -> Dictionary:
	var words: Dictionary = {}
	
	for key in Lexicon.known_words:
		if Lexicon.known_words[key]:
			words[key] = key
	
	for key in Lexicon.discovered_words:
		words[key] = key
		
	return words


func close_dialogue() -> void:
	current_npc = null
	current_node_id = ""
	active_builder_choice = {}
	if sentence_builder != null:
		sentence_builder.hide()
	if orthography_ui != null:
		orthography_ui.hide()
	dialogue_panel.hide() 
	portrait_panel.hide()
	hover_tooltip.hide()
	dialogue_finished.emit()


func _on_word_hover_started(meta: Variant) -> void:
	var word_key := str(meta)
	hover_label.text = "  %s: %s  " % [word_key.capitalize(), Lexicon.get_definition(word_key)]
	hover_tooltip.show()


func _on_word_hover_ended(_meta: Variant) -> void:
	hover_tooltip.hide()


func _on_lexicon_updated() -> void:
	if dialogue_panel.visible and current_node_id != "" and current_tree.has(current_node_id):
		var node_data: Dictionary = current_tree[current_node_id]
		if node_data.get("log_lexicon", true):
			dialogue_text.text = _format_hoverable_text(node_data.get("text", ""))


func _input(event: InputEvent) -> void:
	if get_viewport().gui_get_focus_owner() is LineEdit:
		return

	if event.is_action_pressed("decoder"):
		if Lexicon.unlocked_rules.is_empty():
			return
		
		if sound_decoder != null:
			if sound_decoder.visible:
				sound_decoder.hide()
			else:
				hover_tooltip.hide()
				sound_decoder.open_decoder()
		get_viewport().set_input_as_handled()


func _on_word_clicked(meta: Variant) -> void:
	var word_key := str(meta)
	
	if Lexicon.get_definition(word_key) == "???":
		if Lexicon.unlocked_rules.is_empty():
			hover_label.text = "%s: ??? (No sound change rules unlocked yet)" % word_key.capitalize()
			hover_tooltip.show()
		elif sound_decoder != null:
			hover_tooltip.hide()
			sound_decoder.open_decoder(word_key)
