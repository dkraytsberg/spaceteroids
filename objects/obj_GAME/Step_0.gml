if keyboard_check_pressed(vk_enter) {
	switch(room) {
	case room_start:
		room_goto(room_game)
		break;
	case room_win:
	case room_gameover:
	    game_restart();
		break;
	case room_game:
		break
	}
}

if room == room_game {
	if (global.score >= POINTS_UNTIL_WIN) {
	    room_goto(room_win);
	} else if (global.lives <= 0) {
		room_goto(room_gameover)
	}
}
