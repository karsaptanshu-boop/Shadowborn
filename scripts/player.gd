
extends CharacterBody2D

@export var speed: float = 220.0
@export var jump_velocity: float = -380.0

var gravity: float = 980.0

func _physics_process(delta: float) -> void:
    # Apply gravity
    if not is_on_floor():
        velocity.y += gravity * delta

    # Horizontal movement
    var direction := Input.get_axis("ui_left", "ui_right")
    velocity.x = direction * speed

    # Jump
    if Input.is_action_just_pressed("ui_accept") and is_on_floor():
        velocity.y = jump_velocity

    move_and_slide()
