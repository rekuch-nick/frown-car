if(state == State.scroll){
	
	
	
	
	with(objTile){
		x -= other.xScroll * 16;
		y -= other.yScroll * 16;
		
		if(removeThis && pointOffScreen(x, y)
			&& pointOffScreen(x + 63, y)
			&& pointOffScreen(x, y + 63)
			&& pointOffScreen(x + 63, y + 63)
		){
			instance_destroy();
		}
	}
	
	var done = true;
	with(objTile){
		if(removeThis){ done = false; }
	}
	
	if(done){
		state = State.play;
	}
}