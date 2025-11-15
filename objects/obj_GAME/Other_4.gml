audio_play_sound(sound_start, 1, false);
if (room == room_game) {
	audio_play_sound(sound_space_adventure, 2, true);
	repeat(6) {
	    var xx = choose(irandom_range(0, room_width * 0.3), irandom_range(room_width * 0.7, room_width));
	    var yy = choose(irandom_range(0, room_height * 0.3), irandom_range(room_height * 0.7, room_height));
	    instance_create_layer(xx, yy, "Instances", obj_asteroid);
	}
	alarm[0] = 60;
}

if (room == room_gameover) {
	audio_stop_sound(sound_space_adventure)
	audio_play_sound(sound_game_over, 2, false);
}

if (room == room_win) {
	audio_stop_sound(sound_space_adventure)
	audio_play_sound(sound_win, 1, false);
}
