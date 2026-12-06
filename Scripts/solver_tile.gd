class_name  solver_tile

extends Panel
var is_focus = false
@onready var tile_text: LineEdit = $tile_text
var solvable
var bad_num
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GlobalData.solving.connect(is_solving)
	text_check()

func text_check():
	if tile_text.text ==  "0":
		tile_text.text = ""
	if tile_text.editable == false and tile_text.text != "":
		self_modulate = Color(0.355, 0.03, 0.428, 1.0)
		return
	if tile_text.editable == false and tile_text.text == "":
			self_modulate = Color(0.071, 0.043, 0.137, 1.0)
	if tile_text.text.rstrip(" ") == "" or tile_text.text == "0":
		tile_text.text = ""
		self_modulate = Color(0.071, 0.043, 0.137, 1.0)
		return


func _on_tile_text_text_changed(new_text: String) -> void:
	text_check()
	if len(new_text) == 1 and tile_text.text != "":
		get_viewport().gui_get_focus_owner().find_next_valid_focus().grab_focus()

func is_solving(solving):
	if solving == true:
		tile_text.editable = false




func _input(event: InputEvent) -> void:
	if self.is_focus == false:
		return
	if Input.is_action_just_pressed("left click"):
		if is_focus == true:
			tile_text.release_focus()
			is_focus = false
	if Input.is_action_just_pressed("tile_back") and tile_text.caret_column == 0:
		find_prev_valid_focus().grab_focus.call_deferred() #for some reason this works for going left, but not right
	if Input.is_action_just_pressed("tile_forward") and tile_text.caret_column == len(tile_text.text):
		get_viewport().gui_get_focus_owner().find_next_valid_focus().grab_focus() #and this works for right, but not left
	if Input.is_action_just_pressed("clear_tile"):
		tile_text.text = ""
		get_viewport().gui_get_focus_owner().find_next_valid_focus().grab_focus()
	text_check()

func _on_tile_text_focus_entered() -> void:
	is_focus = true

func _on_tile_text_focus_exited() -> void:
	is_focus = false

func is_solvable(solvability):
	solvable = solvability
	if solvability == false:
		self_modulate = Color(0.471, 0.0, 0.118, 1.0)
	else:
		self_modulate = Color(0.0, 0.314, 0.171, 1.0)
