extends Control

@onready var scenes: Array = [%WorldOverview, %Laboratory, %AIDevelopmentTree]

func _ready() -> void:
	%WorldBtn.pressed.connect(show_scene.bind(0))
	%LabBtn.pressed.connect(show_scene.bind(1))
	%AIBtn.pressed.connect(show_scene.bind(2))
	
	GameState.infoWanted.connect(show_info)
	
	%EndTurnBtn.pressed.connect(_on_end_turn)
	
		
	
func show_info(text: String) -> void:
	%InfoText.text = text
	%InfoText.visible_ratio = 0.0
	create_tween().tween_property(%InfoText, "visible_ratio", 1.0, 0.5)

func _on_end_turn() -> void:
	print(GameState.research)
	GameState.pointsReset()

func show_scene(index: int ) -> void:
	for i in scenes.size():
		if i == index:
			scenes[index].visible = true
	for i in scenes.size():
		if i != index:
			scenes[i].visible = false
