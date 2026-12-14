extends Node2D

@onready var label = $Labely
@onready var timer = $Timery
@onready var total_time_seconds : int = 27


func _ready():
	$Timery.start()




func _on_timery_timeout() -> void:
	print(total_time_seconds)
	total_time_seconds -= 1
	var s = total_time_seconds
	$Labely.text = '%02d' % [s]
	
	if total_time_seconds <= 0:
		get_tree().change_scene_to_file("res://Scenes/game.tscn")
