extends Node

signal changed 
signal infoWanted(text)

const researchPointsMax: int = 3
var researchPoints: int = researchPointsMax
var research := {"Science": 0, "Industry": 0, "Infrastructure" : 0, "Economy" : 0, "Military" : 0}

func invest(sector: String):
	if researchPoints <= 0: 
		return
	researchPoints -= 1
	research[sector] += 1
	changed.emit()
	
func pointsReset() -> void:
	researchPoints = researchPointsMax
	changed.emit()
