input();
image_xscale = 4;
image_yscale = 4;

flickerTime = 0;

xSpot = 0;
ySpot = 6;
zSpot = Map.ow;

canGoOffEdge = true;

width = floor(sprite_width * 1) - 2;
height = floor(sprite_height * 1) - 2;
depth = ww.layerO - 10;

xs = 0; ys = 0;
xPush = 0;
yPush = 0;
facing = 1;


jumps = 0;
jumpMax = 1;
jumpPow = -16;
fallThroughTime = 0;
canUsePlat = true;

aniArmUp = 0;

hp = 6; hpMax = 6;
hpChargeMax = 300; hpCharge = 0;
mp = 6; mpMax = 6.1;
mpChargeMax = 30; mpCharge = 0;
icd = 0;

shieldBlockTime = 0;

spellBook = 0;
spellBookMax = 0;
spells[0] = [getSpell(imgPlayerLance), getSpell(imgPlayerShield), getSpell(imgPlayerFist)];

justSummonedAniTimer = 0;