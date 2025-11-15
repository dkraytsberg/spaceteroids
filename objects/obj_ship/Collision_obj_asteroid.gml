global.lives -= 1;

with (other) {
	instance_destroy();
}

with(obj_GAME) {
	alarm_set(1, 10);
}

if(global.lives > 0) {
	//instance_create_layer(SHIP_START_X, SHIP_START_Y, "Instances", obj_ship);
	with(obj_GAME) {
		alarm_set(1, 60);
	}
}

instance_destroy();
