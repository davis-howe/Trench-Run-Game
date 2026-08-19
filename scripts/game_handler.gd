extends Node2D
class_name GameHandler

@export var rectangle_ps : PackedScene
@export var circle_ps : PackedScene
@export var plus_ps : PackedScene
@export var speed : float = 75
var x_cord : float = (scale.x * 32)/2
var spawn_rate : int = 125

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var spawn_type : int = randi_range(0,spawn_rate)
	spawn_obstacles(spawn_type)

func spawn_obstacles(obstacle_type : int):
	var new_obstacle : Obstacle
	if obstacle_type == 0:
		new_obstacle = rectangle_ps.instantiate()
	elif obstacle_type == 1:
		new_obstacle = circle_ps.instantiate()
	elif obstacle_type == 2:
		new_obstacle = plus_ps.instantiate()
	else:
		return
	var obstacle_manager = get_tree().current_scene.get_node("ObstacleManager")
	obstacle_manager.add_child(new_obstacle)
	new_obstacle.position = Vector2(randf_range(-x_cord,x_cord),position.y)
