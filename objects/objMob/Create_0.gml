image_xscale = 4;
image_yscale = 4;
xPush = 0; yPush = 0;
flickerTime = 0;
spawnedInRoom = false;

aly = -1;
moveSpeed = 4;

hp = 1;
hpMax = 1;

thinkCD = 0;
thinkCDMax = 30;

xt = x;
yt = y;


bumpDmg = 1;
xPushPow = 12;
yPushPow = -10;

canBeShieldPushed = true;


xs = 0; ys = 0;
jumpPow = -12;
fallThroughTime = 0;
canUsePlat = true;
walkingJumpOnGroundChance = 0;
walkingJumpInAirChance = 0;
jumpOnThinkOnGroundChance = 0;
jumpOnThinkInAirChance = 0;
turnOnBumpOnGroundChance = 0;
turnOnBumpInAirChance = 0;
jumpOnBumpOnGroundChance = 0;
jumpOnBumpInAirChance = 0;
turnOnThinkChance = 0;
turnOnBumpAndJumpChance = 0;

ignoreGravity = false;


canGoOffEdge = false;


shotType = noone;
shotCDMax = 120;
shotCDProgressChance = 90;
shotCD = shotCDMax;

hp = 4;
hpMax = 4;




width = floor(sprite_width) - 1;
height = floor(sprite_height) - 1;
depth = ww.layerO - (y + height);

facing = choose(1, -1);


while(x - width / 2 < 0){ x ++; }
while(x + width / 2 >= ww.roomWidth){ x --; }
while(y - height / 2 < 0){ y ++; }
while(y + height / 2 >= room_height ){ y --; }