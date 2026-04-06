function characterMove(xs, ys){
	
	
	var dir = sign(xs);
	for(var i=0; i<abs(xs); i++){
		x += dir;
		if(charInBlock()){
			x -= dir;
			xBumped = dir;
			break;
		}
	}
	
	
	dir = sign(ys);
	for(var i=0; i<abs(ys); i++){
		y += dir;
		
		if(dir > 0){
			if(charOnGround()){
				yBumped = dir;
				break;
			}
		} 
		
		if(charInBlock()){
			y -= dir;
			yBumped = dir;
			break;
		}
		
		
	}
	//depth = ww.layerO - (y + height);
	
}



function characterPush(){
	if(xPush != 0){
		xs = xPush;
		xPush -= sign(xPush);
	}
	if(abs(xPush) < 1){ xPush = 0; }
	
	if(yPush != 0){
		ys = yPush;
		yPush -= sign(yPush);
	}
	if(abs(yPush) < 1){ yPush = 0; }
	
}


function setSpeed(xt, yt, eSpeed){
	var angle = arctan2(yt - y, xt - x);
	xs = cos(angle) * eSpeed;
	ys = sin(angle) * eSpeed;
}


