
switch(room) {
	case room_game:
		draw_text(20, 20, "SCORE: " + string(global.score));
		draw_text(20, 40, "LIVES: " + string(global.lives));
		break;
		
	case room_start:
		draw_set_halign(fa_center);
		draw_text_transformed_colour(room_width / 2, 100, "SPACETEROIDS", 3, 3, 0, c_yellow, c_green, c_aqua, c_red, 1);
		
		draw_text_colour(room_width / 2, 200, 
		"Score 1,000 points to win!\n"+
		"UP: move\n"+
		"LEFT/RIGHT: change direction\n"+
		"SPACE: shoot\n"+
		">>PRESS ENTER TO START<<\n", c_yellow, c_yellow, c_yellow, c_yellow, 1);
		
		draw_set_halign(fa_left);
		break;
		
	case room_win:
	    draw_set_halign(fa_center);
	    var c = c_lime;
	    draw_text_transformed_colour(room_width / 2, 200, "YOU WON!", 3, 3, 0, c, c, c, c, 1);
	    draw_text(room_width / 2, 300, "PRESS ENTER TO RESTART");
	    draw_set_halign(fa_left);
	    break;
		
	case room_gameover:
	    draw_set_halign(fa_center);
	    var c = c_red;
	    draw_text_transformed_colour(room_width / 2, 150, "GAME OVER", 3, 3, 0, c, c, c, c, 1);
	    draw_text(room_width / 2, 250, "FINAL SCORE: " + string(global.score));
	    draw_text(room_width / 2, 300, "PRESS ENTER TO RESTART");
	    draw_set_halign(fa_left);
	    break;
}