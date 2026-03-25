function wgBiomeMap(){
	
	for(var a=0; a<20; a++){
		for(var b=0; b<20; b++){
			biomeMap[a, b] = "Grasslands";
			biomeMapUG[a, b] = "Cave";
			
			
			mobKillCount[a, b] = 0;
			mobKillCountUG[a, b] = 0;
			secretFound[a, b] = false;
			
			clearTreasure[a, b] = noone;
			clearTreasureFound[a, b] = false;
			clearTreasureUG[a, b] = noone;
			clearTreasureFoundUG[a, b] = false;
			
			secretFound[a, b] = false;
			
			isMaze[a, b] = false;
			isMazeUG[a, b] = false;
			
		}
	}
	
}