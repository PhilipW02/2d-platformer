extends Area2D
class_name HoverArea2D

@export var speed: Vector2 = Vector2.UP

#signal hoverpad_area_entered(player: CharacterBody2D)

func _ready() -> void:
	body_exited.connect(_hoverpad_exited)
	#hoverpad_area_entered.emit()

func _hoverpad_area_entered(object: Node2D) -> void:
	print("it exists")
	if object.is_in_group("players") && object is CharacterBody2D:
		print("test")
		if speed.y < 0.0:
			object.velocity.y = speed.y
		object.wind_velocity += speed

func _hoverpad_exited(object: Node2D) -> void:
	if object.is_in_group("players") && object is CharacterBody2D:
		object.wind_velocity -= speed
