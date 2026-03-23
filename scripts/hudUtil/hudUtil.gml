function drawSpellSlot(a, b, i){
	
	draw_rectangle_color(a, b, a + 72, b + 72, c_white, c_white, c_white, c_white, c_white);
	draw_rectangle_color(a + 4, b + 4, a + 68, b + 68, c_black, c_black, c_black, c_black, false);
	
	
	if(i != noone){
		var spl = pc.spells[pc.spellBook, i];
		var img = object_get_sprite(spl);
		draw_sprite_stretched(img, 0, a + 4, b + 4, 64, 64);
	}
}


function drawBar(xx, yy, w, h, val, maxVal, colTop, colBot, txt){
	draw_rectangle_color(xx, yy, xx + w, yy + h, c_black, c_black, c_black, c_black, false);
	var wAdjusted = (w - 8) * (val / maxVal);
	draw_rectangle_color(xx + 4, yy + 4, xx + 4 + wAdjusted, yy + h - 4, colTop, colTop, colBot, colBot, false);
	draw_text(xx + 8, yy + 8, txt);
}