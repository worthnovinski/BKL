extends Control

signal statement_submitted(word_ids: Array[String])

@onready var sentence_zone: HFlowContainer = %SentenceDropZone
@onready var word_bank: WordBankPanel = $WordBankPanel # Adjust path if not a direct child

func _ready() -> void:
	for btn in find_children("*", "BaseButton", true, false):
		var lower_name := btn.name.to_lower()
		var lower_text := (btn as Button).text.to_lower() if btn is Button else ""
		
		if "clear" in lower_name or "clear" in lower_text:
			if not btn.pressed.is_connected(_on_clear_button_pressed):
				btn.pressed.connect(_on_clear_button_pressed)
		elif "submit" in lower_name or "speak" in lower_name or "submit" in lower_text or "speak" in lower_text:
			if not btn.pressed.is_connected(_on_submit_button_pressed):
				btn.pressed.connect(_on_submit_button_pressed)

func open_builder(known_words: Dictionary, unknown_words: Dictionary = {}) -> void:
	for child in sentence_zone.get_children():
		child.queue_free()
	
	word_bank.populate(known_words, unknown_words)
	show()

func _on_clear_button_pressed() -> void:
	for chip in sentence_zone.get_children():
		word_bank.return_chip(chip)

func _on_submit_button_pressed() -> void:
	var result: Array[String] = []
	for chip in sentence_zone.get_children():
		result.append(chip.word_id)
	
	hide()
	statement_submitted.emit(result)
