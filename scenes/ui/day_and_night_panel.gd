extends Control

@onready var day_label: Label = $DayPanel/MarginContainer/DayLabel
@onready var night_label: Label = $TimePanel/MarginContainer/NightLabel

@export var normal_speed: int = 5
@export var fast_speed: int = 100
@export var cheetah_speed: int = 300

func _ready() -> void:
	DayAndNightCycleNamager.time_tick.connect(on_time_tick)
	
func on_time_tick(day:int, hour:int, minute:int) -> void:
	day_label.text = "Day " + str(day)
	night_label.text = "%02d:%02d" % [hour, minute]

func _on_normal_speed_button_pressed() -> void:
	DayAndNightCycleNamager.game_speed = normal_speed

func _on_fast_speed_button_pressed() -> void:
	DayAndNightCycleNamager.game_speed = fast_speed

func _on_cheetah_speed_button_pressed() -> void:
	DayAndNightCycleNamager.game_speed = cheetah_speed
