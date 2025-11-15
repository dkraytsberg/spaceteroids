// Respawn player
if(global.lives > 0) {
	instance_create_layer(room_width / 2, room_width / 2, "Instances", obj_ship);
}