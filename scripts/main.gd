extends Node2D

@onready var level: Node2D = $level
@onready var scorelabel: Label = $HUD/ScorePanel/scorelabel

# Called when the node enters the scene tree for the first time.

var score: int = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _ready() -> void:
	setup_level()

func setup_level() -> void:
	
	var apples = $level.get_node_or_null("Apples")
	if apples:
		for apple in apples.get_children():
			apple.collected.connect(increase_score)

	var enemies = $level.get_node_or_null("enemies")
	if enemies:
		for enemy in enemies.get_children():
			enemy.player_died.connect(_on_player_died)
			
			
func _on_player_died() -> void:
	print("Player died")
	$level/player.die()



#score

func increase_score() -> void :
	score +=1
	scorelabel.text= 'SCORE: %s' %score
	print(score)
