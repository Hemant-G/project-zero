extends OmniLight3D

# Configuration variables (Adjust these in the Inspector window)
@export var min_energy: float = 0.1
@export var max_energy: float = 3.0
@export var flicker_speed: float = 18.0 # Higher values mean faster flickering

# Keeps track of what brightness the light is currently trying to reach
var target_energy: float = 1.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	# Fixed: Changed 'energy' to 'light_energy'
	target_energy = light_energy


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	# A 15% chance per frame keeps the target shifting naturally
	if randf() < 0.15:
		target_energy = randf_range(min_energy, max_energy)
	
	# Fixed: Smoothly shift the 'light_energy' toward our target over time
	light_energy = lerp(light_energy, target_energy, flicker_speed * delta)
