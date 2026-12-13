extends Button

func _ready() -> void:
	GameState.changed.connect(update)
	update()
	
	pressed.connect(_on_pressed)

func _on_pressed() -> void:
	if text != "":
		GameState.cardClicked.emit(text)
		

func update() -> void:
	text = GameState.inventory[get_index()]

func _get_drag_data(_pos: Vector2) -> Variant:
	if text == "":
		return null
	var preview := Button.new()
	preview.text = text
	preview.size = size
	set_drag_preview(preview)
	return get_index()

func _can_drop_data(_pos: Vector2, data: Variant) -> bool:
	return data is int

func _drop_data(_pos: Vector2, data: Variant) -> void:
	GameState.swapCards(data, get_index())
