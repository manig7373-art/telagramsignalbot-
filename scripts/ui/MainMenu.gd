extends Control
func _on_new_game_pressed(): GameManager.new_game()
func _on_continue_pressed(): GameManager.continue_game()
func _on_quit_pressed(): GameManager.quit_game()
func _on_settings_pressed(): $Settings.visible=not $Settings.visible
