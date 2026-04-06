enum State { play, title, scroll, pause }
enum AI { dumb, hunter }
enum Map { ow, uw }

function print(s){
	show_debug_log(1);
	show_debug_message(s);
}

function roll(n){
	return irandom_range(0, 99) < n;
}

function drawSprite(img, a, b, w, h){
	a -= (w / 2);
	b -= (h / 2);
	draw_sprite_stretched(img, 0, a, b, w, h)	;
}

function inBoundsTile(a, b){
	return a >= 0 && b >= 0 && a < 16 && b < 12;
}

function inBoundsMap(a, b){
	return a >= 0 && b >= 0 && a < 18 && b < 13;
}