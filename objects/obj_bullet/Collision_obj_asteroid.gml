global.score += 10;

instance_destroy();


function should_split() {
	return sprite_index == spr_large_asteroid || sprite_index == spr_med_asteroid
}

function get_smaller_asteroid_spr() {
	switch sprite_index {
		case spr_large_asteroid:
			return spr_med_asteroid;
		case spr_med_asteroid:
			return spr_small_asteroid;
		default:
			return spr_small_asteroid;
	}
}


with (other) {
	instance_destroy();
	
	if (should_split(sprite_index)) {
	    repeat(2) {
	        var new_asteroid = instance_create_layer(x, y, "Instances", obj_asteroid);
	        new_asteroid.sprite_index = get_smaller_asteroid_spr(sprite_index);
	    }
	}

}