extends CanvasLayer

class_name HUD

@onready var health_label: Label = $"Control/Health Label"
@onready var ammunition_label: Label = $"Control/Ammunition Label"
@onready var interact_label: Label = $"Control/Interact Label"

func _ready() -> void:
	SingletonGameStats.interactible_zone_changed.connect(_on_interactible_zone_changed)
	interact_label.visible = SingletonGameStats.in_interactible_zone
	update_health()

func _on_interactible_zone_changed(is_in_zone: bool) -> void:
	interact_label.visible = is_in_zone

func update_health() -> void:
	if SingletonPlayerStats.health >= 70:
		health_label.text = "HEALTHY"
	elif SingletonPlayerStats.health >= 30:
		health_label.text = "INJURED"
	else:
		health_label.text = "CRITICAL"

func update_ammo() -> void:
	ammunition_label.text = str(SingletonPlayerStats.ammunition) + " ROUNDS"