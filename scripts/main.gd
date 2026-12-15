extends Control

@onready var scenes: Array = [%WorldOverview, %Laboratory, %AIDevelopmentTree]

var current: Node = null

func _ready() -> void:
	%WorldBtn.pressed.connect(show_scene.bind(0))
	%LabBtn.pressed.connect(show_scene.bind(1))
	%AIBtn.pressed.connect(show_scene.bind(2))
	
	#GameState.infoWanted.connect(show_info)
	%ActionBtn.pressed.connect(_on_action)
	GameState.selected.connect(_on_selected)
	GameState.changed.connect(updateButton)
	show_scene(1)
	
	%EndTurnBtn.pressed.connect(_on_end_turn)
	
	GameState.changed.connect(updatePoints)
	updatePoints()
	
	GameState.notify.connect(show_info)
	GameState.cardClicked.connect(_on_card_clicked)
	
	#for now
	GameState.aiWon.connect(func(): show_info("AI reached the center"))
	
func _on_card_clicked(card: String) -> void:
	current = null    #sakrij ActionBtn
	updateButton()
	show_info(GameState.cardInfo.get(card, "No description."))
	
func updatePoints() -> void:
	%LblPoints.text = "Points: %d/%d" % [GameState.researchPoints, GameState.researchPointsMax]

func show_info(text: String) -> void:
	%InfoText.text = text
	%InfoText.visible_ratio = 0.0
	create_tween().tween_property(%InfoText, "visible_ratio", 1.0, 0.5)

func _on_end_turn() -> void:
	print(GameState.research)
	print(GameState.AIresearch)
	GameState.aiTurn()
	GameState.aiAdvance()
	GameState.updateWorld()
	GameState.pointsReset()
	show_scene(1)

func show_scene(index: int ) -> void:
	for i in scenes.size():
		if i == index:
			scenes[index].visible = true
	for i in scenes.size():
		if i != index:
			scenes[i].visible = false
	
	current = null
	show_info("")
	updateButton()


func _on_selected(obj: Node) -> void:
	current = obj
	var text: String = obj.infoText
	if obj.has_method("ownerText"):
		text += "\n\n" + obj.ownerText()
	#	show_info(obj.infoText)
	show_info(text)
	updateButton()

func updateButton() -> void:
	%ActionBtn.visible = current != null
	if current != null:
		%ActionBtn.text = current.actionText()
		%ActionBtn.disabled = not current.canAct()

func _on_action() -> void:
	current.act()
