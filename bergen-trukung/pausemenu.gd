class_name PauseMenu
extends CanvasLayer

@onready var resume_button: Button = $Dimmer/CenterContainer/PanelContainer/VBoxContainer/ResumeButton
@onready var restart_button: Button = $Dimmer/CenterContainer/PanelContainer/VBoxContainer/RestartButton
@onready var quit_button: Button = $Dimmer/CenterContainer/PanelContainer/VBoxContainer/QuitButton


func _ready() -> void:
	# Keep processing input and UI clicks while the game tree is paused
	process_mode = Node.PROCESS_MODE_ALWAYS
	hide()
	
	resume_button.pressed.connect(unpause)
	restart_button.pressed.connect(_on_restart_pressed)
	quit_button.pressed.connect(_on_quit_pressed)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		if visible:
			unpause()
		else:
			pause()
		get_viewport().set_input_as_handled()


func pause() -> void:
	show()
	get_tree().paused = true
	resume_button.grab_focus()


func unpause() -> void:
	get_tree().paused = false
	hide()


func _on_restart_pressed() -> void:
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_quit_pressed() -> void:
	get_tree().quit()
