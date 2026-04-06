function charOnGround(){
	
	var a = x;
	var a1 = x - width / 2;
	var a2 = x + width / 2;
	var b = 1 + y + height / 2;
	
	if(pointInBlock(a, b)){ return pointInBlock(a, b); }
	if(pointInBlock(a1, b)){ return pointInBlock(a1, b); }
	if(pointInBlock(a2, b)){ return pointInBlock(a2, b); }
	
	if(canUsePlat && fallThroughTime < 1){
		if(b % 32 == 0){
			
			if(pointInPlat(a, b)){ return pointInPlat(a, b); }
			if(pointInPlat(a1, b)){ return pointInPlat(a1, b); }
			if(pointInPlat(a2, b)){ return pointInPlat(a2, b); }
		}
	}
	
}