changingBindLrp = lerp(changingBindLrp, changingBind, 0.15)
if instance_exists(obj_m2Credits) || instance_exists(obj_optionModded)
{
	buffer = 2
	exit
}
var _do = true
var m = menus[currentmenu];
try
{
	var opt = m.options;
	var q = opt[selected];
}
catch(e)
{_do = false}

if _do
{
	var _d = string_dict(q.desc)
	if _d != ""
		desc_text = _d
	desc_alpha = approach(desc_alpha,_d != "",0.075)
	if (buffer == 0)
	{
		var move = (q.type != optionstype.element_slider) ? (mky_left2 + mky_right2) : (mky_left + mky_right)
	    if (move != 0 && q.type != optionstype.element_button && q.type != optionstype.element_bind)
	    {
	        q.val += move
	        q.val = clamp(q.val, 0, q.max)
	        q.func()
	        if q.type != optionstype.element_slider
	            FMODevent_oneshot("event:/Sfx/UI/Pause/menuselect")
	    }
	    if q.type == optionstype.element_slider
	    {
			var _on = move != 0
			q.moving = _on
			fmod_studio_event_instance_set_paused(screamSnd, !(m.menuid == optionstype.audio && _on))
		    fmod_studio_event_instance_set_volume(screamSnd, (q.val / 100) * global.MasterVolume)
	    }
		else
		{
			fmod_studio_event_instance_set_paused(screamSnd, true)
		    if q.type != optionstype.element_bind && mky_jump2
		    {
		        FMODevent_oneshot("event:/Sfx/UI/Pause/menuselect")
		        if q.type != optionstype.element_button
		        {
		            q.val += 1
		            q.val = wrap(q.val, 0, q.max)
		        }
		        q.func()
		    }
		}
		if !changingBind
		{
			var _move2 = mky_down2 - mky_up2
		    if _move2 != 0
		    {
				var _oSelect = selected
		        selected += _move2
		        selected = clamp(selected, 0, array_length(opt) - 1)
		        if selected != _oSelect
		            FMODevent_oneshot("event:/Sfx/UI/Pause/step")
		    }
		    else if mky_slap2
		    {
		        m.backfunc()
		        FMODevent_oneshot("event:/Sfx/UI/Pause/menuback")
		    }
		}
		if m.menuid == optionstype.controls_pad_config
	    {
	        if keyboard_check_pressed(vk_f1) && !changingBind
	            reset_input()
	        if (q.type == optionstype.element_bind)
	        {
	            if !changingBind
	            {
	                if mky_jump2
					{
	                    changingBind = true
						changingBindTimeout = 60*5
					}
	                else if mky_taunt2
	                    array_set(variable_struct_get(global.inputMap, q.key), 1, [])
	            }
				else
				{
					changingBindTimeout--
					if changingBindTimeout <= 0
					{
						changingBind = false
					}
					else
					{
						//FORGOT TO CODE THIS YOU FUCKING IDIOT FUCK YOU
						//
						var _dz = global.gamepadDeadzones.general, _arr = ["L", "R", "U", "D"], _arr2 = [gp_axislh, gp_axislv, gp_axisrh, gp_axislv]
						for (var i = 0; i < array_length(_arr2); i++)
						{
							var _v = gamepad_axis_value(global.gamepadCurrent, _arr2[i])
							var _a = abs(_v), _s = sign(_v)
							if _s != 0 && _a > _dz
							{
							
							}
						}
						
						
						if (gamepad_axis_value(global.gamepadCurrent, gp_axislh) < -global.gamepadDeadzones.general)
			            {
			                array_push(variable_struct_get(global.inputMap, q.key), "joyLL");
			                changingBind = false;
			                q.func();
			            }
			            else if (gamepad_axis_value(global.gamepadCurrent, gp_axislh) > global.gamepadDeadzones.general)
			            {
			                array_push(variable_struct_get(global.inputMap, q.key), "joyLR");
			                changingBind = false;
			                q.func();
			            }
			            else if (gamepad_axis_value(global.gamepadCurrent, gp_axislv) < -global.gamepadDeadzones.general)
			            {
			                array_push(variable_struct_get(global.inputMap, q.key), "joyLU");
			                changingBind = false;
			                q.func();
			            }
			            else if (gamepad_axis_value(global.gamepadCurrent, gp_axislv) > global.gamepadDeadzones.general)
			            {
			                array_push(variable_struct_get(global.inputMap, q.key), "joyLD");
			                changingBind = false;
			                q.func();
			            }
			            else if (gamepad_axis_value(global.gamepadCurrent, gp_axisrh) < -global.gamepadDeadzones.general)
			            {
			                array_push(variable_struct_get(global.inputMap, q.key), "joyRL");
			                changingBind = false;
			                q.func();
			            }
			            else if (gamepad_axis_value(global.gamepadCurrent, gp_axisrh) > global.gamepadDeadzones.general)
			            {
			                array_push(variable_struct_get(global.inputMap, q.key), "joyRR");
			                changingBind = false;
			                q.func();
			            }
			            else if (gamepad_axis_value(global.gamepadCurrent, gp_axisrv) < -global.gamepadDeadzones.general)
			            {
			                array_push(variable_struct_get(global.inputMap, q.key), "joyRU");
			                changingBind = false;
			                q.func();
			            }
			            else if (gamepad_axis_value(global.gamepadCurrent, gp_axisrv) > global.gamepadDeadzones.general)
			            {
			                array_push(variable_struct_get(global.inputMap, q.key), "joyRD");
			                changingBind = false;
			                q.func();
			            }
						else
						{
							_arr = [gp_face1, gp_face2, gp_face3, gp_face4, gp_shoulderlb, gp_shoulderl, gp_shoulderrb, gp_shoulderr, gp_padu, gp_padd, gp_padl, gp_padr, gp_stickl, gp_stickr, gp_select, gp_start]
							for (var i = 0; i < array_length(_arr); i++)
							{
								if gamepad_button_check_pressed(global.gamepadCurrent, _arr[i])
					            {
					                array_push(variable_struct_get(global.inputMap, q.key), _arr[i])
					                changingBind = false
					                q.func()
									break
					            }
							}
						}
					}
				}
	        }
	    }
	    else if m.menuid == optionstype.controls_keyboard_config
	    {
	        if keyboard_check_pressed(vk_f1) && !changingBind
	            reset_input()
	        if q.type == optionstype.element_bind
	        {
	            if !changingBind
	            {
	                if mky_jump2
					{
	                    changingBind = true
						changingBindTimeout = 60*5
					}
	                else if mky_taunt2
	                    variable_struct_set(global.inputMap, q.key, [])
	            }
	            else
				{
					changingBindTimeout--
					if changingBindTimeout <= 0
						changingBind = false
					else if keyboard_check_pressed(vk_anykey)
		            {
		                draw_set_font(global.npcfont)
		                if !array_contains(variable_struct_get(global.inputMap, q.key), keyboard_key) && (string_width(string_upper(chr(keyboard_key))) > 0 || keyboard_key == vk_up || keyboard_key == vk_down || keyboard_key == vk_left || keyboard_key == vk_right || keyboard_key == vk_escape || keyboard_key == vk_shift || keyboard_key == vk_space || keyboard_key == vk_control)
		                {
		                    array_push(variable_struct_get(global.inputMap, q.key), keyboard_key)
		                    changingBind = false
		                }
		            }
				}
	        }
	    }
	}
}
buffer = approach(buffer, 0, 1);