function spellCast(spl){
	
	if(spl == noone){ return; }
	
	
	if(spl.placeObjOnMe){
		instance_create_depth(x, y, ww.layerE, spl.obj);
		icd = spl.cd;
	}
	
	if(spl.img == imgPlayerShield){
		shieldBlockTime = 2;
	}
	

}