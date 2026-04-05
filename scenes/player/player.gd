extends CharacterBody2D

class_name Player

@export var movement_speed: float = 50.0

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var weapon_container: Node2D = $WeaponContainer
@onready var weapon_sprite: Sprite2D = $WeaponContainer/WeaponSprite

var is_attacking = false
var facing_direction: String = "right";

func _physics_process(delta: float) -> void:
	var direction = Vector2.ZERO
	
	if Input.is_action_just_pressed("attack"):
		if facing_direction == "left":
			animation_player.play("attack_left")
		elif  facing_direction == "right":
			animation_player.play("attack_right")
	
	direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if direction.x == -1:
		facing_direction = "left"
		sprite_2d.flip_h = true
		weapon_sprite.flip_h = false
		weapon_container.position = Vector2(-8, 0)
	elif direction.x == 1:
		facing_direction = "right"
		weapon_sprite.flip_h = true
		weapon_container.position = Vector2(8, 0)
		sprite_2d.flip_h = false
	
	velocity = direction * movement_speed
	
	move_and_slide()
