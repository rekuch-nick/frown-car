function input(){
	
	gamepadID = 0;
	var gp_num = gamepad_get_device_count();
	for (var i = 0; i < gp_num; i++;) {
		if gamepad_is_connected(i) {
			pc.gamepadID = i;
		}
	}
	
	
	xIn = 0;
	yIn = 0;
	
	if(keyboard_check(vk_left) || keyboard_check(ord("A")) ||
								gamepad_button_check(gamepadID, gp_padl) || 
								gamepad_axis_value(gamepadID, gp_axislh) < -.5 ){
		xIn --;
	}
	
	if(keyboard_check(vk_right) || keyboard_check(ord("D")) ||
								gamepad_button_check(gamepadID, gp_padr) || 
								gamepad_axis_value(gamepadID, gp_axislh) > .5 ){
	
		xIn ++;
	}
	
	if(keyboard_check(vk_down) || keyboard_check(ord("S")) ||
								gamepad_button_check(gamepadID, gp_padd) || 
								gamepad_axis_value(gamepadID, gp_axislv) > .5 ){
		yIn ++;
	}
	
	if(keyboard_check(vk_up) || keyboard_check(ord("W")) ||
								gamepad_button_check(gamepadID, gp_padu) || 
								gamepad_axis_value(gamepadID, gp_axislv) < -.5 ){
		yIn --;
	}
	

	holdingA = keyboard_check(vk_space) || gamepad_button_check(pc.gamepadID, gp_face1);
	pressedA = keyboard_check_pressed(vk_space) || gamepad_button_check_pressed(gamepadID, gp_face1);
	
	holdingB = keyboard_check(ord("1")) || gamepad_button_check(pc.gamepadID, gp_face2);
	pressedB = keyboard_check_pressed(ord("1")) || gamepad_button_check_pressed(gamepadID, gp_face2);
	
	holdingX = keyboard_check(ord("2")) || gamepad_button_check(pc.gamepadID, gp_face3);
	pressedX = keyboard_check_pressed(ord("2")) || gamepad_button_check_pressed(gamepadID, gp_face3);
	
	holdingY = keyboard_check(ord("3")) || gamepad_button_check(pc.gamepadID, gp_face4);
	pressedY = keyboard_check_pressed(ord("3")) || gamepad_button_check_pressed(gamepadID, gp_face4);
	
	holdingStart = keyboard_check(vk_enter) || gamepad_button_check(pc.gamepadID, gp_start);
	pressedStart = keyboard_check_pressed(vk_enter) || gamepad_button_check_pressed(pc.gamepadID, gp_start);
	
	scrolledUp = mouse_wheel_up() || gamepad_button_check_pressed(pc.gamepadID, gp_shoulderlb)
			|| keyboard_check_pressed(ord("Q")) || gamepad_button_check_pressed(pc.gamepadID, gp_shoulderl);
	scrolledDown = mouse_wheel_down() || gamepad_button_check_pressed(pc.gamepadID, gp_shoulderrb)
			|| keyboard_check_pressed(ord("E")) || gamepad_button_check_pressed(pc.gamepadID, gp_shoulderr);
	
	
}