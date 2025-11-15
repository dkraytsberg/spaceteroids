repeat(10) {
	instance_create_layer(x, y, "Instances", obj_debris);
}

audio_play_sound(sound_ship_death, 1, false);