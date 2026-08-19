extends Area2D
class_name Ship

var ship_speed : float = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	area_entered.connect(check_collision)
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta : float) -> void:
	var dir : Vector2 = Vector2.ZERO
	if Input.is_action_pressed("Left"):
		dir = Vector2(-1,0)
	if Input.is_action_pressed("Right"):
		dir = Vector2(1,0)
	move_ship(dir)
	
func move_ship(dir : Vector2):
	var wall_pos : int = get_tree().current_scene.get_node("Walls/rightWall").global_position.x 
	global_position += dir.normalized() * ship_speed * get_process_delta_time()
	global_position.x = clamp(global_position.x, -wall_pos, wall_pos)

func check_collision(area : Area2D):
	if area is Obstacle:
		get_tree().reload_current_scene()
	
	
