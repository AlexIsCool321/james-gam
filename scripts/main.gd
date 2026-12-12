extends Control

@onready var scenes: Array = [%WorldOverview, %Laboratory, %AIDevelopmentTree]

func _ready() -> void:
	%WorldBtn.pressed.connect(show_scene.bind(0))
	%LabBtn.pressed.connect(show_scene.bind(1))
	%AIBtn.pressed.connect(show_scene.bind(2))

func show_scene(index: int ) -> void:
	for i in scenes.size():
		if i == index:
			scenes[index].visible = true
	for i in scenes.size():
		if i != index:
			scenes[i].visible = false
