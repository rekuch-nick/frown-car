function pointInBlock(a, b){
	return collision_point(a, b, objBlock, true, true);
}

function pointInPlat(a, b){
	return collision_point(a, b, objPlatform, true, true);
}

function charInBlock(){
	if(!canGoOffEdge || xPush != 0 || yPush != 0){
		if(x-width/2 < 0 || y-height/2 < 0 || x+width/2 >= ww.roomWidth || y+height/2 >= room_height){ return true; }
	}
	
	if(pc.ySpot == 0){
		if(y-height/2 < 0){ return true; }
	}
	
	if(pc.xSpot == 0){
		if(x-width/2 < 0){ return true; }
	}
	
	var w = width / 2;
	var h = height / 2;
	
	return pointInBlock(x - w, y - h) ||
		pointInBlock(x, y - h) ||
		pointInBlock(x + w, y - h) ||
		pointInBlock(x - w, y) ||
		pointInBlock(x + w, y) ||
		pointInBlock(x - w, y + h) ||
		pointInBlock(x, y + h) ||
		pointInBlock(x + w, y + h);
}

function pointOffScreen(a, b){
	return a < 0 || b < 0 || a >= ww.roomWidth || b >= room_height;
}