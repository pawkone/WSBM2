if !instance_exists(obj_player)
	exit

obj_player.state = -999;
obj_player.x = -100;
obj_player.y = -100;

bgx = (bgx + 0.375) mod 3840;

if (menu == 0)
{
	if (pky_start2)
    {
		with obj_handlerMusic
			stop_music(true, true)
		generalReset()
		movespeed = 0
		vsp = 0
		hsp = 0
		state = -4
		door = "A"
		room_goto(rm_menu_mainMenu)
		with instance_create(0,0,obj_option)
		{
			currentmenu = 9
			selected = 3
		}
    }
	
    var m = mky_down2 - mky_up2;
    
    if (m != 0)
    {
        selected += m;
        selected = clamp(selected, 0, array_length(menus[currentmenu]) - 1);
    }
    
    if (mky_jump2)
        menus[currentmenu][selected][2]();
}
else
{
    if (pky_start2)
    {
        menu = 0;
        selected = 0;
    }
    
    if (keyboard_check_pressed(vk_anykey))
    {
		if keyboard_check(vk_control) && keyboard_check(ord("V"))
		{
			keyboard_string = clipboard_get_text();
			textInput = keyboard_string;
		}
        if (keyboard_check_pressed(vk_enter) || mky_jump2)
        {
            if (menu == 1)
            {
                connectIP = textInput;
                menu = 2;
                keyboard_string = "2222";
                textInput = keyboard_string;
            }
            else if (menu == 2)
            {
				connectPort = string_digits(textInput)
				if string_length(connectPort) > 0
					connectPort = real(connectPort);
				else
					connectPort = 2222
                if (creating)
                {
					network_destroy(global.client)
					network_destroy(global.server)
					global.client = -4
                    global.server = network_create_server(network_socket_udp, connectPort, 256);
                    if (global.server < 0)
                    {
		                var _port = connectPort;
                        while (global.server < 0 && connectPort < 65535)
                        {
                            connectPort++;
                            global.server = network_create_server(network_socket_udp, connectPort, 256);
                        }
                        if (connectPort != _port)
                            show_message(string("Your port has been changed to: {0}", connectPort));
                    }
                    global.connected = true;
                    room_goto(rm_menu_mainMenu);
                    obj_player.state = scr_player_normal;
					instance_destroy(obj_onlineHandler)
                    with instance_create(x, y, obj_onlineHandler)
					{
						ip = "localhost"
						port = other.connectPort
					}
                }
                else
                {
					network_destroy(global.client)
					network_destroy(global.server)
                    global.client = network_create_socket(network_socket_udp);
					global.server = -4
                    global.connected = true;
                    obj_player.state = scr_player_normal;
                    room_goto(rm_menu_mainMenu);
					instance_destroy(obj_onlineHandler)
                    with instance_create(x, y, obj_onlineHandler)
					{
						ip = other.connectIP
						port = other.connectPort
					}
                }
            }
        }
		else
			textInput = keyboard_string;
    }
}
