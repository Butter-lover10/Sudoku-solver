extends Control


# THIS IS OUTDATED
# this function works on any sudoku, however it take a long time due to brute forcing it
# I have moved on to solver_v2 where I am attempting to apply proper sudoku solving methods for better speed
const SOLVER_TILE = preload("uid://dyr5wkt7imxwy")
@onready var grid_container: GridContainer = $grid_container
@onready var box_container: GridContainer = $box_container
@onready var box: Panel = $box


var grid_data = []
var direction = 1 # going forwards or backwards, negative num means backtracking
var grid = []
var solvable = true
var test_grid
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	create_grid()



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("solve"):
		GlobalData.solving.emit(true)
		solve_init()



func is_valid(puzzle,row, column, num):
	for n in range(0,9): # stop if the test number is in the same column as the tile
		if num == puzzle[n][column] and n != row:
			return false
	for n in range(0,9):
		if num == puzzle[row][n] and n != column: # stop if the test number is in the same row as the tile
			return false #might be able to combine row and col check, will update later
	var square_column = (column / 3) * 3 # column location of the box
	var square_row = (row / 3) * 3 # row location of the box
	for s_row in range(0,3):
		for s_col in range(0,3):
			if puzzle[square_row + s_row][square_column + s_col] == num:
				if Vector2(square_row + s_row, square_column + s_col) != Vector2(row, column):
					return false
	return true 

func solve(row,column):
	await get_tree().create_timer(0.001).timeout
	# "stepper", if the function is a the end of the column, goes to the next sequential column instead of breaking
	if column >= 9:
		row += 1
		column = 0
	if column < 0:
		row -= 1
		column = 8
	if row == 9:
		return
	if grid[row][column] != 0: # checks if the number is a clue and skips over it
		solve(row, column + direction)
		return
	
	for num in range(test_grid[row][column] + 1, 10): #checks numbers from the last placed number
		if is_valid(test_grid, row, column, num) == true: 
			test_grid[row][column] = num 
			direction = 1
			grid_data[row][column].get_children()[0].text = str(test_grid[row][column])
			grid_data[row][column].text_check()
			solve(row, column + 1) #update test grid and move on to next tile
			return
	# if no number can be placed:
	direction = -1
	test_grid[row][column] = 0 # if no numbers work, clear that number from the test
	grid_data[row][column].get_children()[0].text = str(test_grid[row][column])
	grid_data[row][column].text_check()
	solve(row, column - 1) # backtrack to previous tile
	return

func create_grid():
	grid_container.columns = 9
	for row in range(9):
		var row_list = []
		for column in range(9):
			var new_tile = SOLVER_TILE.instantiate()
			grid_container.add_child(new_tile)
			row_list.append(new_tile)
		grid_data.append(row_list)
	create_boxes()

func create_boxes():
	box_container.columns = 3
	for boxes in range(9):
		var new_box = box.duplicate()
		box_container.add_child(new_box)
	box.visible = false
func solve_init():
	grid = []
	for row in range(9):
		var row_list = []
		for column in range(9):
			row_list.append(int(grid_data[row][column].get_children()[0].text))
		grid.append(row_list)
	is_solvable(0,0)

func is_solvable(row, column):
	if column >= 9:
		row += 1
		column = 0
	if column < 0:
		row -= 1
		column = 8
	if row == 9:
		if solvable == true:
			test_grid = grid.duplicate(true)
			solve(0,0)
		else:
			print("can't solve")
		return
	if grid[row][column] == 0:
		is_solvable(row, column + 1)
		return
	if is_valid(grid,row,column,grid[row][column]) == false:
			grid_data[row][column].is_solvable(false)
			is_solvable(row, column + 1)
			solvable = false 
			return
	is_solvable(row, column + 1)
	grid_data[row][column].is_solvable(true)
	return
