extends Area2D

@export var slime_speed : float = -100

var is_dead : bool = false
var is_outline : bool = false

func _process(delta: float) -> void:
	if is_outline :
		is_outline = false
		get_tree().current_scene.show_game_over()
		$outlineSound.play()
		await get_tree().create_timer(3).timeout
	
		queue_free()
		get_tree().reload_current_scene()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if not is_dead:
		position +=Vector2(slime_speed,0) * delta
	
	if position.x < -300:
		is_outline = true

func _on_body_entered(body: Node2D) -> void:
	if  body is CharacterBody2D and not is_dead:
		body.game_over()
	else:
		print(" no player")


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("bullet"):
		$AnimatedSprite2D.play("death")
		is_dead = true
		area.queue_free()
		get_tree().current_scene.score +=1
		$DeathSound.play()
		await get_tree().create_timer(0.6).timeout
		queue_free()
