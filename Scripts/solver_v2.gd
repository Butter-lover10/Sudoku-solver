extends Control


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("solve"):
		init_list()
		main_solver()
		print(listed_grid)


var puzzle =  [
		   [0,0,8,0,0,0,0,1,6],
		   [5,0,0,0,9,2,0,0,8],
		   [0,0,0,1,0,0,0,0,0],
		   [9,0,0,3,0,0,8,2,0],
		   [0,2,0,0,0,0,0,7,0],
		   [0,8,4,0,0,6,0,0,5],
		   [0,0,0,0,0,3,0,0,0],
		   [4,0,0,9,6,0,0,0,2],
		   [1,6,0,0,0,0,7,0,0]
	   ]


var boxes = []
var listed_grid = []

func init_list():
	for row in range(9):
		var row_list = []
		for column in range(9):
			if puzzle[row][column] != 0:
				row_list.append([puzzle[row][column]])
			else:
				var pencil_nums = []
				for num in range(1,10):
					pencil_nums.append(num)
				row_list.append(pencil_nums)
		listed_grid.append(row_list)
	init_boxes()

func init_boxes():
	pass
	for width in range(0,8,3):
		for depth in range(0,8,3):
			var list = []
			for row in range(0 + width, 3 + width):
				for column in range(0 + depth,3 + depth):
					list.append(listed_grid[row][column])
			boxes.append(list)

func main_solver():
	for row in range(0, 9):
		for column in range(0, 9):
			single_candidate(row, column)
	for rev_row in range(8,-1, -1):
		for rev_col in range(8, -1, -1):
			single_candidate(rev_row,rev_col)

func single_candidate(row, column):
	var pen_list = []
	var pencil_list = []
	for n in range(9): # check row
		if len(listed_grid[row][n]) == 1: #if it's a single number (pennable
			pen_list.append(listed_grid[row][n][0])
		else:
			pencil_list.append(listed_grid[row][n])
	for pencil in len(pencil_list):
		for pen in len(pen_list):
			pencil_list[pencil].erase(pen_list[pen]) #remove a pencil number if theres already a pen number in that row
	#run it back, but for columns this time
	pen_list = []
	pencil_list = []
	for n in range(9):
		if len(listed_grid[n][column]) == 1:
			pen_list.append(listed_grid[n][column][0])
		else:
			pencil_list.append(listed_grid[n][column])
	for pencil in len(pencil_list):
		for pen in len(pen_list):
			pencil_list[pencil].erase(pen_list[pen])
		#run it back...again... for grids this time... surely I can condense this later?
	pen_list = []
	pencil_list = []
	for n in range(9):
		if len(boxes[n][(column/3)]) == 1:
			pen_list.append(boxes[n][column/3][0])
		else:
			pencil_list.append(listed_grid[n][column/3])
	for pencil in len(pencil_list):
		for pen in len(pen_list):
			pencil_list[pencil].erase(pen_list[pen])
	#and again... for box rows...
	pen_list = []
	pencil_list = []
	for n in range(9):
		if len(boxes[row/3][n]) == 1:
			pen_list.append(boxes[row/3][n][0])
		else:
			pencil_list.append(listed_grid[row/3][n])
	for pencil in len(pencil_list):
		for pen in len(pen_list):
			pencil_list[pencil].erase(pen_list[pen])
