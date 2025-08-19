class_name SceneChangerArea extends Area2D

@export var scene_path : String


func _ready() -> void:
	body_entered.connect(_body_entered)


func _body_entered(body: Node2D) -> void:
	if not body is Player: return
	await VisualTransition.fade_in()
	get_tree().call_deferred("change_scene_to_file", scene_path)
