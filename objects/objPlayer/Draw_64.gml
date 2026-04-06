if(ww.state == State.title){
	draw_sprite_stretched(imgScreenTitle, 0, 0, 0, room_width, room_height);
	draw_set_halign(fa_center);
	draw_text_transformed(room_width / 2, (room_height / 6) * 5, "Press Start", 2, 2, 0);
	draw_set_halign(fa_left);
	return;
}

//HUD
draw_rectangle_color(16 * 64, 0, room_width, room_height, c_navy, c_black, c_black, c_navy, false);
for(var i=0; i<3; i++){
	var b = i == 1 ? 400 : 420;
	drawSpellSlot(1032 + i * 84, b, spells[spellBook, i]);
}



drawBar(1032, 310, 240, 32, hp, hpMax, c_red, c_maroon, string(ceil(hp)));
drawBar(1032, 342, 240, 32, mp, mpMax, c_aqua, c_blue, string(floor(mp)));




//draw_text(1032, 70, string(xSpot) + ", " + string(ySpot) );

drawMiniMap(1026, 2);