if(flickerTime > 0){ return; }

if(other.canBeShieldPushed && shieldBlockTime > 0){
	if(sign(other.x - x) == facing){
		other.xPush = facing * 10;
		return;
	}
}

flickerTime = 40;

yPush = other.yPushPow;
xPush = sign(x - other.x) * other.xPushPow;

hp -= other.bumpDmg;