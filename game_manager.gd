extends Node3D

@onready var time_label = $CanvasLayer/HUD/TimeLabel
@onready var tasks_label = $CanvasLayer/HUD/TasksLabel
@onready var progress_label = $CanvasLayer/HUD/ProgressLabel

var time_left: float = 120.0
var tasks_done: int = 0
var total_tasks: int = 6
var game_over: bool = false
var player: Node3D

func _ready():
	player = get_node_or_null("Player")

func _process(delta):
	if game_over:
		return
	time_left -= delta
	if time_left <= 0:
		time_left = 0
		game_over = true
		_end_game(false)
	if player:
		for node in get_tree().get_nodes_in_group("task"):
			if node.has_meta("done"):
				continue
			if player.global_position.distance_to(node.global_position) < 1.8:
				node.set_meta("done", true)
				tasks_done += 1
				for c in node.get_children():
					if c is MeshInstance3D:
						c.visible = false
				if tasks_done >= total_tasks:
					game_over = true
					_end_game(true)
	_update_hud()

func _update_hud():
	var m = int(time_left) / 60
	var s = int(time_left) % 60
	time_label.text = "Time: %d:%02d" % [m, s]
	tasks_label.text = "Tasks: %d/%d" % [tasks_done, total_tasks]
	progress_label.text = "Progress: %d%%" % [int(float(tasks_done) / total_tasks * 100)]

func _end_game(won: bool):
	if won:
		time_label.text = "SHIFT COMPLETE!"
	else:
		time_label.text = "CAUGHT SLACKING!"
