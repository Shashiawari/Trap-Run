extends Node2D

@onready var level: Node2D = $level
@onready var scorelabel: Label = $HUD/ScorePanel/scorelabel

# Called when the node enters the scene tree for the first time.
var levels: int = 1
var score: int = 0
var current_level : Node = null
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _ready() -> void:
	current_level = get_node('level')
	setup_level(current_level)


func load_level(level_num : int)-> void:
	if current_level :
		remove_child(current_level)
		current_level.queue_free()
		
	var level_path = "res://scene/levels/level%s.tscn" %level_num
	current_level = load(level_path).instantiate()
	add_child(current_level)
	current_level.name='level'
	setup_level(current_level)
#-----------------------------------------------------------levels
func setup_level(level_root : Node) -> void:
	var exit = level_root.get_node_or_null("exit")
	if exit:
		exit.body_entered.connect(_on_exit_body_entered)
	
	var apples = level_root.get_node_or_null("Apples")
	if apples:
		for apple in apples.get_children():
			apple.collected.connect(increase_score)

	var enemies = level_root.get_node_or_null("enemies")
	if enemies:
		for enemy in enemies.get_children():
			enemy.player_died.connect(_on_player_died)
			
			
func _on_player_died() -> void:
	if $level/player.dead:
		return
	print("Player died")
	await $level/player.die()
	score = 0
	scorelabel.text = 'SCORE: 0'
	load_level(levels)

func _on_exit_body_entered(body : Node2D) -> void:
	print(body)
	if body.name == 'player':
		levels +=1
		print(levels)
		body.can_move = false
		load_level.call_deferred(levels)


#score

func increase_score() -> void :
	score +=1
	scorelabel.text= 'SCORE: %s' %score
	print(score)
