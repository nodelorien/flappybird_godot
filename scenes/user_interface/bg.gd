extends ParallaxBackground

@onready var sky: Sprite2D = get_node("Sky/Sprite2D")

const scroll_speed = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var bg: String = str(randi_range(1, 2))
	sky.texture = load("res://assets/Sprite/FlappyAsset/background-" + bg + ".png")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	scroll_offset.x -= scroll_speed * delta
