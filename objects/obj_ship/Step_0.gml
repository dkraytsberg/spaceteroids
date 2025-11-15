SHIP_START_X = room_width / 2;
SHIP_START_Y = room_height / 2;
SHIP_START_ANGLE = 0;
SHIP_ACCELERATION = 0.05;
SHIP_TURN_RATE = 5;
SHIP_MAX_SPEED = 2;

if (keyboard_check(vk_left)) {
	image_angle = (image_angle + SHIP_TURN_RATE + 360) % 360;
	
}

if (keyboard_check(vk_right)) {
	image_angle = (image_angle - SHIP_TURN_RATE + 360) % 360;
}

if (keyboard_check(vk_up)) {
	motion_add(image_angle, SHIP_ACCELERATION);
	if (speed > SHIP_MAX_SPEED) {
		speed = SHIP_MAX_SPEED
	}
}

if (keyboard_check_pressed(vk_space)) {
	// SHOOT
	audio_play_sound(sound_shoot, 1, false);
	var bullet = instance_create_layer(x, y, "Instances", obj_bullet);
	bullet.direction = image_angle;
}

move_wrap(true, true, sprite_width / 2);
