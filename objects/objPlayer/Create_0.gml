input();
image_xscale = 4;
image_yscale = 4;


xSpot = 0;
ySpot = 0;
zSpot = Map.ow;

canGoOffEdge = true;

width = floor(sprite_width * .9);
height = floor(sprite_height * .5);
depth = ww.layerO - (y + height);

xPush = 0;
yPush = 0;
facing = 1;

hp = 10; hpMax = 10;
mp = 10; mpMax = 10;
sum = 4; sumMax = 4;
gcd = 0; gcdMax = 45;


spellBook = 0;
spellBookMax = 0;
spells[0] = [objAlyClown, noone, noone];

justSummonedAniTimer = 0;