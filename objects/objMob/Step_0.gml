if(ww.state != State.play){ return; }



if(hp < 1){
	if(spawnedInRoom){ 
		if(pc.zSpot == Map.ow){
			ww.mobKillCount[pc.xSpot, pc.ySpot] ++;
		} else if(pc.zSpot == Map.uw){
			ww.mobKillCountUG[pc.xSpot, pc.ySpot] ++;
		}
	}
	instance_destroy();
	return;
}


thinkCD --;
if(thinkCD < 1){
	thinkCD = thinkCDMax;
	
	if(roll(turnOnThinkChance)){ facing *= -1; }
	
	if(charOnGround()){
		if(roll(jumpOnThinkOnGroundChance)){ ys = jumpPow; }
	} else {
		if(roll(jumpOnThinkInAirChance)){ ys = jumpPow; }
	}
	
	xs = facing * moveSpeed;
}



if(!ignoreGravity){
	if(charOnGround()){
		if(ys > 0){ ys = 0; }
	
	
		if(roll(walkingJumpOnGroundChance)){ ys = jumpPow; }
	
	} else {
		ys ++;
		if(ys > 16){ ys = 16; }
	
		if(roll(walkingJumpInAirChance)){ ys = jumpPow; }
	}
}

xBumped = 0; yBumped = 0;
characterPush();
characterMove(xs, ys);

if(xBumped != 0){
	if(charOnGround()){
		if(roll(jumpOnBumpOnGroundChance)){ ys = jumpPow; }
		else if(roll(turnOnBumpOnGroundChance)){ facing *= -1; thinkCD = 0; }
		
	} else {
		if(roll(jumpOnBumpInAirChance)){ ys = jumpPow; }
		else if(roll(turnOnBumpInAirChance)){ facing *= -1; thinkCD = 0; }
	}
	
	if(roll(turnOnBumpAndJumpChance)){ ys = jumpPow; facing *= -1; thinkCD = 0; }
}








if(shotType != noone){
	if(roll(shotCDProgressChance)){
		shotCD --;
		if(shotCD < 1){
			shotCD = shotCDMax;
			instance_create_depth(x, y, ww.layerE - 1, shotType);
		}
	}
}











if(flickerTime > 0){ flickerTime --; }


image_alpha = 1;
if(flickerTime > 0){ image_alpha = random_range(.2, 1); }


image_xscale *= sign(facing) == sign(image_xscale) ? 1 : -1;


