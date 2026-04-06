if(other.aly != 1){ return; }
if(array_contains(other.hitList, other)){ return; }
other.hitList[array_length(other.hitList)] = other;

if(other.breakOnHit){ other.timeCD = 0; }

flickerTime = 20;

hp -= other.bumpDmg;

yPush = other.yPushPow;
xPush = sign(x - other.x) * other.xPushPow;