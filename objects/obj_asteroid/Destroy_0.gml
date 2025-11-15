function get_debris_count(spr_idx) {
	switch spr_idx {
		case spr_large_asteroid:
			return 40;
		case spr_med_asteroid:
			return 20;
		case spr_small_asteroid:
			return 10;
		case spr_ship:
			return 50;
		default:
			return 10;
	}
}

repeat(get_debris_count(sprite_index)) {
	instance_create_layer(x, y, "Instances", obj_debris);
}