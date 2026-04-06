function wgLoadRoom(xx, yy, xOff, yOff){ with(ww){
	
	pc.xSpot = xx; pc.ySpot = yy;
	
	xOff *= ww.roomWidth;
	yOff *= room_height;
	
	ww.f1 = imgFloorSpace;
	
	ww.b1 = imgBlockBush;
	ww.b2 = imgBlockRockBrown;
	
	ww.w1 = imgWallRockBrown;
	
	
	ww.m1 = objMobSlime;
	ww.m2 = objMobSkyJelly;
	
	ww.p1 = imgPlatformGreen;
	
	
	for(var a=0; a<16; a++){ for(var b=0; b<12; b++){
		ww.fmap[a, b] = ww.f1;
		ww.bmap[a, b] = noone;
		ww.mmap[a, b] = noone;
	}}
	
	
	var bb = yy * 12;
	for(var b=bb; b<bb+12; b++){
		a1 = (xx * 16) + 1;
		a2 = a1 + 15;
		var str = string_copy(ww.wmap[b], a1, a2);
		//print(str);
		
		for(var a=0; a<16; a++){
			var c = string_char_at(str, a + 1);
			
			if(c == "b"){ ww.bmap[a, b - bb] = ww.b1; }
			if(c == "r"){ ww.bmap[a, b - bb] = ww.b2; }
			if(c == "["){ ww.bmap[a, b - bb] = ww.w1; }
			
			if(c == "-"){ ww.bmap[a, b - bb] = ww.p1; }
			
			if(c == "1"){ ww.mmap[a, b - bb] = ww.m1; }
			if(c == "2"){ ww.mmap[a, b - bb] = ww.m2; }
		}
	}
	
	
	// spawn tiles
	for(var a=0; a<16; a++){ for(var b=0; b<12; b++){
		if(ww.fmap[a, b] != noone){
			var s = instance_create_depth(a * 64, b * 64, ww.layerF, objTile);
			s.xSpot = a; s.ySpot = b;
			s.sprite_index = ww.fmap[a, b];
			s.x += xOff; s.y += yOff;
			ww.fmap[a, b] = s;
		}
		
		if(ww.bmap[a, b] != noone){
			var o = objBlock;
			if(ww.bmap[a, b] == ww.p1){ o = objPlatform; }
			
			var s = instance_create_depth(a * 64, b * 64, ww.layerO, o);
			s.xSpot = a; s.ySpot = b;
			s.depth = ww.layerO - s.y;
			s.sprite_index = ww.bmap[a, b];
			s.x += xOff; s.y += yOff;
			ww.bmap[a, b] = s;
		}
		
		if(ww.mmap[a, b] != noone){
			var s = instance_create_depth(a * 64 + 32, b * 64 + 32, ww.layerO, ww.mmap[a, b]);
			s.depth = ww.layerO;
			s.spawnedInRoom = true;
			if(s.sprite_height > 64){
				s.y += 32;
			}
		}
	}}
	
	var removeMobs = pc.zSpot == Map.ow ? mobKillCount[xx, yy] : mobKillCountUG[xx, yy];
	var tries = 0;
	while(removeMobs > 0 && tries < 100){
		var m = instance_find(objMob, irandom(instance_number(objMob) - 1));
		if(m != noone && m.aly == -1){
			removeMobs --;
			instance_destroy(m);
		}
		tries ++;
	}
	
	
	//respawn killed mobs
	var r = 3;
	for(var a=-r; a<=r; a++){
		for(var b=-r; b<=r; b++){
			if(a != -r && a != r && b != -r && b != r){ continue; }
			var aa = a + pc.xSpot;
			var bb = b + pc.ySpot;
			if(!inBoundsMap(aa, bb)){ continue; }
			
			mobKillCount[aa, bb] = 0;
			mobKillCountUG[aa, bb] = 0;
		}
	}
	
	
}}