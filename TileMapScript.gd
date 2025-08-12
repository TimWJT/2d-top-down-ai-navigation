extends TileMap

func _ready():
	process_tiles()

func process_tiles():
	var rect = get_used_rect()  # Get the region covered by the tiles
	var used_cells = get_used_cells(0)  # Get all cells with tiles in layer 0

	# List to hold all possible cells in the tilemap's bounding rectangle
	var all_cells = []

	# Iterate over all positions within the bounding rectangle
	for x in range(rect.position.x, rect.end.x):
		for y in range(rect.position.y, rect.end.y):
			all_cells.append(Vector2i(x, y))

	# Remove all used cells from the list, leaving only empty cells
	for cell in used_cells:
		all_cells.erase(cell)

	# Process all empty cells
	for cell in all_cells:
		print("Empty cell at:", cell)
		# Example: Perform operations on empty cells (e.g., setting tiles or navigation data)
		# Set a tile in layer 1 with a specific ID for navigation or marking purposes
		set_cell(1, cell, 0)  # Replace 0 with the desired tile ID

	print("Processing complete. Empty cells processed:", all_cells.size())
