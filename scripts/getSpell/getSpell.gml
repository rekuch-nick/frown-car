function getSpell(i){
	
	var s = {
		img: i,
		cost: 1,
		cd: 30,
		placeObjOnMe: false,
		obj: noone,
	}
	
	if(i == imgPlayerFist){
		s.cost = 0;
		s.placeObjOnMe = true;
		s.obj = objPlayerShotFist;
	}
	
	if(i == imgPlayerShield){
		s.cost = 0;
		s.cd = 0;
	}
	
	if(i == imgPlayerLance){
		s.cost = 1;
		s.placeObjOnMe = true;
		s.obj = objPlayerShotLance;
	}
	
	return s;
}