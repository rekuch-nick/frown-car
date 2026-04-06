function drawSpellSlot(a, b, spl){
	
	draw_rectangle_color(a, b, a + 72, b + 72, c_white, c_white, c_white, c_white, c_white);
	draw_rectangle_color(a + 4, b + 4, a + 68, b + 68, c_black, c_black, c_black, c_black, false);
	
	
	if(spl != noone){
		//var spl = pc.spells[pc.spellBook, i];
		//var img = object_get_sprite(spl);
		draw_sprite_stretched(spl.img, 0, a + 4, b + 4, 64, 64);
	}
}


function drawBar(xx, yy, w, h, val, maxVal, colTop, colBot, txt){
	draw_rectangle_color(xx, yy, xx + w, yy + h, c_black, c_black, c_black, c_black, false);
	var wAdjusted = (w - 8) * (val / maxVal);
	draw_rectangle_color(xx + 4, yy + 4, xx + 4 + wAdjusted, yy + h - 4, colTop, colTop, colBot, colBot, false);
	draw_text(xx + 8, yy + 8, txt);
}


function drawMiniMap(xx, yy){
	// 0-17 x 0-12
	var w = 12;
	var h = 12;
	var xxx = xx;
	for(var b=0; b<13; b++){
		for(var a=0; a<18; a++){ 
			var x1 = xxx + (a * w); var x2 = x1 + w;
			var y1 = yy + (b * h); var y2 = y1 + h;
			
			var c1 = c_gray; var c2 = c_black; var c3 = c_black; var c4 = c_black;
			if(pc.xSpot == a && pc.ySpot == b){ c1 = c_white; c2 = c_yellow; c3 = c_white; c4 = c_yellow; }
			draw_rectangle_color(x1, y1, x2, y2, c1, c2, c3, c4, false);
		
			xxx += 2;
		}
		xxx = xx;
		yy += 2;
	}
	
}