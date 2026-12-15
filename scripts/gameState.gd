extends Node

signal changed 
signal selected(obj)
#signal infoWanted(text)
signal notify(text)
signal cardClicked(card)

signal aiWon


const researchPointsMax: int = 3
const minResearch: int = 3

const SECTORS: int = 5
const RINGS: int = 4
const AI_SKILL_POINTS: int = 3

var links := {} #id of node 
var aiReached := {} #opened nodes
var blocked := {} #for nodes on witch you placed a card

#add remaining cards descriptions later
var cardInfo := {
	"sCard1": "dumbs down the ai.",
	"sCard2": "do something also",
	"mCard1": "bombs ai data center",
}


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

func _ready() -> void:
	buildTree()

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

func buildTree() -> void:
	links.clear()
	aiReached.clear()
	for i in SECTORS:
		for j in RINGS:
			var id := "%d_%d" % [i, j]
			var next := []
			if j < RINGS - 1:
				next.append("%d_%d" % [i, j + 1])
				if j == 1: #to the next
					next.append("%d_%d" % [(i + 1) % SECTORS, j + 1])
			else:
				next.append("center") #we have come to the center
			
			links[id] = next
			if(j == 0):
				aiReached[id] = true 
	
	links["center"] = []

func aiAdvance():
	for p in AI_SKILL_POINTS:
		var options := []
		for id in aiReached:
			for n in links[id]:
				if not aiReached.has(n) and not blocked.has(n) and not n in options:
					options.append(n)
		if options.is_empty():
			break
		var pick: String  = options.pick_random()
		aiReached[pick] = true
		if pick == "center":
			print("AI has reached the center")
			aiWon.emit( )
			break
	
	changed.emit()
