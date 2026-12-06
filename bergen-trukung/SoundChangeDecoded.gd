extends PanelContainer

@onready var word_dropdown: OptionButton = $VBoxContainer/UnknownWordsOption
@onready var preview_label: Label = $VBoxContainer/PreviewLabel
@onready var rules_container: VBoxContainer = $VBoxContainer/RulesContainer
@onready var apply_button: Button = $VBoxContainer/HBoxContainer/ApplyButton
@onready var close_button: Button = $VBoxContainer/HBoxContainer/CloseButton

var rule_checkboxes: Dictionary = {} # { "rule_id": CheckBox }

func _ready() -> void:
	hide()
	Lexicon.rules_updated.connect(refresh)
	Lexicon.lexicon_updated.connect(refresh)
	word_dropdown.item_selected.connect(func(_idx): _update_preview())
	apply_button.pressed.connect(_on_apply_pressed)
	close_button.pressed.connect(hide)

func open_decoder(preselected_word: String = "") -> void:
	refresh()
	if preselected_word != "":
		for i in range(word_dropdown.item_count):
			if word_dropdown.get_item_text(i).to_lower() == preselected_word.to_lower():
				word_dropdown.select(i)
				break
	_update_preview()
	show()

func refresh() -> void:
	# 1. Populate dropdown with discovered words that still have "???" definition
	word_dropdown.clear()
	for word in Lexicon.discovered_words:
		if Lexicon.get_definition(word) == "???":
			word_dropdown.add_item(word)
	
	apply_button.disabled = (word_dropdown.item_count == 0)
	if word_dropdown.item_count == 0:
		preview_label.text = "No unknown words to decode!"
	
	# 2. Rebuild checkboxes for unlocked sound-change rules
	for child in rules_container.get_children():
		child.queue_free()
	rule_checkboxes.clear()
	
	for rule_id in Lexicon.unlocked_rules:
		var rule: Dictionary = Lexicon.all_rules[rule_id]
		var cb := CheckBox.new()
		cb.text = rule["name"]
		cb.tooltip_text = rule["description"]
		cb.toggled.connect(func(_pressed): _update_preview())
		rules_container.add_child(cb)
		rule_checkboxes[rule_id] = cb
	
	_update_preview()

func _get_selected_rules() -> Array[String]:
	var selected: Array[String] = []
	for rule_id in rule_checkboxes:
		if rule_checkboxes[rule_id].button_pressed:
			selected.append(rule_id)
	return selected

func _update_preview() -> void:
	if word_dropdown.item_count == 0:
		return
	var current_word := word_dropdown.get_item_text(word_dropdown.selected)
	var preview := Lexicon._generate_partial_preview(current_word, _get_selected_rules())
	preview_label.text = "%s   ->   %s" % [current_word, preview]

func _on_apply_pressed() -> void:
	if word_dropdown.item_count == 0:
		return
	var current_word := word_dropdown.get_item_text(word_dropdown.selected)
	var result := Lexicon.try_decode_word(current_word, _get_selected_rules())
	
	if result["success"]:
		preview_label.text = "Decoded! '%s' = '%s'" % [current_word, result["preview"]]
		refresh()
	else:
		preview_label.text = "Doesn't quite match a known word yet..."
