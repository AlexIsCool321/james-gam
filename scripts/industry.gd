extends TextureButton

@export var sector: String = "Science"
@export_multiline var infoText: String = ""

func _ready() -> void:
	pressed.connect(_on_pressed)
	GameState.changed.connect(update)
	update()

func _on_pressed() -> void:
	GameState.selected.emit(self)

func update() -> void:
	$PlayerMark.visible = GameState.controller.get(sector, "") == "player"
	$AIMark.visible = GameState.controller.get(sector, "") == "ai"

func actionText() -> String:
	return "Pick up card?"

func canAct() -> bool:
	return GameState.canTake(sector)

func act() -> void:
	GameState.takeCard(sector)
	
func ownerText() -> String:
	match GameState.controller.get(sector, ""):
		"player":
			return "Owner: you"
		"ai":
			return "Owner: AI"
		_:
			return "Owner: nobody"
