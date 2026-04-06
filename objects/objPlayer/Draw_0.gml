if(ww.state == State.scroll){ return; }

draw_self();

if(shieldBlockTime > 0){
	var a = x + (facing * 24);
	drawSprite(imgPlayerShield, a, y + 8, 64, 64);
}

