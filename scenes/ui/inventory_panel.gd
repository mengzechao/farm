extends PanelContainer

@onready var log_label: Label = $MarginContainer/VBoxContainer/Logs/LogLabel
@onready var stone_label: Label = $MarginContainer/VBoxContainer/Stones/StoneLabel
@onready var corn_label: Label = $MarginContainer/VBoxContainer/Crons/CornLabel
@onready var tomato_label: Label = $MarginContainer/VBoxContainer/Tomatos/TomatoLabel
@onready var egg_label: Label = $MarginContainer/VBoxContainer/Eggs/EggLabel
@onready var milk_label: Label = $MarginContainer/VBoxContainer/Milk/MilkLabel

func _ready() -> void:
	InventoryManager.inventory_changed.connect(on_inventory_changed)
	
func on_inventory_changed(name:String) -> void:
	var inventory: Dictionary = InventoryManager.inventory
	
	if name == "log":
		log_label.text = str(inventory[name])
	elif name == "stone":
		stone_label.text = str(inventory[name])
	elif name == "corn":
		corn_label.text = str(inventory[name])
	elif name == "tomato":
		tomato_label.text = str(inventory[name])
	elif name == "egg":
		egg_label.text = str(inventory[name])
	elif name == "milk":
		milk_label.text = str(inventory[name]) 
	else: 
		print("no collectable:", name)
