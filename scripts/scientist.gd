extends TextureButton

@export var sector: String = "Science"
@export_multiline var infoText: String = "Science group" 

func _ready() -> void:
	pressed.connect(_on_pressed)
	
func _on_pressed() -> void:
	#GameState.invest(sector)
	#GameState.infoWanted.emit(infoText)
	GameState.selected.emit(self)
	
func actionText() -> String:
	return "Invest point in %s?" % sector

func canAct() -> bool:
	return GameState.researchPoints > 0

func act() -> void:
	GameState.invest(sector)
