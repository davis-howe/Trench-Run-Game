extends Area2D
class_name Obstacle

@export var obstacle_speed : float = 75
@export var spin_rate : float = 0.00015

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	global_position += Vector2(0,1) * obstacle_speed * delta
	rotation += rad_to_deg(spin_rate)
	
