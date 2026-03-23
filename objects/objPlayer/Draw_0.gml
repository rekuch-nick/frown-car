if(ww.state == State.scroll){ return; }

draw_self();
if(justSummonedAniTimer > 0){
	justSummonedAniTimer --;
	//draw_sprite_stretched(imgPlayerCarDoorOpen, 0, x - sprite_width / 2, y - sprite_height / 2, 128, 128);
}

