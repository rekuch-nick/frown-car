if(ww.state != State.play){ return; }


if(flicker){ image_alpha = random_range(0, 1); }

x += xs;
y += ys;


if(passWallTime > 0){ passWallTime --; }
if(!passWall && passWallTime < 1){
	if(pointInBlock(x, y)){ timeCD = 0; }
}

timeCD --;
if(timeCD < 1){ 
	instance_destroy(); 
}