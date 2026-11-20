extends Node2D

var minutes = 2
var seconds = 59
#Called when the node enters the scene tree for the first time.

func _ready() -> void:
	write_to_scoreboard(minutes, seconds)

#Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#print($Timer.time_left)

#If statements
func write_to_scoreboard(minutes: float, seconds: float):
	$Numb3.frame = minutes
	var seconds_str = str(seconds)

	if seconds > 9:
		$Numb2.frame = int(seconds_str[0])
		$Numb1.frame = int(seconds_str[1])
	else:
		$Numb2.frame = 0
		$Numb1.frame = int(seconds_str[0])

func _on_timer_timeout() -> void:
	seconds -= 1
	if minutes == 0 and seconds == 0:
		print("lmao")
		get_tree().quit()

	write_to_scoreboard(minutes, seconds)
	if seconds == 0:
		seconds = 60
		minutes -= 1
		#print(minutes)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("players") && body is CharacterBody2D:create_tween().tween_property(self,"modulate:a",0.5,0.15)

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("players") && body is CharacterBody2D:create_tween().tween_property(self,"modulate:a",1,0.15)
