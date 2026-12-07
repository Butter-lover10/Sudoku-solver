extends Control


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("solve"):
		init_list()
		main_solver()

func grid_adjust():
	for row in range(9):
		for column in range(9):
			if len(listed_grid[row][column]) != 1:
				listed_grid[row][column].clear()
				listed_grid[row][column].append(0)

var puzzle = [
[0,6,0,0,8,0,0,7,0],
[9,0,0,0,0,4,0,0,5],
[0,0,2,0,1,0,8,0,0],
[0,5,0,0,0,0,0,0,0],
[4,0,8,0,9,0,6,0,7],
[0,0,0,0,0,0,0,1,0],
[0,0,6,0,5,0,7,0,0],
[5,0,0,3,0,0,0,0,4],
[0,9,0,0,7,0,0,6,0]
]


var loop_count = 0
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
			single_candidate_runner(row, column)
	for row in range(0,9):
		for column in range(0,9):
			hidden_single_runner(row,column)
	for row in range(0, 9):
		for column in range(0, 9):
			single_candidate_runner(row, column)
	print(listed_grid)

func single_candidate_runner(row, column):
	var box_number = row/3
	var box_place = column/3
	single_candidate(listed_grid,row,column,false)
	single_candidate(listed_grid,row,column,true)
	single_candidate(listed_grid,box_number,box_place,false)
	single_candidate(listed_grid,box_number,box_place,true)
	
func hidden_single_runner(row,column):
	var box_number = row/3
	var box_place = column/3
	hidden_singles(listed_grid,row,column,false)
	hidden_singles(listed_grid,row,column,true)
	hidden_singles(listed_grid,box_number,box_place,false)
	hidden_singles(listed_grid,box_number,box_place,true)
func tile_fix(array,row, column,num, swap):
	if swap == true:
		return array[row][num]
	else:
		return array[num][column]

func single_candidate(array,row,column,is_column):
	var pen_list = [] # temp list to hold confirmed numbers
	var pencil_list = [] # temp list to hold the options that 0's can be
	for place in range(9):
		var checked_section = tile_fix(array,row,column,place,is_column) #row, grid or box

		#print(checked_section)
		if len(checked_section) == 1: #if it's a single number (pennable)
			pen_list.append(checked_section[0])
		else:
			pencil_list.append(checked_section)
	for pencil in len(pencil_list):
		for pen in len(pen_list):
			pencil_list[pencil].erase(pen_list[pen]) #remove every confirmed number from the zero options
			#in the grid, row, or column


func hidden_singles(array,row,column,is_column):
	var unique_singles = []
	var total_nums = {}
	var found_uniques = false #horrible variable name, I cannot spell this for the life of me
	for place in range(9): #sorts the entire area into a dict based on their numbers ex: 1: [1, 1, 1,], 2:[2]}
		var checked_tile = tile_fix(array,row,column,place,is_column) 
		if len(checked_tile) == 1:
			continue
		for num in len(checked_tile):
			if total_nums.has(checked_tile[num]):
				total_nums[checked_tile[num]].append(checked_tile[num])
			else:
				total_nums[checked_tile[num]] = [checked_tile[num]] 
		
	for num in range(len(total_nums)): #check's if there's any hidden singles
		var num_keys = total_nums[total_nums.keys()[num]]
		if len(num_keys) == 1:
			unique_singles.append(num_keys)
			found_uniques = true
	
	if found_uniques == true: #updates the current grid
		for single in range(len(unique_singles)):
			for place in range(9):
				var checked_tile = tile_fix(array,row,column,place,is_column)
				if unique_singles[single][0] in checked_tile:
					checked_tile.clear()
					checked_tile.append(unique_singles[single][0])
