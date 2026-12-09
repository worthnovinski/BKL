class_name DialogueLog
extends CanvasLayer

@export var sound_decoder: PanelContainer

@onready var panel: NinePatchRect = $Panel
@onready var scroll_container: ScrollContainer = $Panel/ScrollContainer
@onready var log_text: RichTextLabel = $Panel/ScrollContainer/LogText
@onready var hover_tooltip: PanelContainer = get_node_or_null("%HoverToolTip")
@onready var hover_label: Label = get_node_or_null("%HoverLabel")


func _ready() -> void:
	hide()
	log_text.bbcode_enabled = true
	log_text.meta_hover_started.connect(_on_word_hover_started)
	log_text.meta_hover_ended.connect(_on_word_hover_ended)
	log_text.meta_clicked.connect(_on_word_clicked)
	Lexicon.history_updated.connect(_refresh_log)
	Lexicon.lexicon_updated.connect(_refresh_log)
	_refresh_log()


func _process(_delta: float) -> void:
	if hover_tooltip != null and hover_tooltip.visible:
		hover_tooltip.global_position = get_viewport().get_mouse_position() + Vector2(12, 16)


func _unhandled_input(event: InputEvent) -> void:
	if get_viewport().gui_get_focus_owner() is LineEdit:
		return

	if event.is_action_pressed("History"):
		if visible:
			close_log()
		else:
			open_log()
		get_viewport().set_input_as_handled()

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


func open_log() -> void:
	_refresh_log()
	show()
	await get_tree().process_frame
	scroll_container.scroll_vertical = int(scroll_container.get_v_scroll_bar().max_value)


func close_log() -> void:
	hide()
	if hover_tooltip != null:
		hover_tooltip.hide()


func _refresh_log() -> void:
	var lines: PackedStringArray = []
	for entry in Lexicon.dialogue_history:
		var speaker: String = entry["speaker"]
		var raw: String = entry["text"]
		var formatted: String = _format_hoverable_text(raw) if entry["is_tivan"] else raw
		
		if speaker == "Arthur":
			lines.append("[color=#8ecae6][b]Arthur:[/b][/color] %s" % formatted)
		elif speaker == "EOIN":
			lines.append("[color=#a8dadc][i]EOIN: %s[/i][/color]" % formatted)
		else:
			lines.append("[b]%s:[/b] %s" % [speaker, formatted])
	
	log_text.text = "\n\n".join(lines)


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


func _on_word_hover_started(meta: Variant) -> void:
	if hover_tooltip == null or hover_label == null:
		return
	var word_key := str(meta)
	hover_label.text = "  %s: %s  " % [word_key.capitalize(), Lexicon.get_definition(word_key)]
	hover_tooltip.show()


func _on_word_hover_ended(_meta: Variant) -> void:
	if hover_tooltip != null:
		hover_tooltip.hide()


func _on_word_clicked(meta: Variant) -> void:
	var word_key := str(meta)
	if Lexicon.get_definition(word_key) == "???" and sound_decoder != null and not Lexicon.unlocked_rules.is_empty():
		if hover_tooltip != null:
			hover_tooltip.hide()
		sound_decoder.open_decoder(word_key)
