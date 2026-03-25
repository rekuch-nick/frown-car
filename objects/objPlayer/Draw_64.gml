if(ww.state == State.title){
	draw_sprite_stretched(imgScreenTitle, 0, 0, 0, room_width, room_height);
	return;
}

//HUD
draw_rectangle_color(16 * 64, 0, room_width, room_height, c_black, c_navy, c_navy, c_black, false);
for(var i=0; i<3; i++){
	
	var b = i == 1 ? 400 : 420;
	drawSpellSlot(1032 + i * 84, b, spells[spellBook, i]);
}



drawBar(1032, 10, 240, 32, hp, hpMax, c_red, c_maroon, string(ceil(hp)));




draw_text(1032, 400, string(xSpot) + ", " + string(ySpot) );