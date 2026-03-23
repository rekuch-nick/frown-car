if(ww.state != State.play){ return; }


thinkCD --;
if(thinkCD < 1){
	thinkCD = thinkCDMax;
	
	xt = x + irandom_range(-100, 100);
	yt = y + irandom_range(-100, 100);
}






var eSpeed = moveSpeed;
setSpeed(xt, yt, eSpeed);

characterPush();
characterMove(xs, ys);
if(xs != 0){ facing = sign(xs); }

if(point_distance(x, y, xt, yt) <= eSpeed){ xt = x; yt = y; }

























image_xscale *= sign(facing) == sign(image_xscale) ? 1 : -1;


