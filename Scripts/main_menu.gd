extends Control

@onready var grid_size: LineEdit = $grid_size
@onready var grid_width: LineEdit = $grid_width
@onready var grid_height: LineEdit = $grid_height


func _on_solve_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/solver_v2.tscn")


func _on_create_button_pressed() -> void:
	print("no create yet :/")
