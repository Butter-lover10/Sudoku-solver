extends Control

const SOLVER_TILE = preload("uid://dyr5wkt7imxwy")
@onready var grid_container: GridContainer = $grid_container

var grid_data = []
var direction = 1 # going forwards or backwards, negative num means backtracking
var grid = [
	[0, 0, 1, 9, 5, 7, 0, 6, 3],
	[0, 0, 0, 8, 0, 6, 0, 7, 0],
	[7, 6, 9, 1, 3, 0, 8, 0, 5],
	[0, 0, 7, 2, 6, 1, 3, 5, 0],
	[3, 1, 2, 4, 9, 5, 7, 8, 6],
	[0, 5, 6, 3, 7, 8, 0, 0, 0],
	[1, 0, 8, 6, 0, 9, 5, 0, 7],
	[0, 9, 0, 7, 1, 0, 6, 0, 8],
	[6, 7, 4, 5, 8, 3, 0, 0, 0],
]

var test_grid
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#create_grid()
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("solve"):
		test_grid = grid.duplicate(true)
		solve(0,0)

func is_valid(row, column, num):
	for n in range(0,9): # stop if the test number is in the same column as the tile
		if num == test_grid[n][column]:
			return false
	for n in range(0,9):
		if num == test_grid[row][n]: # stop if the test number is in the same row as the tile
			return false #might be able to combine row and col check, will update later
	var square_column = (column / 3) * 3 # column location of the box
	var square_row = (row / 3) * 3 # row location of the box
	for s_row in range(0,3):
		for s_col in range(0,3):
			if test_grid[square_row + s_row][square_column + s_col] == num:
				return false
	return true 

func solve(row,column):
	# "stepper", if the function is a the end of the column, goes to the next sequential column instead of breaking
	if column >= 9:
		row += 1
		column = 0
	if column < 0:
		row -= 1
		column = 8
	if row == 9:
		print(test_grid)
		return
	if grid[row][column] != 0: # checks if the number is a clue and skips over it
		print("skipped", row, column)
		solve(row, column + direction)
		return
	print(row, column)
	for num in range(test_grid[row][column] + 1, 10): #checks numbers from the last placed number
		if is_valid(row, column, num) == true: 
			print("number", num)
			test_grid[row][column] = num 
			direction = 1
			solve(row, column + 1) #update test grid and move on to next tile
			return
	# if no number can be placed:
	print("backtracked")
	direction = -1
	test_grid[row][column] = 0 # if no numbers work, clear that number from the test
	solve(row, column - 1) # backtrack to previous tile
	#grid_data[row][column].get_children()[0].text = "0"
	return

func create_grid():
	grid_container.columns = 9
	for row in range(9):
		var row_list = []
		for column in range(9):
			var new_tile = SOLVER_TILE.instantiate()
			new_tile.get_children()[0].text = str(grid[row][column])
			grid_container.add_child(new_tile)
			row_list.append(new_tile)
		grid_data.append(row_list)
		
		
		
