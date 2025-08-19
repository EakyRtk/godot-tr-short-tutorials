extends CanvasLayer

signal fade_finished

@onready var animation_player : AnimationPlayer = $AnimationPlayer


func fade_in() -> void:
	animation_player.play("fade_in")
	await animation_player.animation_finished
	fade_finished.emit()


func fade_out() -> void:
	animation_player.play_backwards("fade_in")
	await animation_player.animation_finished
	fade_finished.emit()

