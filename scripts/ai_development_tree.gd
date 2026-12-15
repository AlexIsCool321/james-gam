extends Control

const NODE_SIZE := Vector2(40, 40)
var buttons := {}

func _ready() -> void:
	for id in GameState.links:
		var b := Button.new()
		b.custom_minimum_size = NODE_SIZE
		b.size = NODE_SIZE
		b.focus_mode = Control.FOCUS_NONE
		add_child(b)
		buttons[id] = b
	resized.connect(place)
	GameState.changed.connect(update)
	place()
	update()

func place() -> void:
	var c := size / 2
	var radius := minf(size.x, size.y) / 2 - 40
	for id in buttons:
		var pos := c
		if id != "center":
			var parts: PackedStringArray = id.split("_")
			var s := int(parts[0])
			var r := int(parts[1])
			var angle := TAU * s / GameState.SECTORS - PI / 2
			var dist := radius * (1.0 - float(r) / GameState.RINGS)
			pos = c + Vector2.from_angle(angle) * dist
		buttons[id].position = pos - NODE_SIZE / 2
	queue_redraw()

func update() -> void:
	for id in buttons:
		if GameState.aiReached.has(id):
			buttons[id].modulate = Color.RED
		elif GameState.blocked.has(id):
			buttons[id].modulate = Color.DIM_GRAY
		else:
			buttons[id].modulate = Color.WHITE
	queue_redraw()

func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, size), Color(0.08, 0.08, 0.12))
	for id in GameState.links:
		for n in GameState.links[id]:
			var done: bool = GameState.aiReached.has(id) and GameState.aiReached.has(n)
			var col := Color.RED if done else Color(1, 1, 1, 0.25)
			draw_line(buttons[id].position + NODE_SIZE / 2, buttons[n].position + NODE_SIZE / 2, col, 3.0)
