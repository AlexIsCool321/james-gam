extends Node

signal changed 
signal selected(obj)
#signal infoWanted(text)
signal notify(text)
signal cardClicked(card)

#add remaining cards descriptions later
var cardInfo := {
	"sCard1": "dumbs down the ai.",
	"sCard2": "do something also",
	"mCard1": "bombs ai data center",
}

const researchPointsMax: int = 3
const minResearch: int = 3

var researchPoints: int = researchPointsMax
var research := {"Science": 0, "Industry": 0, "Infrastructure" : 0, "Economy" : 0, "Military" : 0}
var AIresearch := {"Science": 0, "Industry": 0, "Infrastructure" : 0, "Economy" : 0, "Military" : 0}

var controller := {}
var taken: Array[String] = []
var inventory: Array[String] = ["", "", "", "", ""]
var cards := {
	"Science": ["sCard1", "sCard2", "sCard3"],
	"Industry": ["indCard1", "indCard2", "indCard3"],
	"Infrastructure": ["infCard1", "infCard2", "infCard3"],
	"Economy": ["eCard1", "eCard2", "eCard3"],
	"Military": ["mCard1", "mCard2", "mCard3"],
}

#var cardsScience: Array = ["sCard1", "sCard2", "sCard3"]
#var cardsIndustry: Array = ["indCard1", "indCard2", "indCard3"]
#var cardsInfrastructure: Array = ["infCard1", "infCard2", "infCard3"]
#var cardsEconomy: Array = ["eCard1", "eCard2", "eCard3"]
#var cardsMilitary: Array = ["mCard1", "mCard2", "mCard3"]
#func getCard(index: int) -> String:
#	var card: String
#	var randCard: int  
#	var cards: Array
#	match index:
#		0:
#			cards = cardsScience
#		1:
#			cards = cardsIndustry
#		2: 
#			cards = cardsInfrastructure
#		3:
#			cards = cardsEconomy
#		4:
#			cards = cardsMilitary
#			
#	randCard = randi_range(0, cards.size() - 1)
#	card = cards[randCard]
#	return card


func invest(sector: String):
	if researchPoints <= 0: 
		return
	researchPoints -= 1
	research[sector] += 1
	changed.emit()
	notify.emit("Point invested in %s. Now you got %d." % [sector, research[sector]])
	
func pointsReset() -> void:
	researchPoints = researchPointsMax
	taken.clear() #ovdje
	changed.emit()

#func updateWorld() -> void:
#	for i in research:
#		if(research[i] > AIresearch[i] and research[i] >= minResearch):
#			pass
			
func canTake(sector: String) -> bool:
	return controller.get(sector, "") == "player" and not sector in taken and "" in inventory

func takeCard(sector: String) -> void:
	if not canTake(sector):
		return
	#inventory[inventory.find("")] = cards[sector].pick_random()
	var card: String = cards[sector].pick_random()
	inventory[inventory.find("")] = card
	taken.append(sector)
	changed.emit()
	notify.emit("You got: %s card" % card)

func swapCards(a: int, b: int) -> void:
	var temp := inventory[a]
	inventory[a] = inventory[b]
	inventory[b] = temp
	changed.emit()

func aiTurn() -> void:   # privremeni ai, tu poslije ide pravi kod
	for i in range(3):
		AIresearch[AIresearch.keys().pick_random()] += 1

func updateWorld() -> void:
	for i in research:
		if research[i] >= minResearch and research[i] > AIresearch[i]:
			controller[i] = "player"
		elif AIresearch[i] >= minResearch and AIresearch[i] > research[i]:
			controller[i] = "ai"
		else:
			controller[i] = ""
