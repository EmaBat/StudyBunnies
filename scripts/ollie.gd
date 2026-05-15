extends CharacterBody2D;

const speed = 100;
var curent_dir = "none"

func _physics_process(delta):
	player_movement(delta)


func _ready():
	$AnimatedSprite2D.play("idle_down")

func player_movement(delta):
	if Input.is_action_pressed("right"):
		curent_dir = "right"
		play_anim(1)
		velocity.x = speed
		velocity.y = 0
	elif Input.is_action_pressed("left"):
		curent_dir = "left"
		play_anim(1)
		velocity.x = -speed;
		velocity.y = 0;
	elif Input.is_action_pressed("down"):
		curent_dir = "down"
		play_anim(1)
		velocity.x = 0;
		velocity.y = speed;
	elif Input.is_action_pressed("up"):
		curent_dir = "up"
		play_anim(1)
		velocity.x = 0;
		velocity.y = -speed;
	else:
		play_anim(0)
		velocity.x = 0;
		velocity.y = 0;
		
	move_and_slide()
	
func play_anim(movement):
	var dir = curent_dir
	var anim = $AnimatedSprite2D
	
	if dir == "right":
		#anim.flip_h = false
		if movement == 1:
			anim.play("jump_right")
		elif movement == 0:
			anim.play("idle_right")
			
	if dir == "left":
		#anim.flip_h = false
		if movement == 1:
			anim.play("jump_left")
		elif movement == 0:
			anim.play("idle_left")
			
	if dir == "down":
		#anim.flip_h = false
		if movement == 1:
			anim.play("jump_down")
		elif movement == 0:
			anim.play("idle_down")
	if dir == "up":
		#anim.flip_h = false
		if movement == 1:
			anim.play("jump_up")
		elif movement == 0:
			anim.play("idle_up")
