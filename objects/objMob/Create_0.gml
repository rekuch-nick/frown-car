image_xscale = 4;
image_yscale = 4;
xPush = 0; yPush = 0;


aly = -1;
moveSpeed = 4;

hp = 1;
hpMax = 1;

thinkCD = 0;
thinkCDMax = 30;

xt = x;
yt = y;

sightRange = 64 * 4;


canGoOffEdge = false;

width = floor(sprite_width);
height = floor(sprite_height);
depth = ww.layerO - (y + height);

facing = choose(1, -1);


while(x - width / 2 < 0){ x ++; }
while(x + width / 2 >= ww.roomWidth){ x --; }
while(y - height / 2 < 0){ y ++; }
while(y + height / 2 >= room_height ){ y --; }