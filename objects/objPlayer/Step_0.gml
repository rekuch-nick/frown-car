input();


if(ww.state == State.title){
	if(pressedStart){ 
		ww.state = State.play;
		wgLoadWorld();
	}
	
	return;
}




if(x < 0 || y < 0 || x >= ww.roomWidth || y >= room_height){
	with(objTile){ removeThis = true; }
	with(objMob){ instance_destroy(); }
	ww.state = State.scroll;
	ww.xScroll = (x < 0) ? -1 : ((x >= ww.roomWidth) ? 1 : 0);
	ww.yScroll = (y < 0) ? -1 : ((y >= room_height) ? 1 : 0);
	
	x = (ww.xScroll == 0) ? x : ((ww.xScroll == 1) ? 4 : ww.roomWidth - 4);
	y = (ww.yScroll == 0) ? y : ((ww.yScroll == 1) ? 4 : room_height - 4);
	
	wgLoadRoom(xSpot + ww.xScroll, ySpot + ww.yScroll, ww.xScroll, ww.yScroll);
}



if(ww.state != State.play){ return; }

var eSpeed = 5;
if(xIn != 0 && yIn != 0){
	eSpeed = ceil(eSpeed / 1.44);
}

xs = 0; ys = 0;

if(xIn != 0){ 
	facing = xIn;
	xs = xIn * eSpeed; 
}
if(yIn != 0){ ys = yIn * eSpeed; }

characterPush();
characterMove(xs, ys);












if(pressedB){ spellCast(spells[spellBook, 0]); }























sprite_index = imgPlayerCar;
image_xscale *= sign(facing) == sign(image_xscale) ? 1 : -1;
if(xIn == 0 && yIn == 0){ image_index = 0; }