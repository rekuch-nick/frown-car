function wgLoadRoom(xx, yy, xOff, yOff){
	pc.xSpot = xx; pc.ySpot = yy;
	
	xOff *= ww.roomWidth;
	yOff *= room_height;
	
	f1 = imgFloorGrass;
	
	b1 = imgBlockBush;
	b2 = imgBlockRockBrown;
	
	w1 = imgWallRockBrown;
	
	
	for(var a=0; a<16; a++){ for(var b=0; b<12; b++){
		fmap[a, b] = f1;
		bmap[a, b] = noone;
	}}
	
	var bb = yy * 12;
	for(var b=bb; b<bb+12; b++){
		a1 = (xx * 16) + 1;
		a2 = a1 + 15;
		var str = string_copy(wmap[b], a1, a2);
		
		for(var a=0; a<16; a++){
			var c = string_char_at(str, a + 1);
			
			if(c == "b"){ bmap[a, b] = b1; }
			if(c == "r"){ bmap[a, b] = b2; }
			if(c == "["){ bmap[a, b - bb] = w1; }
		}
	}
	
	
	// spawn tiles
	for(var a=0; a<16; a++){ for(var b=0; b<12; b++){
		if(fmap[a, b] != noone){
			var s = instance_create_depth(a * 64, b * 64, ww.layerF, objTile);
			s.xSpot = a; s.ySpot = b;
			s.sprite_index = fmap[a, b];
			s.x += xOff; s.y += yOff;
			fmap[a, b] = s;
		}
		
		if(bmap[a, b] != noone){
			var s = instance_create_depth(a * 64, b * 64, ww.layerO, objBlock);
			s.xSpot = a; s.ySpot = b;
			s.depth = ww.layerO - s.y;
			s.sprite_index = bmap[a, b];
			s.x += xOff; s.y += yOff;
			bmap[a, b] = s;
		}
	}}
	
	
	
}