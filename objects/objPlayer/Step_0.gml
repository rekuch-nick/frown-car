input();


if(ww.state == State.title){
	if(pressedStart){ 
		ww.state = State.play;
		wgLoadWorld();
	}
	
	return;
}




if(x < 0 || y < 0 || x >= ww.roomWidth || y >= room_height){
	if(y < 0){ yPush = -20; }
	with(objTile){ removeThis = true; }
	with(objMob){ instance_destroy(); }
	with(objShot){ instance_destroy(); }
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

xs = 0;

if(xIn != 0){
	if(!holdingB && !holdingX && !holdingY){ facing = xIn; }
	if(holdingY && shieldBlockTime > 0){ facing = xIn; }
	xs = xIn * eSpeed; 
}

//if(yIn != 0){ ys = yIn * eSpeed; }

if(charOnGround()){
	jumps = jumpMax;
	if(ys > 0){ ys = 0; }
	
} else {
	ys ++;
	if(ys > 16){ ys = 16; }
	if(jumps == jumpMax){ jumps --; }
	
}

if(pressedA && jumps > 0){
	jumps --;
	ys = jumpPow;
}

if(yIn > 0){ fallThroughTime = 10; }

if(!holdingA && ys < 0){ ys = 0; }


characterPush();
if(shieldBlockTime > 0){ xs = 0; yPush = 0; }
characterMove(xs, ys);







if(icd > 0){ icd --; }
var spl = noone;
if(holdingB && icd < 1){ spl = spells[spellBook, 0]; }
if(holdingY && icd < 1){ spl = spells[spellBook, 1]; }
if(holdingX && icd < 1){ spl = spells[spellBook, 2]; }
if(spl != noone){
	if(mp >= spl.cost){
		mp -= spl.cost;
		spellCast(spl);
		aniArmUp = icd - 5;
	}
}














if(hp < hpMax){
	hpCharge ++;
	if(hpCharge >= hpChargeMax){
		hpCharge -= hpChargeMax;
		var m = .1;
		hp = clamp(hp + m, 0, hpMax);
	}
} else {
	hpCharge = 0;
}


if(mp < mpMax){
	mpCharge ++;
	if(mpCharge >= mpChargeMax){
		mpCharge -= mpChargeMax;
		var m = .1;
		mp = clamp(mp + m, 0, mpMax);
	}
} else {
	mpCharge = 0;
}


if(fallThroughTime > 0){ fallThroughTime --; }
if(flickerTime > 0){ flickerTime --; }
if(shieldBlockTime > 0){ shieldBlockTime --; }


image_alpha = 1;
if(flickerTime > 0){ image_alpha = random_range(.2, 1); }


image_index = 0;
if(aniArmUp > 0){ aniArmUp --; image_index = 1; }

image_xscale *= sign(facing) == sign(image_xscale) ? 1 : -1;
